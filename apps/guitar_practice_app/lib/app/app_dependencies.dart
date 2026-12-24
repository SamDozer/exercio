import 'dart:async';
import 'dart:developer' as developer;

import 'package:drift_flutter/drift_flutter.dart';
import 'package:practice_audio_android/practice_audio_android.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import '../l10n/l10n.dart';
import '../audio/practice_audio_binding.dart';
import '../features/practice/interrupted_session.dart';
import '../features/routines/routine_repository_bundle.dart';
import '../runtime/app_system.dart';
import '../runtime/platform_monotonic_clock.dart';
import '../runtime/android_practice_deadline_scheduler.dart';
import '../runtime/practice_deadline_scheduler.dart';
import '../runtime/screen_wake.dart';
import 'seed_content.dart';

/// Wires the app together.
///
/// The composition root, and the only place that knows both the repository
/// contracts and their drift implementations. Everything above depends on the
/// contracts alone.
class AppDependencies {
  AppDependencies._({
    required this.database,
    required this.routines,
    required this.settings,
    required this.content,
    required this.catalog,
    required this.dna,
    required this.progress,
    required this.history,
    required this.notes,
    required this.progression,
    required this.audio,
    required this.monotonic,
    required this.wall,
    required this.screenWake,
    required this.deadlines,
    required this.backup,
    required this.system,
    required this.activeSessions,
    required this.interrupted,
  });

  final PracticeDatabase database;
  final RoutineRepositories routines;
  final SettingsRepository settings;

  // Practice runtime collaborators. Contracts only — no drift, no platform
  // type leaks past this object.
  final ContentRepository content;

  /// Tags and catalog links, and the derived-statistics query beside them.
  final CatalogRepository catalog;

  /// The player's Guitar DNA answers, or nothing at all. Every screen must
  /// work without one: a profile is an option, never a prerequisite.
  final DnaRepository dna;

  final DriftProgressQuery progress;
  final HistoryRepository history;
  final NotesRepository notes;
  final ProgressionQuery progression;
  final PracticeAudioBinding audio;
  final MonotonicClock monotonic;
  final WallClock wall;

  /// Display comfort only. Acquired by the practice screen and by nothing
  /// else, so no other screen can pin the display on.
  final ScreenWakeService screenWake;

  /// Arms background target cues. Sound only — never practice state.
  final PracticeDeadlineScheduler deadlines;

  /// Export, import and erase, for the whole database at once.
  final DriftDataBackup backup;
  final AppSystem system;

  /// The session being practised, saved as it happens.
  final ActiveSessionRepository activeSessions;

  /// A session the last run never finished, found while opening.
  final InterruptedSession? interrupted;

  /// Opens the on-device database and seeds it on first launch.
  ///
  /// `practice_data` stays Flutter-free; the platform executor is supplied
  /// here, which is why this lives in the app rather than the data package.
  static Future<AppDependencies> create({
    DateTime? nowUtc,
    PracticeDatabase? databaseOverride,
    PracticeAudioBinding? audioOverride,
    MonotonicClock? monotonicOverride,
    WallClock? wallOverride,
    ScreenWakeService? screenWakeOverride,
    PracticeDeadlineScheduler? deadlineOverride,
    AppSystem? systemOverride,
  }) async {
    final database = databaseOverride ??
        PracticeDatabase(driftDatabase(name: 'practice'));

    try {
      final content = DriftContentRepository(database);
      final activeSessions = DriftActiveSessionRepository(database);
      final interrupted =
          await InterruptedSession.find(activeSessions, content);
      final dependencies = AppDependencies._(
        database: database,
        routines: RoutineRepositories(
          content: content,
          catalog: DriftCatalogRepository(database),
          recent: DriftRecentExerciseQuery(database),
          atomically: database.transaction,
        ),
        settings: DriftSettingsRepository(database),
        content: content,
        catalog: DriftCatalogRepository(database),
        dna: DriftDnaRepository(database),
        progress: DriftProgressQuery(database),
        history: DriftHistoryRepository(database),
        notes: DriftNotesRepository(database),
        progression: DriftProgressionQuery(database),
        audio: audioOverride ??
            PracticeAudioBinding(
              metronome: AndroidMetronomeController(
                notificationWords: () => (
                  title: currentL10n.metronome,
                  playing: currentL10n.playing,
                  stop: currentL10n.stop,
                ),
              ),
              cuePlayer: const AndroidCuePlayer(),
            ),
        monotonic: monotonicOverride ?? PlatformMonotonicClock(),
        wall: wallOverride ?? const SystemWallClock(),
        screenWake: screenWakeOverride ?? PlatformScreenWake(),
        deadlines: deadlineOverride ?? AndroidPracticeDeadlineScheduler(),
        backup: DriftDataBackup(database),
        system: systemOverride ?? const PlatformAppSystem(),
        activeSessions: activeSessions,
        interrupted: interrupted,
      );

      // Anything a previous run armed is stale by definition. An interrupted
      // session comes back paused and arms its own when the player resumes, so
      // an alarm surviving a crash or an update must never sound into an
      // unrelated moment.
      //
      // Deliberately not awaited. Startup must not block on a platform channel:
      // the reply only arrives once the framework is pumping messages, so
      // awaiting it here would deadlock anything that builds dependencies before
      // the first frame.
      unawaited(
        dependencies.deadlines.cancelAll().catchError(
          (Object error) => developer.log(
            'stale deadline cleanup failed',
            name: 'practice.startup',
            error: error,
          ),
        ),
      );

      await SeedContent.seedIfEmpty(content, nowUtc ?? DateTime.now().toUtc());
      return dependencies;
    } on Object {
      // Released, so the next try or a rescue copy finds the file at rest. The
      // reason opening failed matters more than any trouble closing.
      try {
        await database.close();
      } on Object catch (error) {
        developer.log(
          'closing after a failed start failed too',
          name: 'practice.startup',
          error: error,
        );
      }
      rethrow;
    }
  }

  Future<void> dispose() => database.close();
}
