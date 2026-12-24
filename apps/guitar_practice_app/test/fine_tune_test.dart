import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/dna/dna_answers.dart';
import 'package:guitar_practice_app/features/dna/dna_controller.dart';
import 'package:guitar_practice_app/features/dna/dna_flow.dart';
import 'package:guitar_practice_app/features/dna/dna_onboarding_screen.dart';
import 'package:guitar_practice_app/features/dna/dna_result_screen.dart';
import 'package:guitar_practice_app/features/dna/fine_tune_screen.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_controller.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 12, 24, 20);

GuitarDNAProfile _profile({
  List<InspirationSelection> inspirations = const [],
  List<CleanSkill>? cleanSkills,
  PracticeProblem? problem,
  ComingUp? comingUp,
  String? song,
  bool backAfterBreak = false,
  PracticeWay? way,
}) =>
    GuitarDNAProfile(
      id: 'dna-1',
      createdAtUtc: _utc,
      updatedAtUtc: _utc,
      mission: Mission.techniqueUnreal,
      inspirations: inspirations,
      sessionDurationMinutes: 60,
      daysPerWeek: 5,
      experience: ExperienceProfile.plateaued,
      weakness: Weakness.speed,
      dreamSkill: DreamSkill.lightningSpeed,
      cleanSkills: cleanSkills,
      problem: problem,
      comingUp: comingUp,
      currentSong: song,
      backAfterBreak: backAfterBreak,
      practiceWay: way,
    );

