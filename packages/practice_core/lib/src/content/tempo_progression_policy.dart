import 'package:meta/meta.dart';

/// An explicit tempo progression policy. Not a rules engine.
///
/// Whole-or-nothing: a policy with a start tempo but no increment describes
/// nothing, so all four fields are required. The policy itself is nullable
/// wherever it appears — an exercise without one is fully valid.
@immutable
class TempoProgressionPolicy {
  const TempoProgressionPolicy({
    required this.startBpm,
    required this.targetBpm,
    required this.incrementBpm,
    required this.cleanAttemptsRequired,
  });

  final int startBpm;
  final int targetBpm;
  final int incrementBpm;

  /// Consecutive clean attempts at the current tempo before the next tempo is
  /// recommended. Each attempt is one Start Focus -> Finish Focus cycle, so
  /// three clean attempts means three separate [ExerciseAttempt] records.
  final int cleanAttemptsRequired;

  @override
  bool operator ==(Object other) =>
      other is TempoProgressionPolicy &&
      other.startBpm == startBpm &&
      other.targetBpm == targetBpm &&
      other.incrementBpm == incrementBpm &&
      other.cleanAttemptsRequired == cleanAttemptsRequired;

  @override
  int get hashCode =>
      Object.hash(startBpm, targetBpm, incrementBpm, cleanAttemptsRequired);
}
