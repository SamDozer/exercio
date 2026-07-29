import '../history/exercise_attempt.dart';
import '../history/section_run.dart';
import '../history/session_run.dart';

/// Append-only practice history.
///
/// There is deliberately no update or delete: these are machine-recorded facts.
/// User-authored text about them lives behind [NotesRepository] and can be
/// edited freely without touching these rows.
abstract interface class HistoryRepository {
  Future<void> appendSessionRun(
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
  );

  Future<List<SessionRun>> listSessionRuns({int limit, int offset});

  Future<SessionRun?> findSessionRun(String id);

  Future<List<SectionRun>> listSectionRuns(String sessionRunId);

  Future<List<ExerciseAttempt>> listAttemptsForRun(String sessionRunId);

  /// Every attempt of one exercise across all routines, oldest first.
  Future<List<ExerciseAttempt>> listAttemptsForExercise(String exerciseId);

  /// Distinct local dates on which practice happened, newest first.
  ///
  /// Backs streak and calendar features without loading whole runs.
  Future<List<DateTime>> listPracticeDates({int limit});
}
