import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/dna/dna_answers.dart';
import 'package:guitar_practice_app/features/dna/dna_controller.dart';
import 'package:guitar_practice_app/features/dna/dna_onboarding_screen.dart';
import 'package:guitar_practice_app/features/dna/dna_result_screen.dart';
import 'package:guitar_practice_app/features/dna/guitar_dna_settings.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_controller.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_screen.dart';
import 'package:guitar_practice_app/features/dna/widgets/dna_radar_chart.dart';
import 'package:guitar_practice_app/features/routines/routine_list_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

GuitarDNAProfile _profile({
  Mission mission = Mission.solosTellStories,
  int minutes = 60,
  Weakness weakness = Weakness.rhythm,
  DreamSkill dream = DreamSkill.improvise,
  List<InspirationSelection> inspirations = const [],
}) {
  final base = GuitarDNAProfile(
    id: 'dna-1',
    createdAtUtc: _utc,
    updatedAtUtc: _utc,
    mission: mission,
    inspirations: inspirations,
    sessionDurationMinutes: minutes,
    daysPerWeek: 5,
    experience: ExperienceProfile.repetitiveImproviser,
    weakness: weakness,
    dreamSkill: dream,
  );
  final result = DnaEngine.compute(base);
  return base.copyWith(
    computedCategoryWeights: result.categoryScores,
    generatedPathName: result.pathName,
    generatedSummary: result.summary,
  );
}

Widget _under(Widget child) => MaterialApp(
      theme: toThemeData(ThemeRegistry.defaultTheme),
      home: child,
    );

