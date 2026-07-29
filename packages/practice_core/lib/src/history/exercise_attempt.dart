import 'package:meta/meta.dart';

/// One Start Focus -> Finish Focus cycle. An immutable machine-recorded fact.
///
/// Carries NO outcome, rating, or note: user judgement lives in
/// `AttemptAssessment` and `PracticeDetail`, which can be edited without
/// touching this record.
///
/// There is no repetition or pass counting inside an attempt. Three clean
/// attempts means three separate records of this type.
///
/// Deliberately has no lifecycle metadata — it is append-only.
@immutable
class ExerciseAttempt {
  const ExerciseAttempt({
    required this.id,
    required this.sessionRunId,
    required this.sectionRunId,
    required this.exerciseNameSnapshot,
    required this.activeDuration,
    required this.pausedDuration,
    required this.startedAtUtc,
    required this.endedAtUtc,
    this.exerciseId,
    this.exerciseSlotId,
    this.targetDuration,
    this.bpmUsed,
    this.targetBpm,
    this.tuningSnapshot,
  });

  final String id;
  final String sessionRunId;
  final String sectionRunId;

  /// Nullable soft reference: kept for cross-time queries such as BPM history.
  final String? exerciseId;

  /// The progression context this attempt happened in.
  final String? exerciseSlotId;

  /// Non-null, so history stays readable after content is renamed or deleted.
  final String exerciseNameSnapshot;

  final Duration? targetDuration;
  final Duration activeDuration;
  final Duration pausedDuration;
  final int? bpmUsed;
  final int? targetBpm;

  /// The tuning label in force when this attempt ran, copied forward so history
  /// stays truthful after the content is edited. Opaque free text.
  final String? tuningSnapshot;

  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// Derived, never stored. Null when the attempt had no target.
  Duration? get overrun {
    final target = targetDuration;
    if (target == null) return null;
    final over = activeDuration - target;
    return over.isNegative ? Duration.zero : over;
  }
}
