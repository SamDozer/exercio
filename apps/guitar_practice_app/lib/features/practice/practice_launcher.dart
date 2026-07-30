import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../app/app_dependencies.dart';
import '../../audio/metronome_sound_pack.dart';
import '../../theme/theme_adapter.dart';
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
  if (plan == null || !context.mounted) return;

  if (!plan.isPractisable) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add a section before practising.')),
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
          final controller = PracticeSessionController(
            plan: plan,
            monotonic: dependencies.monotonic,
            wall: dependencies.wall,
            history: dependencies.history,
            progression: dependencies.progression,
            audio: dependencies.audio,
            theme: theme,
            deadlines: dependencies.deadlines,
            // The metronome's remembered tempo, and the callback that stores a
            // new one at a boundary rather than per slider frame.
            metronomeBpm: settings.metronomeBpm,
            // The voice is chosen in settings and is independent of the theme.
            soundPack:
                MetronomeSoundPacks.resolve(settings.metronomeSoundPackId),
            onMetronomeBpmChanged: onMetronomeBpmChanged,
            // Read once, at the moment the session is built. Changing the
            // setting mid-session would rewrite the rules under a running
            // timer.
            completionMode: settings.sectionCompletionMode,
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
