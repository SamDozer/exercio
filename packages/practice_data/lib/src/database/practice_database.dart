import 'package:drift/drift.dart';

import 'tables.dart';

part 'practice_database.g.dart';

/// The local practice database.
///
/// Pure Dart: the [QueryExecutor] is injected by whoever opens it, so this
/// package never depends on Flutter or on a platform SQLite loader. The app
/// supplies a native executor; tests supply an in-memory one.
@DriftDatabase(
  tables: [
    SessionTemplates,
    SectionTemplates,
    Exercises,
    ExerciseSlots,
    SessionRuns,
    SectionRuns,
    ExerciseAttempts,
    SessionNotes,
    PracticeDetails,
    AttemptAssessments,
    Observations,
    SettingsRows,
  ],
)
class PracticeDatabase extends _$PracticeDatabase {
  PracticeDatabase(super.e);

  /// Bumped only alongside a migration step in [migration]. Schema changes are
  /// **never** resolved by deleting a user's database.
  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await createPartialIndexes();
        },
        onUpgrade: (m, from, to) async {
          // Each version adds its own `if (from < n)` block here.
          // Nothing is dropped, and no data is deleted.
          if (from < 2) {
            // The metronome gained its own tempo. Existing installs keep every
            // other setting and adopt the default for this one.
            await m.addColumn(settingsRows, settingsRows.metronomeBpm);
          }
          if (from < 3) {
            // The metronome gained a selectable voice. Existing installs keep
            // every other setting and adopt the default pack.
            await m.addColumn(settingsRows, settingsRows.metronomeSoundPackId);
          }
          await createPartialIndexes();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
        },
      );

  /// Partial unique indexes, which drift's annotations cannot express.
  ///
  /// Both enforce "at most one ACTIVE row per attempt": soft-deleting a row
  /// frees the slot for a replacement, which a plain unique index would block.
  Future<void> createPartialIndexes() async {
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_practice_details_one_active '
      'ON practice_details (exercise_attempt_id) '
      'WHERE deleted_at_utc IS NULL;',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_assessments_one_active '
      'ON attempt_assessments (exercise_attempt_id) '
      'WHERE deleted_at_utc IS NULL;',
    );
  }
}
