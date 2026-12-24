import 'package:drift/drift.dart';

import 'tables.dart';

part 'practice_database.g.dart';

/// The data was written by a later version of the app.
///
/// Opening it anyway would mark it as older than it is, and the next upgrade
/// would then try to add what is already there.
class NewerDatabaseException implements Exception {
  const NewerDatabaseException();

  static const String message =
      'This data was saved by a newer version of Exercio.';

  @override
  String toString() => message;
}

/// The local practice database.
///
/// Pure Dart: the [QueryExecutor] is injected by whoever opens it, so this
/// package never depends on Flutter or on a platform SQLite loader. The app
/// supplies a native executor; tests supply an in-memory one.
@DriftDatabase(
  tables: [
    GuitarDnaProfiles,
    ProfileInspirations,
    ProfileInspirationTraits,
    ProfileStyles,
    PracticeTags,
    ExerciseTags,
    ExerciseTopics,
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
    ActiveSessions,
  ],
)
class PracticeDatabase extends _$PracticeDatabase {
  PracticeDatabase(super.e);

  /// Bumped only alongside a migration step in [migration]. Schema changes are
  /// **never** resolved by deleting a user's database.
  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => _allOrNothing(() async {
          await m.createAll();
          await createPartialIndexes();
        }),
        onUpgrade: (m, from, to) => _allOrNothing(() async {
          if (from > to) throw const NewerDatabaseException();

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
          if (from < 4) {
            // The practice library. Everything added here is nullable or
            // defaulted: not one existing row is rewritten, and no value is
            // invented for practice that happened before these existed.
            await m.createTable(practiceTags);
            await m.createTable(exerciseTags);
            await m.createTable(exerciseTopics);

            await m.addColumn(exercises, exercises.difficulty);
            await m.addColumn(exercises, exercises.videoUrl);
            await m.addColumn(exercises, exercises.videoLabel);

            await m.addColumn(
              sectionTemplates,
              sectionTemplates.catalogCategoryId,
            );
            await m.addColumn(
              sectionTemplates,
              sectionTemplates.catalogTopicId,
            );

            await m.addColumn(
              attemptAssessments,
              attemptAssessments.fatigueRating,
            );
            await m.addColumn(
              attemptAssessments,
              attemptAssessments.qualityScore,
            );

            await m.addColumn(settingsRows, settingsRows.practiceFields);
          }
          if (from < 5) {
            // Guitar DNA. New tables only — not one existing row is touched,
            // and an existing user simply has no profile, which is a perfectly
            // normal state that blocks nothing.
            await m.createTable(guitarDnaProfiles);
            await m.createTable(profileInspirations);
            await m.createTable(profileInspirationTraits);
            await m.createTable(profileStyles);
          }
          if (from < 6) {
            // The session in progress, saved as it happens.
            await m.createTable(activeSessions);
          }
          // Before v5 there was no profile table, and the step above has just
          // created it complete.
          if (from >= 5 && from < 7) {
            // More Guitar DNA answers, all nullable: a saved profile reads as
            // "not asked" and keeps giving the routine it gave.
            final t = guitarDnaProfiles;
            for (final column in [
              t.guitar,
              t.playedWith,
              t.cleanSkills,
              t.problem,
              t.comingUp,
              t.currentSong,
              t.backAfterBreak,
              t.stretchesBother,
              t.practiceWay,
            ]) {
              await m.addColumn(t, column);
            }
          }
          if (from < 8) {
            // The chosen language. Null follows the phone, as before.
            await m.addColumn(settingsRows, settingsRows.language);
          }
          await createPartialIndexes();
        }),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
        },
      );

  /// Runs a migration so that an interruption leaves the database as it was.
  ///
  /// The version is written inside the same transaction. drift writes it only
  /// after the migration returns, and an app killed between the two would run
  /// the same steps again and fail on every launch after that.
  Future<void> _allOrNothing(Future<void> Function() migrate) =>
      transaction(() async {
        await migrate();
        await customStatement('PRAGMA user_version = $schemaVersion;');
      });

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
