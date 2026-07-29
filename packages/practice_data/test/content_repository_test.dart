import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftContentRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftContentRepository(db);
  });

  tearDown(() => db.close());

  group('round trips', () {
    test('a session template survives a save and reload', () async {
      await repo.saveSessionTemplate(testTemplate());

      final loaded = await repo.findSessionTemplate('tpl-1');

      expect(loaded!.name, 'Normal Practice');
      expect(loaded.lifecycle.revision, 1);
    });

    test('a section keeps its planned duration as a typed Duration', () async {
      await repo.saveSection(
        testSection(plannedDuration: const Duration(minutes: 30, seconds: 30)),
      );

      final sections = await repo.listSections('tpl-1');

      expect(
        sections.single.plannedDuration,
        const Duration(minutes: 30, seconds: 30),
      );
    });

    test('an exercise round trips every optional property', () async {
      await repo.saveExercise(
        testExercise(
          defaultBpm: 90,
          targetBpm: 140,
          defaultFocusDuration: const Duration(minutes: 10),
          defaultTuningLabel: 'D A D G A D',
        ),
      );

      final loaded = (await repo.findExercise('ex-1'))!;

      expect(loaded.defaultBpm, 90);
      expect(loaded.targetBpm, 140);
      expect(loaded.defaultFocusDuration, const Duration(minutes: 10));
      expect(loaded.defaultTuningLabel, 'D A D G A D');
      expect(loaded.defaultProgression, isNull);
    });

    test('an exercise with no optional properties is valid', () async {
      await repo.saveExercise(testExercise(id: 'ex-bare', name: 'By ear'));

      final loaded = (await repo.findExercise('ex-bare'))!;

      expect(loaded.name, 'By ear');
      expect(loaded.defaultBpm, isNull);
      expect(loaded.defaultTuningLabel, isNull);
    });
  });

  group('progression storage', () {
    const policy = TempoProgressionPolicy(
      startBpm: 90,
      targetBpm: 140,
      incrementBpm: 5,
      cleanAttemptsRequired: 3,
    );

    test('a whole policy round trips from four columns', () async {
      await repo.saveExercise(testExercise(defaultProgression: policy));

      final loaded = (await repo.findExercise('ex-1'))!;

      expect(loaded.defaultProgression, policy);
    });

    test('a slot policy is stored independently of the exercise policy',
        () async {
      const slotPolicy = TempoProgressionPolicy(
        startBpm: 120,
        targetBpm: 160,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );
      await repo.saveExercise(testExercise(defaultProgression: policy));
      await repo.saveSlot(testSlot(progressionOverride: slotPolicy));

      final slot = (await repo.listSlots('sec-1')).single;
      final exercise = (await repo.findExercise('ex-1'))!;

      expect(slot.progressionOverride, slotPolicy);
      expect(exercise.defaultProgression, policy);
    });

    test('absent progression columns read back as no policy', () async {
      await repo.saveSlot(testSlot());

      expect((await repo.listSlots('sec-1')).single.progressionOverride, isNull);
    });

    test('a nonsensical policy is rejected rather than stored', () async {
      expect(
        () => repo.saveExercise(
          testExercise(
            defaultProgression: const TempoProgressionPolicy(
              startBpm: 90,
              targetBpm: 140,
              incrementBpm: 0,
              cleanAttemptsRequired: 3,
            ),
          ),
        ),
        throwsA(isA<PartialProgressionPolicyException>()),
      );
    });
  });

  group('soft delete', () {
    test('hides the row from listings but never removes it', () async {
      await repo.saveExercise(testExercise());
      await repo.softDeleteExercise('ex-1', testNow);

      expect(await repo.listExercises(), isEmpty);
      expect(await repo.findExercise('ex-1'), isNull);

      // The row is still physically present, so history can still read it.
      final raw = await db
          .customSelect('SELECT COUNT(*) AS c FROM exercises;')
          .getSingle();
      expect(raw.read<int>('c'), 1);
    });
  });

  group('ordering', () {
    test('sections come back in position order', () async {
      await repo.saveSection(testSection(id: 'b', name: 'B', position: 1));
      await repo.saveSection(testSection(id: 'a', name: 'A', position: 0));

      final names = (await repo.listSections('tpl-1')).map((s) => s.name);

      expect(names, ['A', 'B']);
    });

    test('reordering rewrites positions to match the given order', () async {
      await repo.saveSection(testSection(id: 'a', name: 'A', position: 0));
      await repo.saveSection(testSection(id: 'b', name: 'B', position: 1));
      await repo.saveSection(testSection(id: 'c', name: 'C', position: 2));

      await repo.reorderSections('tpl-1', ['c', 'a', 'b'], testNow);

      final names = (await repo.listSections('tpl-1')).map((s) => s.name);
      expect(names, ['C', 'A', 'B']);
    });

    test('reordering slots rewrites their positions too', () async {
      await repo.saveSlot(testSlot(id: 's1', position: 0));
      await repo.saveSlot(testSlot(id: 's2', position: 1));

      await repo.reorderSlots('sec-1', ['s2', 's1'], testNow);

      expect((await repo.listSlots('sec-1')).map((s) => s.id), ['s2', 's1']);
    });
  });
}
