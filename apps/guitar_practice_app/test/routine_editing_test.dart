import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/seed_content.dart';
import 'package:guitar_practice_app/features/routines/routine_editor_view_model.dart';
import 'package:guitar_practice_app/features/routines/routine_list_view_model.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _now = DateTime.utc(2026, 7, 29, 12);

void main() {
  late PracticeDatabase db;
  late RoutineRepositories repositories;
  late RoutineListViewModel list;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    repositories = RoutineRepositories(
      content: DriftContentRepository(db),
      catalog: DriftCatalogRepository(db),
    );
    list = RoutineListViewModel(repositories);
  });

  tearDown(() => db.close());

  Future<RoutineEditorViewModel> openEditor(String routineId) async {
    final editor = RoutineEditorViewModel(repositories, routineId);
    await editor.load();
    return editor;
  }

  group('routines', () {
    test('starts empty', () async {
      await list.load();
      expect(list.isEmpty, isTrue);
    });

    test('creates a routine', () async {
      final id = await list.createRoutine('Morning Practice', _now);

      expect(id, isNotNull);
      expect(list.routines.single.name, 'Morning Practice');
      expect(list.routines.single.sectionCount, 0);
    });

    test('rejects a blank name', () async {
      expect(await list.createRoutine('   ', _now), isNull);
      expect(list.routines, isEmpty);
    });

    test('renames a routine', () async {
      final id = (await list.createRoutine('Old name', _now))!;
      await list.renameRoutine(id, 'New name', _now);

      expect(list.routines.single.name, 'New name');
    });

    test('renaming something already deleted does not throw', () async {
      final id = (await list.createRoutine('Gone', _now))!;
      await list.deleteRoutine(id, _now);

      await expectLater(
        list.renameRoutine(id, 'Whatever', _now),
        completes,
      );
      expect(list.routines, isEmpty);
    });

    test('soft-deleted routines disappear from the list', () async {
      final id = (await list.createRoutine('Temporary', _now))!;
      await list.deleteRoutine(id, _now);

      expect(list.routines, isEmpty);

      // The row survives so history referencing it stays readable.
      final raw = await db
          .customSelect('SELECT COUNT(*) AS c FROM session_templates;')
          .getSingle();
      expect(raw.read<int>('c'), 1);
    });

    test('a saved routine reloads from persistence', () async {
      await list.createRoutine('Persisted', _now);

      final reopened = RoutineListViewModel(repositories);
      await reopened.load();

      expect(reopened.routines.single.name, 'Persisted');
    });

    test('the list shows a derived total, never a stored one', () async {
      final id = (await list.createRoutine('Totals', _now))!;
      final editor = await openEditor(id);

      await editor.addSection(
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );
      await editor.addSection(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 15),
        nowUtc: _now,
      );

      await list.load();
      expect(list.routines.single.plannedDuration, const Duration(minutes: 20));
      expect(list.routines.single.sectionCount, 2);
    });
  });

  group('sections', () {
    late String routineId;
    late RoutineEditorViewModel editor;

    setUp(() async {
      routineId = (await list.createRoutine('Routine', _now))!;
      editor = await openEditor(routineId);
    });

    test('adds sections in order', () async {
      await editor.addSection(
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );
      await editor.addSection(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 15),
        nowUtc: _now,
      );

      expect(editor.sections.map((s) => s.name), ['Warm-up', 'Technique']);
      expect(editor.plannedDuration, const Duration(minutes: 20));
    });

    test('accepts any free-text section name', () async {
      await editor.addSection(
        name: 'Sight Reading',
        plannedDuration: const Duration(minutes: 10),
        nowUtc: _now,
      );
      expect(editor.sections.single.name, 'Sight Reading');
    });

    test('renames a section', () async {
      await editor.addSection(
        name: 'Old',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );
      await editor.renameSection(editor.sections.single.id, 'New', _now);

      expect(editor.sections.single.name, 'New');
    });

    test('changes a section duration', () async {
      await editor.addSection(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 10),
        nowUtc: _now,
      );
      await editor.setSectionDuration(
        editor.sections.single.id,
        const Duration(minutes: 25),
        _now,
      );

      expect(editor.sections.single.plannedDuration,
          const Duration(minutes: 25));
    });

    test('deletes a section', () async {
      await editor.addSection(
        name: 'Gone',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );
      await editor.deleteSection(editor.sections.single.id, _now);

      expect(editor.sections, isEmpty);
    });

    test('reorders sections and persists the new order', () async {
      for (final name in ['A', 'B', 'C']) {
        await editor.addSection(
          name: name,
          plannedDuration: const Duration(minutes: 5),
          nowUtc: _now,
        );
      }
      final idBefore = editor.sections[2].id;

      // Move C to the front.
      await editor.reorderSections(2, 0, _now);

      expect(editor.sections.map((s) => s.name), ['C', 'A', 'B']);
      expect(
        editor.sections.first.id,
        idBefore,
        reason: 'reordering must not change identity',
      );

      // Order is stored explicitly, not inferred from creation time.
      final reopened = await openEditor(routineId);
      expect(reopened.sections.map((s) => s.name), ['C', 'A', 'B']);
    });

    test('a section with zero exercises is fully valid', () async {
      await editor.addSection(
        name: 'Just play',
        plannedDuration: const Duration(minutes: 20),
        nowUtc: _now,
      );

      expect(editor.sections.single.hasExercises, isFalse);
      expect(editor.sections.single.slots, isEmpty);
      expect(editor.plannedDuration, const Duration(minutes: 20));
    });
  });

  group('exercises', () {
    late String routineId;
    late RoutineEditorViewModel editor;
    late String sectionId;

    setUp(() async {
      routineId = (await list.createRoutine('Routine', _now))!;
      editor = await openEditor(routineId);
      await editor.addSection(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 20),
        nowUtc: _now,
      );
      sectionId = editor.sections.single.id;
    });

    test('creates a library exercise', () async {
      final exercise =
          await editor.createExercise(name: 'Legato', nowUtc: _now);

      expect(exercise!.name, 'Legato');
      expect(editor.library.map((e) => e.name), contains('Legato'));
    });

    test('adds an exercise to a section', () async {
      final exercise =
          await editor.createExercise(name: 'Legato', nowUtc: _now);
      await editor.addExerciseToSection(
        sectionId: sectionId,
        exerciseId: exercise!.id,
        nowUtc: _now,
      );

      final section = editor.sections.single;
      expect(section.slots, hasLength(1));
      expect(section.exerciseName(section.slots.single), 'Legato');
    });

    test('the same exercise can sit in two sections independently', () async {
      await editor.addSection(
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );
      final warmUpId =
          editor.sections.firstWhere((s) => s.name == 'Warm-up').id;

      final exercise = await editor.createExercise(
        name: 'Alternate Picking',
        nowUtc: _now,
      );

      await editor.addExerciseToSection(
        sectionId: sectionId,
        exerciseId: exercise!.id,
        nowUtc: _now,
      );
      await editor.addExerciseToSection(
        sectionId: warmUpId,
        exerciseId: exercise.id,
        nowUtc: _now,
      );

      final technique =
          editor.sections.firstWhere((s) => s.name == 'Technique');
      final warmUp = editor.sections.firstWhere((s) => s.name == 'Warm-up');

      expect(technique.slots.single.exerciseId, exercise.id);
      expect(warmUp.slots.single.exerciseId, exercise.id);
      expect(
        technique.slots.single.id,
        isNot(warmUp.slots.single.id),
        reason: 'one exercise, two independent placements',
      );

      // Different overrides prove the placements are genuinely independent.
      await editor.updateSlot(
        slotId: technique.slots.single.id,
        nowUtc: _now,
        bpmOverride: 140,
      );
      await editor.updateSlot(
        slotId: warmUp.slots.single.id,
        nowUtc: _now,
        bpmOverride: 80,
      );

      expect(
        editor.sections
            .firstWhere((s) => s.name == 'Technique')
            .slots
            .single
            .bpmOverride,
        140,
      );
      expect(
        editor.sections
            .firstWhere((s) => s.name == 'Warm-up')
            .slots
            .single
            .bpmOverride,
        80,
      );
    });

    test('removes an exercise from a section', () async {
      final exercise = await editor.createExercise(name: 'Legato', nowUtc: _now);
      await editor.addExerciseToSection(
        sectionId: sectionId,
        exerciseId: exercise!.id,
        nowUtc: _now,
      );

      await editor.removeSlot(editor.sections.single.slots.single.id, _now);

      expect(editor.sections.single.slots, isEmpty);
      // The exercise itself stays in the library for reuse.
      expect(editor.library.map((e) => e.name), contains('Legato'));
    });

    test('reorders exercises within a section', () async {
      for (final name in ['One', 'Two', 'Three']) {
        final exercise =
            await editor.createExercise(name: name, nowUtc: _now);
        await editor.addExerciseToSection(
          sectionId: sectionId,
          exerciseId: exercise!.id,
          nowUtc: _now,
        );
      }

      final section = editor.sections.single;
      final movedId = section.slots[2].id;
      await editor.reorderSlots(sectionId, 2, 0, _now);

      final after = editor.sections.single;
      expect(
        after.slots.map(after.exerciseName),
        ['Three', 'One', 'Two'],
      );
      expect(after.slots.first.id, movedId);

      final reopened = await openEditor(routineId);
      final persisted = reopened.sections.single;
      expect(
        persisted.slots.map(persisted.exerciseName),
        ['Three', 'One', 'Two'],
      );
    });

    test('a slot pointing at a deleted exercise degrades gracefully', () async {
      final exercise = await editor.createExercise(name: 'Doomed', nowUtc: _now);
      await editor.addExerciseToSection(
        sectionId: sectionId,
        exerciseId: exercise!.id,
        nowUtc: _now,
      );

      await repositories.content.softDeleteExercise(exercise.id, _now);
      await editor.load();

      final section = editor.sections.single;
      expect(section.exerciseName(section.slots.single), 'Removed exercise');
      expect(section.exerciseFor(section.slots.single), isNull);
      expect(editor.effectiveConfig(section.slots.single), isNull);
    });
  });

  group('exercise settings', () {
    late RoutineEditorViewModel editor;
    late String sectionId;

    setUp(() async {
      final routineId = (await list.createRoutine('Routine', _now))!;
      editor = await openEditor(routineId);
      await editor.addSection(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 20),
        nowUtc: _now,
      );
      sectionId = editor.sections.single.id;
    });

    Future<ExerciseSlot> placeExercise({
      int? defaultBpm,
      String? defaultTuningLabel,
      TempoProgressionPolicy? defaultProgression,
    }) async {
      final exercise = await editor.createExercise(
        name: 'Alternate Picking',
        nowUtc: _now,
        defaultBpm: defaultBpm,
        defaultTuningLabel: defaultTuningLabel,
        defaultProgression: defaultProgression,
      );
      await editor.addExerciseToSection(
        sectionId: sectionId,
        exerciseId: exercise!.id,
        nowUtc: _now,
      );
      return editor.sections.single.slots.single;
    }

    test('a static BPM default resolves through', () async {
      final slot = await placeExercise(defaultBpm: 110);
      expect(editor.effectiveConfig(slot)!.bpm, 110);
    });

    test('a slot BPM override wins over the default', () async {
      final slot = await placeExercise(defaultBpm: 110);
      await editor.updateSlot(
        slotId: slot.id,
        nowUtc: _now,
        bpmOverride: 132,
      );

      final updated = editor.sections.single.slots.single;
      expect(editor.effectiveConfig(updated)!.bpm, 132);
    });

    test('clearing an override falls back to the exercise default', () async {
      final slot = await placeExercise(defaultBpm: 110);
      await editor.updateSlot(slotId: slot.id, nowUtc: _now, bpmOverride: 132);
      await editor.updateSlot(slotId: slot.id, nowUtc: _now);

      final updated = editor.sections.single.slots.single;
      expect(updated.bpmOverride, isNull);
      expect(editor.effectiveConfig(updated)!.bpm, 110);
    });

    test('an optional tuning label round trips', () async {
      final slot = await placeExercise(defaultTuningLabel: 'Standard');
      expect(editor.effectiveConfig(slot)!.tuningLabel, 'Standard');
    });

    test('a slot tuning override wins', () async {
      final slot = await placeExercise(defaultTuningLabel: 'Standard');
      await editor.updateSlot(
        slotId: slot.id,
        nowUtc: _now,
        tuningOverride: 'D A D G A D',
      );

      final updated = editor.sections.single.slots.single;
      expect(editor.effectiveConfig(updated)!.tuningLabel, 'D A D G A D');
    });

    test('tuning stays absent when nothing sets it', () async {
      final slot = await placeExercise();
      expect(editor.effectiveConfig(slot)!.tuningLabel, isNull);
    });

    test('an exercise progression default resolves through', () async {
      const policy = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );
      final slot = await placeExercise(defaultProgression: policy);

      final config = editor.effectiveConfig(slot)!;
      expect(config.progression, policy);
      expect(config.bpm, 90, reason: 'policy is authoritative for tempo');
    });

    test('a slot progression override replaces the whole policy', () async {
      const exercisePolicy = TempoProgressionPolicy(
        startBpm: 80,
        targetBpm: 100,
        incrementBpm: 4,
        cleanAttemptsRequired: 2,
      );
      const slotPolicy = TempoProgressionPolicy(
        startBpm: 120,
        targetBpm: 160,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      final slot = await placeExercise(defaultProgression: exercisePolicy);
      await editor.updateSlot(
        slotId: slot.id,
        nowUtc: _now,
        progressionOverride: slotPolicy,
      );

      final updated = editor.sections.single.slots.single;
      final config = editor.effectiveConfig(updated)!;
      expect(config.progression, slotPolicy);
      expect(config.progression!.cleanAttemptsRequired, 3);
    });

    test('a focus target override round trips', () async {
      final slot = await placeExercise();
      await editor.updateSlot(
        slotId: slot.id,
        nowUtc: _now,
        focusTargetDuration: const Duration(minutes: 10),
      );

      final updated = editor.sections.single.slots.single;
      expect(
        editor.effectiveConfig(updated)!.focusTargetDuration,
        const Duration(minutes: 10),
      );
    });

    test('everything survives a full reload', () async {
      final slot = await placeExercise(defaultBpm: 100);
      await editor.updateSlot(
        slotId: slot.id,
        nowUtc: _now,
        bpmOverride: 132,
        tuningOverride: 'Drop D',
        focusTargetDuration: const Duration(minutes: 8),
        progressionOverride: const TempoProgressionPolicy(
          startBpm: 132,
          targetBpm: 160,
          incrementBpm: 4,
          cleanAttemptsRequired: 3,
        ),
      );

      final reopened = await openEditor(editor.routineId);
      final persisted = reopened.sections.single.slots.single;

      expect(persisted.bpmOverride, 132);
      expect(persisted.tuningOverride, 'Drop D');
      expect(persisted.focusTargetDuration, const Duration(minutes: 8));
      expect(persisted.progressionOverride!.targetBpm, 160);
    });
  });

  group('missing entities', () {
    test('opening a routine that does not exist reports missing', () async {
      final editor = await openEditor('no-such-routine');

      expect(editor.isMissing, isTrue);
      expect(editor.sections, isEmpty);
    });

    test('editing a section that vanished does not throw', () async {
      final routineId = (await list.createRoutine('Routine', _now))!;
      final editor = await openEditor(routineId);

      await expectLater(
        editor.renameSection('ghost', 'Nope', _now),
        completes,
      );
      await expectLater(editor.removeSlot('ghost', _now), completes);
      await expectLater(
        editor.updateSlot(slotId: 'ghost', nowUtc: _now),
        completes,
      );
    });

    test('reordering with an out-of-range index is ignored', () async {
      final routineId = (await list.createRoutine('Routine', _now))!;
      final editor = await openEditor(routineId);
      await editor.addSection(
        name: 'Only',
        plannedDuration: const Duration(minutes: 5),
        nowUtc: _now,
      );

      await expectLater(editor.reorderSections(9, 0, _now), completes);
      expect(editor.sections, hasLength(1));
    });
  });

  group('seed content', () {
    test('seeds an example routine into an empty database', () async {
      await SeedContent.seedIfEmpty(repositories.content, _now);
      await list.load();

      expect(list.routines.single.name, SeedContent.routineName);
      expect(list.routines.single.sectionCount, 3);
      expect(list.routines.single.plannedDuration,
          const Duration(minutes: 30));
    });

    test('does not seed twice', () async {
      await SeedContent.seedIfEmpty(repositories.content, _now);
      await SeedContent.seedIfEmpty(repositories.content, _now);
      await list.load();

      expect(list.routines, hasLength(1));
    });

    test('does not return after the user deletes it', () async {
      await SeedContent.seedIfEmpty(repositories.content, _now);
      await list.load();
      await list.deleteRoutine(list.routines.single.id, _now);

      await SeedContent.seedIfEmpty(repositories.content, _now);
      await list.load();

      expect(
        list.routines,
        isEmpty,
        reason: 'the example must not reappear once removed',
      );
    });

    test('the seeded routine is ordinary editable content', () async {
      await SeedContent.seedIfEmpty(repositories.content, _now);
      await list.load();

      final editor = await openEditor(list.routines.single.id);
      await editor.renameSection(editor.sections.first.id, 'Renamed', _now);

      expect(editor.sections.first.name, 'Renamed');
    });
  });
}
