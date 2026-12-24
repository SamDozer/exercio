import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../app/app_dependencies.dart';
import '../../audio/metronome_sound_pack.dart';
import '../../runtime/plain_error.dart';
import '../../theme/practice_theme.dart';
import '../../theme/theme_adapter.dart';
import 'exercise_insight.dart';
import 'practice_plan.dart';
import 'practice_screen.dart';
import 'practice_session_controller.dart';
import 'session_overview_screen.dart';

/// Loads a routine, shows the pre-session overview, then runs the session.
///
/// Keeping this out of the screens means neither the routine list nor the
/// practice screen needs to know how a controller is assembled.
Future<void> startPractice({
  required BuildContext context,
  required AppDependencies dependencies,
  required String routineId,
  AppSettings settings = const AppSettings(),
  void Function(int bpm)? onMetronomeBpmChanged,
}) async {
  final plan = await PracticePlan.load(dependencies.content, routineId);
  final breakReminder = await _breakReminder(dependencies, settings);
  if (plan == null || !context.mounted) return;

  if (!plan.isPractisable) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.addSectionFirst)),
    );
    return;
  }

  final theme = context.practiceTheme;

  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (overviewContext) => SessionOverviewScreen(
        plan: plan,
        completionMode: settings.sectionCompletionMode,
        onStart: () {
          final controller = _controllerFor(
            dependencies: dependencies,
            plan: plan,
            theme: theme,
            settings: settings,
            breakReminder: breakReminder,
            onMetronomeBpmChanged: onMetronomeBpmChanged,
          );

          Navigator.of(overviewContext).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => PracticeScreen(
                controller: controller,
                screenWake: dependencies.screenWake,
                keepScreenAwake: settings.keepScreenOn,
              ),
            ),
          );
        },
      ),
    ),
  );
}

/// Continues an interrupted session, straight on the practice screen.
///
/// No overview first: the player already chose to continue.
Future<void> resumePractice({
  required BuildContext context,
  required AppDependencies dependencies,
  required PracticePlan plan,
  required ActiveSession session,
  AppSettings settings = const AppSettings(),
  void Function(int bpm)? onMetronomeBpmChanged,
}) async {
  final breakReminder = await _breakReminder(dependencies, settings);
  if (!context.mounted) return;
  final controller = _controllerFor(
    dependencies: dependencies,
    plan: plan,
    theme: context.practiceTheme,
    settings: settings,
    breakReminder: breakReminder,
    onMetronomeBpmChanged: onMetronomeBpmChanged,
    resume: session,
  );
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => PracticeScreen(
        controller: controller,
        screenWake: dependencies.screenWake,
        keepScreenAwake: settings.keepScreenOn,
      ),
    ),
  );
}

/// Sooner for a player whose hands need care, and null when turned off.
Future<BreakReminder?> _breakReminder(
  AppDependencies dependencies,
  AppSettings settings,
) async {
  if (!settings.fields.breakReminder) return null;
  GuitarDNAProfile? profile;
  try {
    profile = await dependencies.dna.load();
  } on Object catch (error, stack) {
    // A profile that can't be read must not keep anyone from practising.
    plainError('Could not load your Guitar DNA.', error, stack);
  }
  return BreakReminder(
    profile?.handsNeedCare ?? false
        ? BreakReminder.gentle
        : BreakReminder.usual,
  );
}

PracticeSessionController _controllerFor({
  required AppDependencies dependencies,
  required PracticePlan plan,
  required PracticeTheme theme,
  required AppSettings settings,
  required BreakReminder? breakReminder,
  required void Function(int bpm)? onMetronomeBpmChanged,
  ActiveSession? resume,
}) =>
    PracticeSessionController(
      plan: plan,
      monotonic: dependencies.monotonic,
      wall: dependencies.wall,
      history: dependencies.history,
      progression: dependencies.progression,
      audio: dependencies.audio,
      theme: theme,
      deadlines: dependencies.deadlines,
      activeSessions: dependencies.activeSessions,
      resume: resume,
      breakReminder: breakReminder,
      // The metronome's remembered tempo, and the callback that stores a
      // new one at a boundary rather than per slider frame.
      metronomeBpm: settings.metronomeBpm,
      // The voice is chosen in settings and is independent of the theme.
      soundPack:
          MetronomeSoundPacks.resolve(settings.metronomeSoundPackId),
      fields: settings.fields,
      insights: ({
        required String exerciseId,
        required String exerciseSlotId,
        TempoProgressionPolicy? policy,
      }) async {
        // One query per selection for the derived figures, plus the
        // stored metadata. Never per tick.
        final summary = await dependencies.progress.summarise(
          exerciseSlotId: exerciseSlotId,
          policy: policy,
        );
        final exercise = await dependencies.content.findExercise(
          exerciseId,
        );
        final tags = await dependencies.catalog.tagsFor(exerciseId);
        final topics = await dependencies.catalog.topicsFor(exerciseId);

        return ExerciseInsight(
          summary: summary,
          difficulty: exercise?.difficulty,
          tags: [for (final tag in tags) tag.displayName],
          techniques: topics,
          videoUrl: exercise?.videoUrl,
          videoLabel: exercise?.videoLabel,
        );
      },
      onMetronomeBpmChanged: onMetronomeBpmChanged,
      // Read once, at the moment the session is built. Changing the
      // setting mid-session would rewrite the rules under a running
      // timer.
      completionMode: settings.sectionCompletionMode,
    );
