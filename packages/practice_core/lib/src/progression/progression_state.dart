import 'package:meta/meta.dart';

/// Derived progression status for one exercise in one context.
///
/// Never stored. Recomputed from attempt history, so rating an attempt during
/// post-session review updates progression retroactively with no migration and
/// no recalculation job.
@immutable
class ProgressionState {
  const ProgressionState({
    required this.currentBpm,
    required this.consecutiveClean,
    required this.cleanAttemptsRequired,
    required this.recommendedNextBpm,
    required this.readyToAdvance,
    required this.atTarget,
  });

  final int currentBpm;
  final int consecutiveClean;
  final int cleanAttemptsRequired;

  /// Preselected for the next attempt. A recommendation, never a mutation, and
  /// always editable by the user before Start Focus. Tempo never changes during
  /// an active attempt.
  final int recommendedNextBpm;

  final bool readyToAdvance;
  final bool atTarget;
}
