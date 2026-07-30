import '../notes/attempt_assessment.dart';
import '../notes/observation.dart';
import '../notes/practice_detail.dart';
import '../notes/session_note.dart';
import '../progression/attempt_outcome.dart';

/// User-authored text and judgement attached to history.
///
/// Everything here is editable and soft-deletable without altering the
/// machine-recorded facts underneath.
abstract interface class NotesRepository {
  Future<SessionNote?> findSessionNote(String sessionRunId);
  Future<SessionNote> saveSessionNote(SessionNote note);
  Future<void> softDeleteSessionNote(String id, DateTime nowUtc);

  Future<PracticeDetail?> findPracticeDetail(String exerciseAttemptId);
  Future<PracticeDetail> savePracticeDetail(PracticeDetail detail);
  Future<void> softDeletePracticeDetail(String id, DateTime nowUtc);

  Future<AttemptAssessment?> findAssessment(String exerciseAttemptId);

  /// Records a judgement. Setting [AttemptOutcome.unrated] soft-deletes any
  /// existing assessment, because absence and `unrated` are equivalent.
  /// Records or updates the user's judgement of one attempt.
  ///
  /// [fatigueRating] and [qualityScore] are optional and independent of the
  /// outcome: a Clean attempt may still have been rough, and quality 5 is not
  /// the same claim as Clean. Passing null leaves the stored value alone unless
  /// [clearRatings] is set, so rating an attempt again never silently discards
  /// a quality score recorded earlier.
  Future<void> rateAttempt({
    required String exerciseAttemptId,
    required AttemptOutcome outcome,
    required DateTime nowUtc,
    int? fatigueRating,
    int? qualityScore,
    bool clearRatings = false,
  });

  Future<List<Observation>> listObservationsForExercise(String exerciseId);
  Future<List<Observation>> listObservationsForRun(String sessionRunId);
  Future<Observation> saveObservation(Observation observation);
  Future<void> softDeleteObservation(String id, DateTime nowUtc);
}
