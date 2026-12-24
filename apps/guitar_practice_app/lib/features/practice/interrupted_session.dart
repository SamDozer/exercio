import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../../app/app_dependencies.dart';
import '../../theme/theme_adapter.dart';
import '../history/history_screen.dart' show formatPracticeDate;
import '../routines/widgets/routine_widgets.dart';
import 'long_run_dialog.dart';
import 'practice_launcher.dart';
import 'practice_plan.dart';
import 'practice_session_controller.dart' show PracticeSummary;
import 'session_summary_screen.dart';

/// What the last run of the app left behind.
@immutable
class InterruptedSession {
  const InterruptedSession({this.session, this.plan});

  /// Null when something was saved but can't be read.
  final ActiveSession? session;

  /// The routine to continue with, or null when it no longer matches.
  final PracticePlan? plan;

  /// Looks for a session that was never finished.
  ///
  /// Runs before the first frame, so the question is on screen before anything
  /// behind it can be tapped.
  static Future<InterruptedSession?> find(
    ActiveSessionRepository active,
    ContentRepository content,
  ) async {
    final ActiveSession? session;
    try {
      session = await active.load();
    } on FormatException catch (error) {
      developer.log(
        'the interrupted session could not be read',
        name: 'practice.session',
        error: error,
      );
      return const InterruptedSession();
    }
    if (session == null) return null;
    if (!session.worthKeeping) {
      await active.clear();
      return null;
    }

    final plan = await PracticePlan.load(content, session.templateId);
    return InterruptedSession(
      session: session,
      plan: plan != null && _matches(plan, session) ? plan : null,
    );
  }

  static bool _matches(PracticePlan plan, ActiveSession session) {
    if (plan.sections.length != session.sections.length) return false;
    for (var i = 0; i < plan.sections.length; i++) {
      if (plan.sections[i].id != session.sections[i].sectionTemplateId) {
        return false;
      }
    }
    return true;
  }
}

enum _Choice { resume, finish, discard }

/// Offers the interrupted session back. Returns once it has been dealt with.
Future<void> offerInterruptedSession({
  required BuildContext context,
  required AppDependencies dependencies,
  required AppSettings Function() settings,
  void Function(int bpm)? onMetronomeBpmChanged,
}) async {
  final found = dependencies.interrupted;
  if (found == null) return;

  final session = found.session;
  if (session == null) {
    await dependencies.activeSessions.clear();
    if (context.mounted) await _sayUnreadable(context);
    return;
  }

  // Asked again after any answer the player backs out of, and after a save
  // that failed.
  var saveFailed = false;
  while (context.mounted) {
    final choice = await _ask(
      context,
      session,
      nowUtc: dependencies.wall.nowUtc(),
      canContinue: found.plan != null,
      saveFailed: saveFailed,
    );
    if (!context.mounted) return;

    switch (choice) {
      case _Choice.resume:
        return resumePractice(
          context: context,
          dependencies: dependencies,
          plan: found.plan!,
          session: session,
          settings: settings(),
          onMetronomeBpmChanged: onMetronomeBpmChanged,
        );
      case _Choice.finish:
        switch (await _finish(context, dependencies, session)) {
          case _Finish.done:
            return;
          case _Finish.cancelled:
            break;
          case _Finish.failed:
            saveFailed = true;
        }
      case _Choice.discard:
        final confirmed = await confirmDestructive(
          context,
          title: 'Discard this session?',
          message: 'The practice in it will not appear in History. '
              "This can't be undone.",
          confirmLabel: 'Discard',
        );
        if (confirmed) return dependencies.activeSessions.clear();
      case null:
        return;
    }
  }
}

