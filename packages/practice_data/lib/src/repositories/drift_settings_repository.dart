import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Drift-backed settings, stored as a single row.
class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db);

  static const _singletonId = 1;

  final PracticeDatabase _db;

  @override
  Future<AppSettings> load() async {
    final row = await (_db.select(_db.settingsRows)
          ..where((t) => t.id.equals(_singletonId)))
        .getSingleOrNull();

    // No row yet means a fresh install: the product defaults apply.
    if (row == null) return const AppSettings();

    return AppSettings(
      sectionCompletionMode: completionModeFromName(row.sectionCompletionMode),
      themeId: row.themeId,
      keepScreenOn: row.keepScreenOn,
      // Clamped on read: a corrupt or out-of-range stored tempo must never
      // reach the engine, and the metronome always has a valid BPM.
      metronomeBpm: row.metronomeBpm.clamp(
        MetronomeBpm.min,
        MetronomeBpm.max,
      ),
      metronomeSoundPackId: row.metronomeSoundPackId,
      fields: PracticeFields.fromStorage(row.practiceFields),
      language: row.language,
    );
  }

  @override
  Future<void> save(AppSettings settings) =>
      _db.into(_db.settingsRows).insertOnConflictUpdate(
            SettingsRowsCompanion.insert(
              id: const Value(_singletonId),
              sectionCompletionMode: settings.sectionCompletionMode.name,
              themeId: settings.themeId,
              keepScreenOn: settings.keepScreenOn,
              metronomeBpm: Value(
                settings.metronomeBpm.clamp(MetronomeBpm.min, MetronomeBpm.max),
              ),
              metronomeSoundPackId: Value(settings.metronomeSoundPackId),
              practiceFields: Value(settings.fields.toStorage()),
              language: Value(settings.language),
            ),
          );
}