void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;
  late RoutineRepositories repositories;
  late DriftDnaRepository dnaRepository;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    content = DriftContentRepository(db);
    repositories = RoutineRepositories(
      content: content,
      catalog: DriftCatalogRepository(db),
    );
    dnaRepository = DriftDnaRepository(db);
  });

  tearDown(() => db.close());

  group('the questionnaire', () {
    testWidgets('cannot advance until the question is answered',
        (tester) async {
      await tester.pumpWidget(_under(const DnaOnboardingScreen()));
      await tester.pumpAndSettle();

      final next = tester.widget<FilledButton>(find.byKey(const Key('dna.next')));
      expect(next.onPressed, isNull, reason: 'mission is required');

      await tester.tap(find.byKey(const Key('dna.mission.solosTellStories')));
      await tester.pumpAndSettle();

      expect(
        tester.widget<FilledButton>(find.byKey(const Key('dna.next'))).onPressed,
        isNotNull,
      );
    });

    testWidgets('going back keeps the answer that was given', (tester) async {
      final handle = tester.ensureSemantics();
      final answers = DnaAnswers();
      await tester.pumpWidget(_under(DnaOnboardingScreen(initial: answers)));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('dna.mission.ridiculousGroove')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dna.guitar.electric')), findsOneWidget);

      await tester.tap(find.byKey(const Key('dna.back')));
      await tester.pumpAndSettle();

      // Still chosen — in the answers, on the screen, and to a screen reader.
      expect(answers.mission, Mission.ridiculousGroove);
      expect(
        tester.widget<FilledButton>(find.byKey(const Key('dna.next'))).onPressed,
        isNotNull,
      );
      expect(
        tester.getSemantics(
          find.byKey(const Key('dna.mission.ridiculousGroove')),
        ),
        isSemantics(isSelected: true),
      );
      handle.dispose();
    });

    testWidgets('inspirations are optional and capped at three',
        (tester) async {
      final answers = DnaAnswers();
      await tester.pumpWidget(_under(DnaOnboardingScreen(initial: answers)));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('dna.mission.techniqueUnreal')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next'))); // no guitar
      await tester.pumpAndSettle();

      for (final id in const [
        'inspiration:joe-satriani',
        'inspiration:steve-vai',
        'inspiration:guthrie-govan',
      ]) {
        await tester.scrollUntilVisible(
          find.byKey(Key('dna.inspiration.$id')),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.tap(find.byKey(Key('dna.inspiration.$id')));
        await tester.pumpAndSettle();
      }

      expect(answers.inspirations, hasLength(3));
      expect(answers.canAddInspiration, isFalse);

      // A fourth is offered but refused, rather than silently replacing one.
      await tester.scrollUntilVisible(
        find.byKey(const Key('dna.inspiration.inspiration:plini')),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(
        find.byKey(const Key('dna.inspiration.inspiration:plini')),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      expect(answers.inspirations, hasLength(3));
    });

    testWidgets('a guitarist the app does not ship can still be chosen',
        (tester) async {
      final answers = DnaAnswers()..mission = Mission.incredibleTone;
      await tester.pumpWidget(_under(DnaOnboardingScreen(initial: answers)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next'))); // no guitar
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('dna.inspiration.search')),
        'My teacher Dave',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.inspiration.add-custom')));
      await tester.pumpAndSettle();

      expect(answers.inspirations.single.customName, 'My teacher Dave');
      expect(answers.inspirations.single.isCustom, isTrue);

      // And the general traits are offered for them.
      await tester.tap(find.byKey(const Key('dna.next')));
      await tester.pumpAndSettle();
      expect(find.text('My teacher Dave'), findsOneWidget);
      expect(
        answers.traitsFor(answers.inspirations.single),
        InspirationRegistry.generalTraits,
      );
    });

    testWidgets('finishing returns the answers, saving nothing by itself',
        (tester) async {
      DnaAnswers? returned;

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                returned = await Navigator.of(context).push<DnaAnswers>(
                  MaterialPageRoute(
                    builder: (_) => const DnaOnboardingScreen(),
                  ),
                );
              },
              child: const Text('start'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();

      Future<void> answer(String key) async {
        await tester.tap(find.byKey(Key(key)));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('dna.next')));
        await tester.pumpAndSettle();
      }

      await answer('dna.mission.fretboardInsideOut');
      expect(find.text('2 / 10'), findsOneWidget);
      await tester.tap(find.byKey(const Key('dna.guitar.classical')));
      await answer('dna.played-with.fingers');
      await tester.tap(find.byKey(const Key('dna.next'))); // no inspirations
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dna.next'))); // no traits
      await tester.pumpAndSettle();
      await answer('dna.duration.45');
      await answer('dna.experience.plateaued');
      await tester.tap(find.byKey(const Key('dna.skill.oneScale')));
      await answer('dna.skill.barreChords');
      await answer('dna.weakness.theory');
      await tester.tap(find.byKey(const Key('dna.next'))); // no styles
      await tester.pumpAndSettle();
      await answer('dna.dream.knowTheFretboard');

      expect(returned, isNotNull);
      expect(returned!.isComplete, isTrue);
      expect(returned!.mission, Mission.fretboardInsideOut);
      expect(returned!.sessionDurationMinutes, 45);
      expect(returned!.weakness, Weakness.theory);
      expect(returned!.dreamSkill, DreamSkill.knowTheFretboard);
      expect(returned!.guitar, GuitarType.classical);
      expect(returned!.playedWith, PlayedWith.fingers);
      expect(
        returned!.cleanSkills,
        unorderedEquals([CleanSkill.oneScale, CleanSkill.barreChords]),
      );
      expect(
        await dnaRepository.load(),
        isNull,
        reason: 'answering is not saving',
      );
    });
  });

  group('the result card', () {
    testWidgets('shows the path name, the chart and the chart in words',
        (tester) async {
      final profile = _profile();
      await tester.pumpWidget(
        _under(
          DnaResultScreen(
            profile: profile,
            result: DnaEngine.compute(profile),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('dna.result.path-name')), findsOneWidget);
      expect(find.byKey(const Key('dna.radar')), findsOneWidget);

      // Every dimension is also readable as text — the polygon is never the
      // only way to learn what the profile says.
      for (final dimension in DnaDimension.values) {
        expect(
          find.byKey(Key('dna.dimension.${dimension.name}')),
          findsOneWidget,
          reason: dimension.label,
        );
      }
    });

    testWidgets('the chart carries an accessible text equivalent',
        (tester) async {
      final result = DnaEngine.compute(_profile());
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        _under(Scaffold(body: DnaRadarChart(dimensions: result.dimensions))),
      );
      await tester.pumpAndSettle();

      final description = DnaRadarChart.describe(result.dimensions);
      expect(description, contains('Technique: '));
      expect(
        find.bySemanticsLabel(RegExp('Your Guitar DNA')),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('a path name describes the practice, never the player',
        (tester) async {
      for (final mission in Mission.values) {
        final name = DnaEngine.compute(_profile(mission: mission)).pathName;
        expect(name, isNot(contains(RegExp(r'\d'))));
        expect(name.toLowerCase(), isNot(contains('beginner')));
        expect(name.toLowerCase(), isNot(contains('advanced')));
      }
    });
  });

  group('the routine draft', () {
    RoutineDraftController controller({int minutes = 60}) =>
        RoutineDraftController(
          repositories: repositories,
          profile: _profile(minutes: minutes),
          now: () => _utc,
        );

    /// Pushes the draft the way the app does, on top of the routines list.
    ///
    /// Not the root route: saving pops back to whatever opened it, and a
    /// screen that is its own root cannot pop.
    Future<void> open(
      WidgetTester tester,
      RoutineDraftController draft,
    ) async {
      final navigator = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          navigatorKey: navigator,
          home: const Scaffold(body: Text('routines')),
        ),
      );
      unawaited(
        navigator.currentState!.push(
          MaterialPageRoute<String>(
            builder: (_) => RoutineDraftScreen(controller: draft),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('opens with a generated routine that nothing has saved yet',
        (tester) async {
      final draft = controller();
      await open(tester, draft);

      expect(draft.sections, hasLength(6));
      expect(draft.allocatedMinutes, 60);
      expect(
        await content.listSessionTemplates(),
        isEmpty,
        reason: 'a draft is on screen, not in the database',
      );
    });

    testWidgets('a section can be removed, and the change is not saved yet',
        (tester) async {
      final draft = controller();
      final removed = draft.sections.first.categoryId;

      await open(tester, draft);

      await tester.tap(find.byKey(Key('draft.menu.$removed')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove').last);
      await tester.pumpAndSettle();

      expect(draft.sections.map((s) => s.categoryId), isNot(contains(removed)));
      expect(await content.listSessionTemplates(), isEmpty);
    });

    testWidgets('regenerating restores what the answers suggest',
        (tester) async {
      final draft = controller();
      final original = draft.sections.map((s) => s.categoryId).toList();

      await open(tester, draft);

      draft.removeSection(0);
      draft.setMinutes(0, 99);
      await tester.pumpAndSettle();
      expect(draft.sections.map((s) => s.categoryId), isNot(original));

      await tester.tap(find.byKey(const Key('draft.regenerate')));
      await tester.pumpAndSettle();

      expect(draft.sections.map((s) => s.categoryId).toList(), original);
      expect(draft.allocatedMinutes, 60);
    });

    testWidgets('saving produces an ordinary routine', (tester) async {
      final draft = controller();
      await open(tester, draft);

      final expected = [
        for (final section in draft.sections)
          (section.categoryId, section.name, section.minutes),
      ];

      await tester.tap(find.byKey(const Key('draft.save')));
      await tester.pumpAndSettle();

      final routines = await content.listSessionTemplates();
      expect(routines, hasLength(1));

      final sections = await content.listSections(routines.single.id);
      expect(sections, hasLength(expected.length));
      for (var i = 0; i < expected.length; i++) {
        expect(sections[i].name, expected[i].$2);
        expect(sections[i].plannedDuration, Duration(minutes: expected[i].$3));
        expect(sections[i].position, i);
        expect(sections[i].catalogCategoryId, expected[i].$1);
      }
    });

    testWidgets('a saved routine practises without the profile existing',
        (tester) async {
      final draft = controller();
      await open(tester, draft);
      await tester.tap(find.byKey(const Key('draft.save')));
      await tester.pumpAndSettle();

      final routine = (await content.listSessionTemplates()).single;
      final sections = await content.listSections(routine.id);
      expect(sections, isNotEmpty);

      // Forget the answers entirely. The routine is untouched and still has
      // its exercises — nothing about execution depends on a profile.
      await dnaRepository.clear();

      expect((await content.listSessionTemplates()), hasLength(1));
      var slots = 0;
      for (final section in sections) {
        slots += (await content.listSlots(section.id)).length;
      }
      expect(slots, greaterThan(0));
    });

    testWidgets('recommended topics become real exercises, reused not '
        'duplicated', (tester) async {
      final first = controller();
      await open(tester, first);
      await tester.tap(find.byKey(const Key('draft.save')));
      await tester.pumpAndSettle();

      final afterFirst = (await content.listExercises()).length;
      expect(afterFirst, greaterThan(0));

      final second = controller();
      await open(tester, second);
      await tester.tap(find.byKey(const Key('draft.save')));
      await tester.pumpAndSettle();

      expect(
        (await content.listExercises()).length,
        afterFirst,
        reason: 'the same topics reuse the same exercises',
      );
      expect(await content.listSessionTemplates(), hasLength(2));
    });

    test('editing keeps the routine coherent', () {
      final draft = controller();

      draft.setMinutes(0, 20);
      expect(draft.sections.first.minutes, 20);

      final target = draft.availableCategories.first.id;
      draft.changeCategory(1, target);
      expect(draft.sections[1].categoryId, target);
      expect(draft.sections[1].topicIds, isEmpty,
          reason: 'topics belonged to the category that was replaced');

      // A category already present cannot be added twice.
      final existing = draft.sections.first.categoryId;
      final before = draft.sections.length;
      draft.addSection(existing);
      expect(draft.sections, hasLength(before));

      // Topics from another category are refused.
      draft.setTopics(0, ['topic:rhythm:odd-time-signatures', 'nonsense']);
      for (final id in draft.sections.first.topicIds) {
        expect(
          PracticeCatalog.findTopic(id)?.categoryId,
          draft.sections.first.categoryId,
        );
      }
    });

    test('reordering moves a section without changing the total', () {
      final draft = controller();
      final total = draft.allocatedMinutes;
      final moved = draft.sections.first.categoryId;

      draft.reorder(0, 2);

      expect(draft.sections[2].categoryId, moved);
      expect(draft.allocatedMinutes, total);
    });
  });

  group('entry points', () {
    testWidgets('an existing player is never forced through onboarding',
        (tester) async {
      await content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: 'My routine',
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      await tester.pumpWidget(
        _under(RoutineListScreen(repositories: repositories, dna: dna)),
      );
      await tester.pumpAndSettle();

      // Their routine is there, and nothing is covering it.
      expect(find.text('My routine'), findsOneWidget);
      expect(find.byType(DnaOnboardingScreen), findsNothing);
      expect(find.byType(Dialog), findsNothing);

      // The offer exists, quietly, below their own work.
      expect(find.byKey(const Key('routines.dna-prompt')), findsOneWidget);
      dna.dispose();
    });

    testWidgets('the prompt disappears once the questions are answered',
        (tester) async {
      await content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: 'My routine',
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      await dnaRepository.save(_profile());
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      await tester.pumpWidget(
        _under(RoutineListScreen(repositories: repositories, dna: dna)),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('routines.dna-prompt')), findsNothing);
      dna.dispose();
    });

    testWidgets('a new player is offered both ways to start', (tester) async {
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      await tester.pumpWidget(
        _under(RoutineListScreen(repositories: repositories, dna: dna)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Build my routine'), findsOneWidget);
      expect(find.byKey(const Key('routines.empty.manual')), findsOneWidget);
      dna.dispose();
    });

    testWidgets('without a DNA controller the screen simply omits it',
        (tester) async {
      await tester.pumpWidget(
        _under(RoutineListScreen(repositories: repositories)),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('routines.empty')), findsOneWidget);
      expect(find.text('New routine'), findsOneWidget);
      expect(find.byKey(const Key('routines.dna-prompt')), findsNothing);
    });
  });

  group('Settings', () {
    testWidgets('offers the questions when there is no profile',
        (tester) async {
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      await tester.pumpWidget(
        _under(
          Scaffold(
            body: GuitarDnaSettings(dna: dna, repositories: repositories),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('settings.dna.absent')), findsOneWidget);
      expect(find.byKey(const Key('settings.dna.start')), findsOneWidget);
      dna.dispose();
    });

    testWidgets('resetting forgets the answers and keeps the routines',
        (tester) async {
      await content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: 'My routine',
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      await dnaRepository.save(_profile());
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      await tester.pumpWidget(
        _under(
          Scaffold(
            body: GuitarDnaSettings(dna: dna, repositories: repositories),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('settings.dna.present')), findsOneWidget);

      await tester.tap(find.byKey(const Key('settings.dna.reset')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Reset'),
        ),
      );
      await tester.pumpAndSettle();

      expect(dna.hasProfile, isFalse);
      expect(await dnaRepository.load(), isNull);
      expect(await content.listSessionTemplates(), hasLength(1));
      dna.dispose();
    });

    testWidgets('changing answers starts from the ones already given',
        (tester) async {
      await dnaRepository.save(_profile(mission: Mission.ridiculousGroove));
      final dna = DnaController(repository: dnaRepository);
      await dna.load();

      final answers = DnaAnswers.from(dna.profile!);
      expect(answers.mission, Mission.ridiculousGroove);
      expect(answers.isComplete, isTrue);
      expect(answers.sessionDurationMinutes, 60);
      dna.dispose();
    });
  });
}