Future<_Choice?> _ask(
  BuildContext context,
  ActiveSession session, {
  required DateTime nowUtc,
  required bool canContinue,
  required bool saveFailed,
}) {
  final count = session.exerciseCount;

  return showDialog<_Choice>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final v = dialogContext.practiceTheme.visual;
      void answer(_Choice choice) => Navigator.of(dialogContext).pop(choice);

      return PopScope(
        // It has to be answered: another session would replace this one.
        canPop: false,
        child: ChoiceDialog(
          key: const Key('interrupted'),
          title: 'Your session was interrupted',
          body: [
            Text(session.routineName, style: v.typography.bodyLarge),
            SizedBox(height: v.spacing.xs),
            Text(
              [
                formatDuration(session.activeDuration),
                if (count > 0) '$count ${count == 1 ? 'exercise' : 'exercises'}',
                formatSavedAt(session, nowUtc),
              ].join(' · '),
              style: v.typography.bodyMedium,
            ),
            if (saveFailed) ...[
              SizedBox(height: v.spacing.sm),
              Text(
                "This session couldn't be saved. It is still here.",
                style: v.typography.bodyMedium
                    .copyWith(color: v.colors.failure),
              ),
            ],
          ],
          choices: [
            if (canContinue)
              PrimaryActionButton(
                key: const Key('interrupted.continue'),
                label: 'Continue',
                onPressed: () => answer(_Choice.resume),
              ),
            TextButton(
              key: const Key('interrupted.finish'),
              onPressed: () => answer(_Choice.finish),
              child: Text('Save and finish', style: v.typography.labelLarge),
            ),
            TextButton(
              key: const Key('interrupted.discard'),
              onPressed: () => answer(_Choice.discard),
              child: Text(
                'Discard',
                style: v.typography.labelLarge
                    .copyWith(color: v.colors.failure),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// When the session was last saved, in the player's own local time.
@visibleForTesting
String formatSavedAt(ActiveSession session, DateTime nowUtc) {
  final offset = Duration(minutes: session.timezoneOffsetMinutes);
  final saved = session.savedAtUtc.add(offset);
  final now = nowUtc.add(offset);
  final day = DateTime.utc(saved.year, saved.month, saved.day);
  final today = DateTime.utc(now.year, now.month, now.day);

  final name = switch (today.difference(day).inDays) {
    0 => 'today',
    1 => 'yesterday',
    _ => formatPracticeDate(day),
  };
  String two(int value) => value.toString().padLeft(2, '0');
  return '$name at ${two(saved.hour)}:${two(saved.minute)}';
}

enum _Finish { done, cancelled, failed }

/// Records the session as it was last saved.
Future<_Finish> _finish(
  BuildContext context,
  AppDependencies dependencies,
  ActiveSession session,
) async {
  var finished = session.toCompletedSession(
    // The last save is the last moment known to be practice.
    endedAtUtc: session.savedAtUtc,
    timezoneOffsetMinutes: session.timezoneOffsetMinutes,
    newId: const Uuid().v4,
  );

  final long = finished.longSections;
  if (long.isNotEmpty) {
    final choice = await askAboutLongRun(context, long);
    if (choice == null) return _Finish.cancelled;
    if (choice == LongRunChoice.planned) finished = finished.trimmedToPlan();
  }

  try {
    await dependencies.history.persistCompletedSession(finished);
  } on Object catch (error) {
    developer.log(
      'the interrupted session could not be recorded',
      name: 'practice.session',
      error: error,
    );
    return _Finish.failed;
  }

  if (!context.mounted) return _Finish.done;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) =>
          SessionSummaryScreen(summary: PracticeSummary.of(finished)),
    ),
  );
  return _Finish.done;
}

Future<void> _sayUnreadable(BuildContext context) => showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final v = dialogContext.practiceTheme.visual;
        return AlertDialog(
          key: const Key('interrupted.unreadable'),
          backgroundColor: v.components.dialog.background,
          scrollable: true,
          title: Text(
            'Your last session was interrupted',
            style: v.typography.headingSmall,
          ),
          content: Text(
            "Exercio couldn't read what was saved of it, so it can't be "
            'continued. Your history is not affected.',
            style: v.typography.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text('OK', style: v.typography.labelLarge),
            ),
          ],
        );
      },
    );
