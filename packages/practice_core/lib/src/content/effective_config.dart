import 'package:meta/meta.dart';

import 'exercise.dart';
import 'exercise_slot.dart';
import 'tempo_progression_policy.dart';

/// The values that apply to one exercise in one slot, after resolution.
@immutable
class EffectiveExerciseConfig {
  const EffectiveExerciseConfig({
    this.bpm,
    this.targetBpm,
    this.focusTargetDuration,
    this.tuningLabel,
    this.progression,
  });

  /// Starting tempo. When [progression] is non-null this is its `startBpm`;
  /// the tempo actually staged for the next attempt also considers history —
  /// see `evaluateProgression`.
  final int? bpm;

  final int? targetBpm;
  final Duration? focusTargetDuration;
  final String? tuningLabel;
  final TempoProgressionPolicy? progression;
}

/// Resolves slot override -> exercise default -> null.
///
/// Progression resolves as a WHOLE OBJECT: a slot policy replaces the exercise
/// policy entirely. Merging two partial policies would produce combinations
/// neither author intended.
///
/// When a policy resolves it is authoritative for tempo, and the static
/// `bpmOverride` / `targetBpmOverride` values are ignored. A slot never uses
/// both paths at once.
EffectiveExerciseConfig resolveExerciseConfig({
  required Exercise exercise,
  required ExerciseSlot slot,
}) {
  final progression = slot.progressionOverride ?? exercise.defaultProgression;

  if (progression != null) {
    return EffectiveExerciseConfig(
      bpm: progression.startBpm,
      targetBpm: progression.targetBpm,
      focusTargetDuration:
          slot.focusTargetDuration ?? exercise.defaultFocusDuration,
      tuningLabel: slot.tuningOverride ?? exercise.defaultTuningLabel,
      progression: progression,
    );
  }

  return EffectiveExerciseConfig(
    bpm: slot.bpmOverride ?? exercise.defaultBpm,
    targetBpm: slot.targetBpmOverride ?? exercise.targetBpm,
    focusTargetDuration:
        slot.focusTargetDuration ?? exercise.defaultFocusDuration,
    tuningLabel: slot.tuningOverride ?? exercise.defaultTuningLabel,
  );
}
