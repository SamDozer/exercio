import 'package:meta/meta.dart';

/// An attempt the reducer has finished, ready for the app to persist.
///
/// Carries no id: the reducer never generates identity. The app assigns ids and
/// links this to a `SessionRun` and `SectionRun` when writing history.
@immutable
class CompletedAttempt {
  const CompletedAttempt({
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
    this.practiceDetailDraft,
  });

  final String? exerciseId;
  final String? exerciseSlotId;
  final String exerciseNameSnapshot;
  final Duration? targetDuration;
  final Duration activeDuration;
  final Duration pausedDuration;
  final int? bpmUsed;
  final int? targetBpm;

  /// The tuning label in force for this attempt, copied forward into history.
  final String? tuningSnapshot;

  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// Optional free text captured before the attempt started. Becomes a
  /// `PracticeDetail` if present.
  final String? practiceDetailDraft;

  /// Derived, never stored. Null when the attempt had no target.
  Duration? get overrunAgainstTarget {
    final target = targetDuration;
    if (target == null) return null;
    final over = activeDuration - target;
    return over.isNegative ? Duration.zero : over;
  }
}
