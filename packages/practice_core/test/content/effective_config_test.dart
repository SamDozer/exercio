import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

const _slotPolicy = TempoProgressionPolicy(
  startBpm: 120,
  targetBpm: 160,
  incrementBpm: 5,
  cleanAttemptsRequired: 3,
);

const _exercisePolicy = TempoProgressionPolicy(
  startBpm: 80,
  targetBpm: 100,
  incrementBpm: 4,
  cleanAttemptsRequired: 2,
);

void main() {
  group('static tempo path', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 90),
        slot: exerciseSlotFixture(bpmOverride: 120),
      );

      expect(config.bpm, 120);
    });

    test('falls back to the exercise default when the slot is silent', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 90),
        slot: exerciseSlotFixture(),
      );

      expect(config.bpm, 90);
    });

    test('resolves to null when neither defines a value', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(),
        slot: exerciseSlotFixture(),
      );

      expect(config.bpm, isNull);
      expect(config.targetBpm, isNull);
      expect(config.focusTargetDuration, isNull);
      expect(config.tuningLabel, isNull);
      expect(config.progression, isNull);
    });
  });

  group('focus target duration', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(
          defaultFocusDuration: const Duration(minutes: 5),
        ),
        slot: exerciseSlotFixture(
          focusTargetDuration: const Duration(minutes: 10),
        ),
      );

      expect(config.focusTargetDuration, const Duration(minutes: 10));
    });
  });

  group('tuning label', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultTuningLabel: 'Standard'),
        slot: exerciseSlotFixture(tuningOverride: 'Drop D'),
      );

      expect(config.tuningLabel, 'Drop D');
    });

    test('is passed through opaquely, never parsed or normalised', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(),
        slot: exerciseSlotFixture(tuningOverride: 'D A D G A D'),
      );

      expect(config.tuningLabel, 'D A D G A D');
    });
  });

  group('progression resolution', () {
    test('resolves as a whole object, never merged field by field', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultProgression: _exercisePolicy),
        slot: exerciseSlotFixture(progressionOverride: _slotPolicy),
      );

      expect(config.progression, _slotPolicy);
      expect(config.progression!.cleanAttemptsRequired, 3);
      expect(config.progression!.incrementBpm, 5);
    });

    test('inherits the exercise default when the slot has none', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultProgression: _exercisePolicy),
        slot: exerciseSlotFixture(),
      );

      expect(config.progression, _exercisePolicy);
    });

    test('a resolved policy is authoritative for tempo, overriding static bpm',
        () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 60, targetBpm: 70),
        slot: exerciseSlotFixture(
          bpmOverride: 65,
          targetBpmOverride: 75,
          progressionOverride: _slotPolicy,
        ),
      );

      expect(config.bpm, 120, reason: 'policy startBpm, not the slot override');
      expect(config.targetBpm, 160, reason: 'policy targetBpm');
    });

    test('static overrides apply only when no policy resolves', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 60, targetBpm: 70),
        slot: exerciseSlotFixture(bpmOverride: 65, targetBpmOverride: 75),
      );

      expect(config.bpm, 65);
      expect(config.targetBpm, 75);
    });

    test('the same exercise carries different goals in different slots', () {
      final exercise = exerciseFixture(name: 'Alternate Picking');

      final warmUp = resolveExerciseConfig(
        exercise: exercise,
        slot: exerciseSlotFixture(
          id: 'slot-warmup',
          progressionOverride: _exercisePolicy,
        ),
      );
      final speed = resolveExerciseConfig(
        exercise: exercise,
        slot: exerciseSlotFixture(
          id: 'slot-speed',
          progressionOverride: _slotPolicy,
        ),
      );

      expect(warmUp.bpm, 80);
      expect(speed.bpm, 120);
    });
  });
}
