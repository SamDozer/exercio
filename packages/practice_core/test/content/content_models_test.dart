import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

void main() {
  group('TempoProgressionPolicy', () {
    test('is whole-or-nothing: all four fields are required together', () {
      const policy = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      expect(policy.startBpm, 90);
      expect(policy.targetBpm, 140);
      expect(policy.incrementBpm, 5);
      expect(policy.cleanAttemptsRequired, 3);
    });

    test('compares by value, so resolution can swap policies safely', () {
      const a = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );
      const b = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      expect(a, equals(b));
    });
  });

  group('Exercise', () {
    test('needs only an id and a name; every practice property is optional', () {
      final exercise = Exercise(
        id: 'ex-1',
        name: 'Find melodies by ear',
        lifecycle: lifecycleFixture(),
      );

      expect(exercise.name, 'Find melodies by ear');
      expect(exercise.defaultBpm, isNull);
      expect(exercise.targetBpm, isNull);
      expect(exercise.defaultFocusDuration, isNull);
      expect(exercise.defaultProgression, isNull);
      expect(exercise.defaultTuningLabel, isNull);
    });

    test('carries an opaque tuning label the domain never interprets', () {
      final exercise = exerciseFixture(defaultTuningLabel: 'D A D G A D');
      expect(exercise.defaultTuningLabel, 'D A D G A D');
    });
  });

  group('SectionTemplate', () {
    test('planned duration is a typed Duration, never a string', () {
      final section = sectionTemplateFixture(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 30),
      );

      expect(section.plannedDuration, const Duration(minutes: 30));
      expect(section.name, 'Technique');
    });

    test('accepts any free-text name, because section kinds are not an enum', () {
      expect(sectionTemplateFixture(name: 'Sight Reading').name,
          'Sight Reading');
    });
  });

  group('Lifecycle', () {
    test('initial() starts at revision 1 and is not deleted', () {
      final lifecycle = Lifecycle.initial(DateTime.utc(2026, 7, 27));

      expect(lifecycle.revision, 1);
      expect(lifecycle.deletedAtUtc, isNull);
      expect(lifecycle.createdAtUtc, lifecycle.updatedAtUtc);
    });

    test('isDeleted reflects the tombstone', () {
      final live = Lifecycle.initial(DateTime.utc(2026, 7, 27));
      final dead = live.deleted(DateTime.utc(2026, 8, 1));

      expect(live.isDeleted, isFalse);
      expect(dead.isDeleted, isTrue);
      expect(dead.revision, 2);
    });

    test('restored() lifts the tombstone and keeps the creation time', () {
      final created = DateTime.utc(2026, 7, 27);
      final live = Lifecycle.initial(created);
      final dead = live.deleted(DateTime.utc(2026, 8, 1));

      final back = dead.restored(DateTime.utc(2026, 8, 2));

      // The same entity returns, not a copy wearing its name — which is what
      // makes an undo of a soft delete honest.
      expect(back.isDeleted, isFalse);
      expect(back.createdAtUtc, created);
      expect(back.revision, dead.revision + 1);
      expect(back.updatedAtUtc, DateTime.utc(2026, 8, 2));
    });

    test('touched() bumps the revision without deleting', () {
      final edited = Lifecycle.initial(DateTime.utc(2026, 7, 27))
          .touched(DateTime.utc(2026, 7, 28));

      expect(edited.revision, 2);
      expect(edited.isDeleted, isFalse);
      expect(edited.updatedAtUtc, DateTime.utc(2026, 7, 28));
    });
  });
}
