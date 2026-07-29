import 'dart:math' as math;

import '../content/tempo_progression_policy.dart';
import 'attempt_outcome.dart';
import 'progression_state.dart';

/// Evaluates tempo progression from attempt history.
///
/// Returns null when no policy resolves — the exercise simply has no
/// progression, which is a fully valid configuration.
///
/// The streak walks backwards from the most recent attempt, counting while the
/// outcome is clean AND the tempo matches the current tempo. Shaky and failed
/// break the walk. Unrated also breaks it, without resetting anything stored:
/// progression advances on evidence, and an unrated attempt is not evidence.
ProgressionState? evaluateProgression({
  required TempoProgressionPolicy? policy,
  required List<AttemptRecord> historyOldestFirst,
}) {
  if (policy == null) return null;

  final currentBpm = _currentBpm(policy, historyOldestFirst);

  var consecutiveClean = 0;
  for (var i = historyOldestFirst.length - 1; i >= 0; i--) {
    final record = historyOldestFirst[i];
    if (record.outcome != AttemptOutcome.clean) break;
    if (record.bpmUsed != currentBpm) break;
    consecutiveClean++;
  }

  final readyToAdvance = consecutiveClean >= policy.cleanAttemptsRequired;
  final recommendedNextBpm = readyToAdvance
      ? math.min(currentBpm + policy.incrementBpm, policy.targetBpm)
      : currentBpm;

  return ProgressionState(
    currentBpm: currentBpm,
    consecutiveClean: consecutiveClean,
    cleanAttemptsRequired: policy.cleanAttemptsRequired,
    recommendedNextBpm: recommendedNextBpm,
    readyToAdvance: readyToAdvance,
    atTarget: currentBpm >= policy.targetBpm,
  );
}

/// The most recent recorded tempo, or the policy start tempo when the history
/// contains none.
int _currentBpm(
  TempoProgressionPolicy policy,
  List<AttemptRecord> historyOldestFirst,
) {
  for (var i = historyOldestFirst.length - 1; i >= 0; i--) {
    final bpm = historyOldestFirst[i].bpmUsed;
    if (bpm != null) return bpm;
  }
  return policy.startBpm;
}
