import '../progression/attempt_outcome.dart';

/// Supplies the attempt history that `evaluateProgression` consumes.
///
/// Separate from [HistoryRepository] because progression cares about a narrow
/// projection — tempo and judgement, oldest first — rather than whole attempts.
/// Keeping it separate stops the progression path pulling entire history rows
/// into memory to read two fields.
abstract interface class ProgressionQuery {
  /// Attempts for one slot context, oldest first.
  ///
  /// Used when the resolved policy came from an `ExerciseSlot`, so progress in
  /// a warm-up slot stays independent of progress in a speed-training slot.
  Future<List<AttemptRecord>> attemptsForSlot(String exerciseSlotId, {int limit});

  /// Attempts for one exercise across every routine, oldest first.
  ///
  /// Used when the resolved policy came from the `Exercise` default.
  Future<List<AttemptRecord>> attemptsForExercise(
    String exerciseId, {
    int limit,
  });
}
