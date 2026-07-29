import 'package:drift_flutter/drift_flutter.dart';
import 'package:practice_audio_android/practice_audio_android.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import '../audio/practice_audio_binding.dart';
import '../features/routines/routine_repository_bundle.dart';
import '../runtime/platform_monotonic_clock.dart';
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
    required this.history,
    required this.notes,
    required this.progression,
    required this.audio,
    required this.monotonic,
    required this.wall,
    required this.screenWake,
  });

  final PracticeDatabase database;
  final RoutineRepositories routines;
  final SettingsRepository settings;

  // Practice runtime collaborators. Contracts only — no drift, no platform
  // type leaks past this object.
  final ContentRepository content;
  final HistoryRepository history;
  final NotesRepository notes;
  final ProgressionQuery progression;
  final PracticeAudioBinding audio;
  final MonotonicClock monotonic;
  final WallClock wall;

  /// Display comfort only. Acquired by the practice screen and by nothing
  /// else, so no other screen can pin the display on.
  final ScreenWakeService screenWake;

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
  }) async {
    final database = databaseOverride ??
        PracticeDatabase(driftDatabase(name: 'practice'));

    final content = DriftContentRepository(database);
    final dependencies = AppDependencies._(
      database: database,
      routines: RoutineRepositories(content: content),
      settings: DriftSettingsRepository(database),
      content: content,
      history: DriftHistoryRepository(database),
      notes: DriftNotesRepository(database),
      progression: DriftProgressionQuery(database),
      audio: audioOverride ??
          const PracticeAudioBinding(
            metronome: AndroidMetronomeController(),
            cuePlayer: AndroidCuePlayer(),
          ),
      monotonic: monotonicOverride ?? PlatformMonotonicClock(),
      wall: wallOverride ?? const SystemWallClock(),
      screenWake: screenWakeOverride ?? PlatformScreenWake(),
    );

    await SeedContent.seedIfEmpty(content, nowUtc ?? DateTime.now().toUtc());
    return dependencies;
  }

  Future<void> dispose() => database.close();
}