void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;
  late RoutineRepositories repositories;
  late DnaController dna;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    content = DriftContentRepository(db);
    repositories = RoutineRepositories(
      content: content,
      catalog: DriftCatalogRepository(db),
    );
    dna = DnaController(repository: DriftDnaRepository(db), now: () => _utc);
  });

  tearDown(() async {
    dna.dispose();
    await db.close();
  });

  Widget under(Widget child, {double textScale = 1}) => MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        builder: (context, app) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: app!,
        ),
        home: child,
      );

  Future<void> tap(WidgetTester tester, String key) async {
    final finder = find.byKey(Key(key));
    // Lists build lazily, so a button may not exist until it is scrolled to.
    if (finder.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        finder,
        200,
        scrollable: find.byType(Scrollable).last,
      );
    }
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  group('the answers', () {
    test('survive editing a saved profile', () {
      final profile = _profile(
        cleanSkills: const [],
        problem: PracticeProblem.bored,
        comingUp: ComingUp.gig,
        song: 'Spain',
        backAfterBreak: true,
        way: PracticeWay.byEar,
      );
      final again = DnaAnswers.from(profile).toProfile(id: 'x', nowUtc: _utc);
      expect(again.cleanSkills, isEmpty);
      expect(again.problem, PracticeProblem.bored);
      expect(again.comingUp, ComingUp.gig);
      expect(again.currentSong, 'Spain');
      expect(again.backAfterBreak, isTrue);
      expect(again.practiceWay, PracticeWay.byEar);
    });

    test('"none of these yet" and "not answered" stay apart', () {
      final answers = DnaAnswers();
      expect(answers.cleanSkills, isNull);
      answers.toggleNoSkillsYet();
      expect(answers.cleanSkills, isEmpty);
      answers.toggleSkill(CleanSkill.oneScale);
      expect(answers.cleanSkills, [CleanSkill.oneScale]);
      answers.toggleSkill(CleanSkill.oneScale);
      expect(answers.cleanSkills, isNull);
    });

    test('a typed name becomes the guitarist it can only mean', () {
      final answers = DnaAnswers()
        ..addCustomInspiration('hendrix')
        ..addCustomInspiration('paco de lucia')
        ..addCustomInspiration('John');
      expect(
        [for (final i in answers.inspirations) i.customName],
        [null, null, 'John'],
      );
    });

    test('choosing a guitarist takes the place of the same name typed before',
        () {
      // Saved by 0.2.1, which did not have Jimi Hendrix.
      final answers = DnaAnswers.from(_profile(inspirations: const [
        InspirationSelection(
          inspirationId: 'inspiration:custom:hendrix',
          customName: 'Hendrix',
        ),
        InspirationSelection(inspirationId: 'inspiration:plini'),
        InspirationSelection(inspirationId: 'inspiration:steve-vai'),
      ]));
      expect(answers.canChooseInspiration('inspiration:jimi-hendrix'), isTrue);
      expect(answers.canChooseInspiration('inspiration:slash'), isFalse);

      answers.toggleInspiration('inspiration:jimi-hendrix');
      expect(
        [for (final i in answers.inspirations) i.inspirationId],
        [
          'inspiration:plini',
          'inspiration:steve-vai',
          'inspiration:jimi-hendrix',
        ],
      );
    });
  });

  group('setup', () {
    Future<void> openStep(WidgetTester tester, DnaAnswers answers, int step,
        {double textScale = 1}) async {
      await tester.pumpWidget(
        under(DnaOnboardingScreen(initial: answers), textScale: textScale),
      );
      await tester.pumpAndSettle();
      for (var i = 0; i < step; i++) {
        await tester.tap(find.byKey(const Key('dna.next')));
        await tester.pumpAndSettle();
      }
    }

    testWidgets('guitarists are grouped, and a search hides empty groups',
        (tester) async {
      await openStep(tester, DnaAnswers.from(_profile()), 2);
      for (final group in InspirationGroup.values) {
        expect(find.text(group.label), findsOneWidget);
      }
      await tester.enterText(
        find.byKey(const Key('dna.inspiration.search')),
        'bb king',
      );
      await tester.pumpAndSettle();
      expect(find.text('B.B. King'), findsOneWidget);
      expect(find.text(InspirationGroup.bluesAndRoots.label), findsOneWidget);
      expect(find.text(InspirationGroup.jazzFusion.label), findsNothing);
    });

    testWidgets('two and three hours come with advice', (tester) async {
      await openStep(tester, DnaAnswers.from(_profile()), 4);
      final advice = find.byKey(const Key('dna.duration.advice'));
      await tap(tester, 'dna.duration.90');
      expect(advice, findsNothing);
      await tap(tester, 'dna.duration.180');
      expect(
        tester.widget<Text>(advice).data,
        'Build up to this. Add about 10 minutes a day.',
      );
      await tap(tester, 'dna.days.7');
      expect(
        tester.widget<Text>(advice).data,
        endsWith('Keep one day a week off.'),
      );
    });

    testWidgets('every screen fits a small phone at twice the text size',
        (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final answers = DnaAnswers.from(_profile(inspirations: [
        for (final id in const ['pat-martino', 'robben-ford', 'brett-garsed'])
          InspirationSelection(
            inspirationId: 'inspiration:$id',
            traitIds: [
              for (final t in InspirationRegistry.traitsFor('inspiration:$id'))
                t.id,
            ],
          ),
      ]))
        ..sessionDurationMinutes = 180
        ..daysPerWeek = 7
        ..playedWith = PlayedWith.both
        ..cleanSkills = [...CleanSkill.values];
      for (var step = 0; step < 10; step++) {
        await openStep(tester, answers, step, textScale: 2);
        expect(tester.takeException(), isNull, reason: 'step $step');
        await tester.pumpWidget(const SizedBox());
      }
    });
  });

  group('Fine-tune', () {
    Future<void> openResult(WidgetTester tester) async {
      await dna.save(_profile(cleanSkills: CleanSkill.values));
      await tester.pumpWidget(
        under(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => showDnaResult(
                context: context,
                dna: dna,
                repositories: repositories,
                profile: dna.profile!,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tap(tester, 'dna.result.fine-tune');
    }

    testWidgets('saves, and the result behind it shows the new answers',
        (tester) async {
      await openResult(tester);
      await tap(tester, 'fine-tune.way.timeFirst');
      await tap(tester, 'fine-tune.problem.noodling');
      await tap(tester, 'fine-tune.coming-up.gig');
      await tester.enterText(
        find.byKey(const Key('fine-tune.song')),
        '  Little   Wing ',
      );
      await tap(tester, 'fine-tune.hands.stretches');
      await tap(tester, 'fine-tune.save');

      expect(find.byType(FineTuneScreen), findsNothing);
      for (final line in [
        'How you practise: Time first',
        'What goes wrong: I noodle',
        'Coming up: A gig',
        'Song: Little Wing',
        'Hands: No wide stretches',
      ]) {
        expect(find.text(line), findsOneWidget, reason: line);
      }
      final stored = (await DriftDnaRepository(db).load())!;
      expect(stored.practiceWay, PracticeWay.timeFirst);
      expect(stored.currentSong, 'Little Wing');
      expect(stored.cleanSkills, CleanSkill.values, reason: 'setup is kept');

      // The routine is built from what was just saved.
      await tap(tester, 'dna.result.build');
      final sections = tester
          .widget<RoutineDraftScreen>(find.byType(RoutineDraftScreen))
          .controller
          .sections;
      expect(sections.map((s) => s.song), contains('Little Wing'));
    });

    testWidgets('sore hands take speed bursts away, chosen or not',
        (tester) async {
      await openResult(tester);
      await tap(tester, 'fine-tune.way.speedBursts');
      await tap(tester, 'fine-tune.hands.break');
      expect(
        find.byKey(const Key('fine-tune.way.speedBursts')),
        findsNothing,
      );
      await tap(tester, 'fine-tune.save');
      expect(dna.profile!.practiceWay, isNull);
      expect(dna.profile!.backAfterBreak, isTrue);
    });

    testWidgets('Back asks before throwing answers away', (tester) async {
      await openResult(tester);
      await tap(tester, 'fine-tune.problem.bored');
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Discard your changes?'), findsOneWidget);
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.byType(DnaResultScreen), findsOneWidget);
      expect(dna.profile!.problem, isNull);
    });

    testWidgets('a failed save says so and keeps the answers', (tester) async {
      await openResult(tester);
      await tap(tester, 'fine-tune.problem.bored');
      await db.customStatement(
        'CREATE TRIGGER full BEFORE INSERT ON guitar_dna_profiles '
        "BEGIN SELECT RAISE(ABORT, 'disk full'); END;",
      );
      await tap(tester, 'fine-tune.save');
      expect(
        tester.widget<Text>(find.byKey(const Key('fine-tune.error'))).data,
        startsWith('Could not save'),
      );
      await db.customStatement('DROP TRIGGER full;');
      await tap(tester, 'fine-tune.save');
      expect(dna.profile!.problem, PracticeProblem.bored);
    });

    testWidgets('fits a small phone at twice the text size', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final profile = _profile(
        cleanSkills: CleanSkill.values,
        song: 'A song with a name that goes on for quite a while',
        way: PracticeWay.speedBursts,
      );
      await tester.pumpWidget(
        under(FineTuneScreen(dna: dna, profile: profile), textScale: 2),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('the saved routine', () {
    Future<PracticePlan> save(GuitarDNAProfile profile) async {
      final controller = RoutineDraftController(
        repositories: repositories,
        profile: profile,
        now: () => _utc,
      );
      addTearDown(controller.dispose);
      final id = await controller.save();
      expect(controller.error, isNull);
      return (await PracticePlan.load(content, id!))!;
    }

    Future<List<(SectionTemplate, Exercise, ExerciseSlot)>> slotsOf(
      PracticePlan plan,
    ) async =>
        [
          for (final section in await content.listSections(plan.template.id))
            for (final slot in await content.listSlots(section.id))
              (section, (await content.findExercise(slot.exerciseId))!, slot),
        ];

    test('climbs from the tempo the checklist gives', () async {
      final slots = await slotsOf(await save(_profile(cleanSkills: const [])));
      final picking = slots
          .firstWhere((s) => s.$1.catalogCategoryId == 'category:picking')
          .$3;
      expect(picking.progressionOverride?.startBpm, 60);
      expect(picking.progressionOverride?.targetBpm, 80);
      expect(
        slots
            .where((s) => s.$1.catalogCategoryId == 'category:technique')
            .map((s) => s.$3.progressionOverride),
        everyElement(isNull),
      );
    });

    test('an exercise with a tempo of its own keeps it', () async {
      final own = await content.saveExercise(
        Exercise(
          id: '',
          name: 'My picking drill',
          defaultBpm: 141,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      final topic = RoutineGenerator.generate(_profile(cleanSkills: const []))
          .sections
          .firstWhere((s) => s.categoryId == 'category:picking')
          .topicIds
          .first;
      await repositories.catalog.setTopicsFor(own.id, [topic]);

      final slots = await slotsOf(await save(_profile(cleanSkills: const [])));
      final slot = slots.firstWhere((s) => s.$2.id == own.id).$3;
      expect(slot.progressionOverride, isNull);
    });

    test("for \"I don't know what to do\", every exercise is timed and the "
        'times add up', () async {
      final plan = await save(
        _profile(problem: PracticeProblem.unsure, song: 'Spain'),
      );
      final perSection = <String, Duration>{};
      for (final (section, _, slot) in await slotsOf(plan)) {
        perSection[section.id] = (perSection[section.id] ?? Duration.zero) +
            slot.focusTargetDuration!;
      }
      for (final section in await content.listSections(plan.template.id)) {
        expect(perSection[section.id], section.plannedDuration);
      }
    });

    test('the song comes first, and is not created twice', () async {
      final first = await slotsOf(await save(_profile(song: 'Little Wing')));
      final repertoire = first
          .where((s) => s.$1.catalogCategoryId == 'category:repertoire')
          .toList();
      expect(repertoire.first.$2.name, 'Little Wing');

      final again = await slotsOf(await save(_profile(song: 'little wing')));
      expect(
        again.map((s) => s.$2.id),
        contains(repertoire.first.$2.id),
      );
      expect(
        (await content.listExercises())
            .where((e) => e.name.toLowerCase() == 'little wing'),
        hasLength(1),
      );
    });

    testWidgets('the draft shows the song and why it is there',
        (tester) async {
      await tester.pumpWidget(
        under(
          RoutineDraftScreen(
            controller: RoutineDraftController(
              repositories: repositories,
              profile: _profile(song: 'Little Wing'),
              now: () => _utc,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.textContaining('Little Wing').first,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('Song: Little Wing'), findsOneWidget);
    });
  });
}
