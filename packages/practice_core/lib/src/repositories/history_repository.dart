import '../history/completed_session.dart';
import '../history/exercise_attempt.dart';
import '../history/section_run.dart';
import '../history/session_run.dart';
import '../history/session_run_summary.dart';

/// Append-only practice history.
///
/// There is deliberately no update or delete: these are machine-recorded facts.
/// User-authored text about them lives behind [NotesRepository] and can be
/// edited freely without touching these rows.
abstract interface class HistoryRepository {
  /// Saves a finished session in ONE transaction.
  ///
  /// The only write End Session performs. Atomic for two reasons: every extra
  /// statement is another commit on a path the user is waiting on, and a
  /// process death between statements would otherwise leave attempts recorded
  /// with their ratings missing.
  Future<void> persistCompletedSession(CompletedSession session);

  Future<void> appendSessionRun(
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
  );

  Future<List<SessionRun>> listSessionRuns({int limit, int offset});

  /// Sessions for the history list, newest first, with counts computed by the
  /// query.
  ///
  /// Separate from [listSessionRuns] so rendering a list never loads every
  /// section and attempt just to show "3 sections, 5 attempts".
  Future<List<SessionRunSummary>> listSessionSummaries({
    int limit,
    int offset,
  });

  /// Headline totals across all recorded practice.
  Future<PracticeTotals> totals();

  /// Every attempt of one placement across all sessions, oldest first.
  ///
  /// Distinct from [listAttemptsForExercise]: the same exercise in a warm-up
  /// slot and a speed-work slot has different goals, and merging them would
  /// misreport both.
  Future<List<ExerciseAttempt>> listAttemptsForSlot(String exerciseSlotId);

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
