import 'package:drift_flutter/drift_flutter.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import '../features/routines/routine_repository_bundle.dart';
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
  });

  final PracticeDatabase database;
  final RoutineRepositories routines;
  final SettingsRepository settings;

  /// Opens the on-device database and seeds it on first launch.
  ///
  /// `practice_data` stays Flutter-free; the platform executor is supplied
  /// here, which is why this lives in the app rather than the data package.
  static Future<AppDependencies> create({
    DateTime? nowUtc,
    PracticeDatabase? databaseOverride,
  }) async {
    final database = databaseOverride ??
        PracticeDatabase(driftDatabase(name: 'practice'));

    final content = DriftContentRepository(database);
    final dependencies = AppDependencies._(
      database: database,
      routines: RoutineRepositories(content: content),
      settings: DriftSettingsRepository(database),
    );

    await SeedContent.seedIfEmpty(content, nowUtc ?? DateTime.now().toUtc());
    return dependencies;
  }

  Future<void> dispose() => database.close();
}
