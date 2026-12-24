import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/dna/dna_answers.dart';
import 'package:guitar_practice_app/features/dna/dna_controller.dart';
import 'package:guitar_practice_app/features/dna/dna_onboarding_screen.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_controller.dart';
import 'package:guitar_practice_app/features/history/history_controller.dart';
import 'package:guitar_practice_app/features/routines/routine_editor_view_model.dart';
import 'package:guitar_practice_app/features/routines/routine_list_view_model.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

final _now = DateTime.utc(2026, 12, 24);

final _profile = GuitarDNAProfile(
  id: 'dna-1',
  createdAtUtc: _now,
  updatedAtUtc: _now,
  mission: Mission.values.first,
  sessionDurationMinutes: 60,
  daysPerWeek: 5,
  experience: ExperienceProfile.values.first,
  weakness: Weakness.values.first,
  dreamSkill: DreamSkill.values.first,
);

void main() {
  late PracticeDatabase db;
  late AppDependencies deps;

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    deps = await AppDependencies.create(
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: FakeMonotonicClock(),
      deadlineOverride: FakePracticeDeadlineScheduler(),
    );
  });
  tearDown(() => db.close());

  Future<int> count(String table) async =>
      (await db.customSelect('SELECT COUNT(*) AS n FROM $table').getSingle())
          .read<int>('n');

  test('adding after removing never reuses a position', () async {
    final list = RoutineListViewModel(deps.routines);
    final id = (await list.createRoutine('Order', _now))!;
    final editor = RoutineEditorViewModel(deps.routines, id);
    await editor.load();
    const five = Duration(minutes: 5);
    for (final name in ['A', 'B', 'C']) {
      await editor.addSection(name: name, plannedDuration: five, nowUtc: _now);
    }
    await editor.deleteSection(editor.sections.first.id, _now);
    await editor.addSection(name: 'D', plannedDuration: five, nowUtc: _now);
    expect(editor.sections.map((s) => s.name), ['B', 'C', 'D']);
    expect(editor.sections.map((s) => s.section.position), [1, 2, 3]);

    final section = editor.sections.first.id;
    for (final name in ['x', 'y', 'z']) {
      final exercise =
          (await editor.createExercise(name: name, nowUtc: _now))!;
      await editor.addExerciseToSection(
        sectionId: section,
        exerciseId: exercise.id,
        nowUtc: _now,
      );
    }
    await editor.removeSlot(editor.sections.first.slots.first.id, _now);
    await editor.addExerciseToSection(
      sectionId: section,
      exerciseId: editor.library.first.id,
      nowUtc: _now,
    );
    expect(
      editor.sections.first.slots.map((slot) => slot.position),
      [1, 2, 3],
    );
  });

  group('a typed guitarist', () {
    test('the app knows is the built-in one', () {
      final plini = InspirationRegistry.all
          .singleWhere((profile) => profile.displayName == 'Plini');
      final answers = DnaAnswers()..addCustomInspiration('  pLiNi ');
      expect(answers.inspirations.single.inspirationId, plini.id);
      expect(answers.inspirations.single.customName, isNull);

      // Typing it again must not take it away.
      answers.addCustomInspiration('Plini');
      expect(answers.inspirations, hasLength(1));

      answers.addCustomInspiration('john   PETRUCCI');
      expect(answers.inspirations.last.customName, isNull);
    });

    testWidgets('without traits says that it changes nothing', (tester) async {
      final answers = DnaAnswers.from(_profile)
        ..addCustomInspiration('My Teacher');
      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: DnaOnboardingScreen(initial: answers),
        ),
      );
      final hint =
          find.text("Pick at least one, or they won't change your routine.");
      for (var i = 0; i < 4 && hint.evaluate().isEmpty; i++) {
        await tester.tap(find.byKey(const Key('dna.next')));
        await tester.pumpAndSettle();
      }
      expect(hint, findsOneWidget);
      expect(
        tester.widget<FilledButton>(find.byKey(const Key('dna.next'))).enabled,
        isTrue,
      );

      final id = answers.inspirations.single.inspirationId;
      final trait = InspirationRegistry.traitsFor(id).first;
      final chip = find.byKey(Key('dna.trait.$id.${trait.id}'));
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(hint, findsNothing);
    });
  });

  test('a routine that fails to save leaves nothing behind', () async {
    final controller = RoutineDraftController(
      repositories: deps.routines,
      profile: _profile,
      now: () => _now,
    );
    addTearDown(controller.dispose);
    final wanted = controller.sections
        .fold(0, (total, section) => total + section.topicIds.length);
    expect(wanted, greaterThan(1));

    const tables = [
      'session_templates',
      'section_templates',
      'exercises',
      'exercise_slots',
    ];
    final before = [for (final table in tables) await count(table)];
    await db.customStatement(
      'CREATE TRIGGER full BEFORE INSERT ON exercise_slots '
      'WHEN (SELECT COUNT(*) FROM exercise_slots) >= '
      '${before.last + wanted - 1} '
      "BEGIN SELECT RAISE(ABORT, 'disk full'); END;",
    );
    expect(await controller.save(), isNull);
    expect(
      controller.error,
      'Could not save this routine. Nothing was changed.',
    );
    expect([for (final table in tables) await count(table)], before);

    await db.customStatement('DROP TRIGGER full;');
    expect(await controller.save(), isNotNull);
    expect(await count('session_templates'), before.first + 1);
  });

  test('no message shows raw error text', () async {
    final dna = DnaController(repository: deps.dna);
    final history = HistoryController(deps.history);
    final list = RoutineListViewModel(deps.routines);
    final editor = RoutineEditorViewModel(deps.routines, 'gone');
    final settings = SettingsController(deps.settings);
    await db.close();

    final messages = <String?>[];
    await dna.load();
    messages.add(dna.error);
    await dna.save(_profile);
    messages.add(dna.error);
    await dna.reset();
    messages.add(dna.error);
    await history.load();
    messages.add(history.error);
    await list.load();
    messages.add(list.error);
    await list.createRoutine('x', _now);
    messages.add(list.error);
    await editor.load();
    messages.add(editor.error);
    await settings.load();
    messages.add(settings.error);

    for (final message in messages) {
      expect(message, matches(RegExp(r'^[A-Z][A-Za-z ]+\.$')));
    }
  });
}
