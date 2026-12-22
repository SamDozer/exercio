import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/practice/exercise_insight.dart';
import 'package:guitar_practice_app/features/practice/widgets/exercise_info_panel.dart';
import 'package:guitar_practice_app/features/routines/catalog_picker.dart';
import 'package:guitar_practice_app/features/routines/routine_editor_view_model.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_screen.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:guitar_practice_app/app/seed_content.dart';
import 'package:practice_data/practice_data.dart';

import 'support/fake_recent_exercises.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

class _InMemorySettings implements SettingsRepository {
  AppSettings stored = const AppSettings();

  @override
  Future<AppSettings> load() async => stored;
  @override
  Future<void> save(AppSettings settings) async => stored = settings;
}

void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;
  late DriftCatalogRepository catalog;
  late RoutineRepositories repositories;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    content = DriftContentRepository(db);
    catalog = DriftCatalogRepository(db);
    repositories = RoutineRepositories(content: content, catalog: catalog);
  });

  tearDown(() => db.close());

  Future<RoutineEditorViewModel> editor() async {
    final routine = await content.saveSessionTemplate(
      SessionTemplate(
        id: '',
        name: 'My routine',
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    final model = RoutineEditorViewModel(repositories, routine.id);
    await model.load();
    return model;
  }

  test('renaming or resizing a section keeps its category', () async {
    final model = await editor();
    final section = await model.addSection(
      name: 'Picking',
      plannedDuration: const Duration(minutes: 10),
      nowUtc: _utc,
      catalogCategoryId: 'category:picking',
      catalogTopicId: 'topic:picking:alternate-picking',
    );

    await model.renameSection(section.id, 'Right hand', _utc);
    await model.setSectionDuration(
      section.id,
      const Duration(minutes: 20),
      _utc,
    );

    final saved = model.sections.single.section;
    expect(saved.name, 'Right hand');
    expect(saved.catalogCategoryId, 'category:picking');
    expect(saved.catalogTopicId, 'topic:picking:alternate-picking');
  });

  group('adding a section from the catalog', () {
    test('a category becomes a section with its provenance', () async {
      final model = await editor();

      await model.addSection(
        name: 'Picking',
        plannedDuration: const Duration(minutes: 10),
        nowUtc: _utc,
        catalogCategoryId: 'category:picking',
      );

      final section = model.sections.single;
      expect(section.name, 'Picking');
      expect(section.section.catalogCategoryId, 'category:picking');
      expect(section.section.catalogTopicId, isNull);
      // A category section requires no exercises at all.
      expect(section.hasExercises, isFalse);
    });

    test('a topic can instead become the section itself', () async {
      final model = await editor();

      await model.addSection(
        name: 'Alternate Picking',
        plannedDuration: const Duration(minutes: 10),
        nowUtc: _utc,
        catalogCategoryId: 'category:picking',
        catalogTopicId: 'topic:picking:alternate-picking',
      );

      final section = model.sections.single;
      expect(section.name, 'Alternate Picking');
      expect(section.section.catalogTopicId,
          'topic:picking:alternate-picking');
    });

    test('anything typed is a valid section', () async {
      final model = await editor();

      for (final name in [
        'John Petrucci picking torture',
        'Tuesday technique',
        'Weird diminished sequence',
        'My exercise',
      ]) {
        await model.addSection(
          name: name,
          plannedDuration: const Duration(minutes: 5),
          nowUtc: _utc,
        );
      }

      expect(model.sections.map((s) => s.name), [
        'John Petrucci picking torture',
        'Tuesday technique',
        'Weird diminished sequence',
        'My exercise',
      ]);
      // Classification is never required.
      expect(
        model.sections.every((s) => s.section.catalogCategoryId == null),
        isTrue,
      );
    });

    test('an existing category section is never silently changed', () async {
      final model = await editor();
      final first = await model.addSection(
        name: 'Picking',
        plannedDuration: const Duration(minutes: 10),
        nowUtc: _utc,
        catalogCategoryId: 'category:picking',
      );

      // Adding another Picking section is an explicit act, and leaves the
      // first exactly as it was.
      await model.addSection(
        name: 'Picking',
        plannedDuration: const Duration(minutes: 8),
        nowUtc: _utc,
        catalogCategoryId: 'category:picking',
      );

      expect(model.sections, hasLength(2));
      expect(model.sectionsInCategory('category:picking'), hasLength(2));
      final unchanged =
          model.sections.firstWhere((s) => s.id == first.id);
      expect(unchanged.plannedDuration, const Duration(minutes: 10));
    });
  });

  group('adding an exercise from a topic', () {
    test('creates the exercise and links it to the topic', () async {
      final model = await editor();

      final exercise = await model.exerciseForTopic(
        topicId: 'topic:picking:alternate-picking',
        name: 'Alternate Picking',
        nowUtc: _utc,
      );

      expect(exercise!.name, 'Alternate Picking');
      expect(
        await catalog.topicsFor(exercise.id),
        ['topic:picking:alternate-picking'],
      );
    });

    test('choosing the same topic again reuses the exercise', () async {
      final model = await editor();

      final first = await model.exerciseForTopic(
        topicId: 'topic:picking:alternate-picking',
        name: 'Alternate Picking',
        nowUtc: _utc,
      );
      final second = await model.exerciseForTopic(
        topicId: 'topic:picking:alternate-picking',
        name: 'Alternate Picking',
        nowUtc: _utc,
      );

      // A repeated simple add must not litter the library with duplicates.
      expect(second!.id, first!.id);
      expect(await content.listExercises(), hasLength(1));
    });

    test('the link survives the user renaming their exercise', () async {
      final model = await editor();
      final exercise = await model.exerciseForTopic(
        topicId: 'topic:picking:alternate-picking',
        name: 'Alternate Picking',
        nowUtc: _utc,
      );

      await content.saveExercise(
        Exercise(
          id: exercise!.id,
          name: 'Gilbert torture',
          lifecycle: exercise.lifecycle.touched(_utc),
        ),
      );

      expect(
        await catalog.topicsFor(exercise.id),
        ['topic:picking:alternate-picking'],
      );
      // And it is still the one reused next time.
      final again = await model.exerciseForTopic(
        topicId: 'topic:picking:alternate-picking',
        name: 'Alternate Picking',
        nowUtc: _utc,
      );
      expect(again!.name, 'Gilbert torture');
    });
  });

  group('the picker', () {
    Widget under(Widget child) => MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: Scaffold(body: child),
        );

    /// The results list is lazy, so a row below the fold does not exist until
    /// scrolled to — exactly what a real thumb has to do.
    Future<void> reveal(WidgetTester tester, Finder finder) async {
      await tester.scrollUntilVisible(
        finder,
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
    }

    testWidgets('offers all 15 categories before anything is typed',
        (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(title: 'Add section')),
      );
      await tester.pumpAndSettle();

      for (final category in PracticeCatalog.categories) {
        await reveal(tester, find.byKey(Key('picker.result.${category.id}')));
        expect(
          find.byKey(Key('picker.result.${category.id}')),
          findsOneWidget,
          reason: category.name,
        );
      }
    });

    testWidgets('typing always offers to create exactly that', (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(title: 'Add section')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('picker.search')),
        'John Petrucci picking torture',
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('picker.custom')), findsOneWidget);
      expect(find.text('Create "John Petrucci picking torture"'),
          findsOneWidget);
    });

    testWidgets('searching finds topics and keeps their category',
        (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(title: 'Add section')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('picker.search')), 'triad');
      await tester.pumpAndSettle();

      // Both Triads entries exist as separate rows, distinguished by the
      // category each belongs to.
      expect(
        find.byKey(const Key('picker.result.topic:fretboard-knowledge:triads')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('picker.result.topic:chords:triads')),
        findsOneWidget,
      );
      expect(find.text('Triads'), findsNWidgets(2));
      // And the related entry is still found.
      expect(
        find.byKey(
          const Key('picker.result.topic:fretboard-knowledge:triad-inversions'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('opening a category shows its topics and a use-as-section '
        'action', (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(title: 'Add section')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('picker.result.category:picking')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('picker.useCategory')), findsOneWidget);
      expect(find.text('Use Picking as section'), findsOneWidget);
      expect(find.text('Alternate Picking'), findsOneWidget);

      await reveal(
        tester,
        find.byKey(const Key('picker.result.topic:picking:tremolo-picking')),
      );
      expect(find.text('Tremolo Picking'), findsOneWidget);
    });

    testWidgets('an exercise picker scoped to a category starts there',
        (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(
          title: 'Add exercise',
          scopeCategoryId: 'category:legato',
          topicsOnly: true,
        )),
      );
      await tester.pumpAndSettle();

      expect(find.text('Hammer-ons'), findsOneWidget);
      // Categories are not offered as exercises.
      expect(find.byKey(const Key('picker.result.category:legato')),
          findsNothing);
    });

    testWidgets('an unscoped exercise search reaches the whole catalog',
        (tester) async {
      await tester.pumpWidget(
        under(const CatalogPickerSheet(
          title: 'Add exercise',
          topicsOnly: true,
        )),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('picker.search')), 'bebop');
      await tester.pumpAndSettle();

      expect(find.text('Bebop Language'), findsOneWidget);
    });

    testWidgets('existing exercises are offered before creating more',
        (tester) async {
      await tester.pumpWidget(
        under(
          CatalogPickerSheet(
            title: 'Add exercise',
            topicsOnly: true,
            recentQuery: FakeRecentExerciseQuery([
              RecentExercise(id: 'ex-1', name: 'Paul Gilbert Sixes'),
              RecentExercise(id: 'ex-2', name: '16th-note String Crossing'),
            ]),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Recent exercises'), findsOneWidget);
      expect(find.text('Paul Gilbert Sixes'), findsOneWidget);
    });
  });

  group('the exercise info panel', () {
    Widget panelUnder(PracticeFields fields, ExerciseInsight insight) =>
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: Scaffold(
            body: ExerciseInfoPanel(
              fields: fields,
              summary: insight.summary,
              difficulty: insight.difficulty,
              tags: insight.tags,
              techniques: insight.techniques,
            ),
          ),
        );

    ExerciseInsight insight({
      int? currentBpm = 135,
      int? targetBpm = 160,
      int streak = 3,
      int? difficulty = 4,
      List<String> tags = const ['Fusion'],
      List<String> techniques = const ['topic:picking:alternate-picking'],
      int points = 3,
    }) =>
        ExerciseInsight(
          summary: ExerciseProgressSummary(
            points: [
              for (var i = 0; i < points; i++)
                ProgressPoint(
                  at: _utc.add(Duration(days: i)),
                  bpm: 120 + i * 5,
                  outcome: AttemptOutcome.clean,
                ),
            ],
            cleanStreak: streak,
            currentBpm: currentBpm,
            targetBpm: targetBpm,
          ),
          difficulty: difficulty,
          tags: tags,
          techniques: techniques,
        );

    testWidgets('shows every enabled field', (tester) async {
      await tester.pumpWidget(
        panelUnder(PracticeFields.defaults, insight()),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.info.currentBpm')), findsOneWidget);
      expect(find.byKey(const Key('practice.info.targetBpm')), findsOneWidget);
      expect(find.byKey(const Key('practice.info.difficulty')), findsOneWidget);
      expect(find.byKey(const Key('practice.info.streak')), findsOneWidget);
      expect(find.byKey(const Key('practice.info.graph')), findsOneWidget);
      expect(find.text('★★★★☆'), findsOneWidget);
      // The technique shows its catalog name, not its id.
      expect(find.text('Alternate Picking'), findsOneWidget);
    });

    testWidgets('hides each field when it is turned off', (tester) async {
      await tester.pumpWidget(
        panelUnder(
          PracticeFields.defaults.copyWith(
            currentBpm: false,
            targetBpm: false,
            difficulty: false,
            streak: false,
            progressGraph: false,
            tags: false,
            techniquesTrained: false,
          ),
          insight(),
        ),
      );
      await tester.pumpAndSettle();

      // Nothing enabled means nothing shown at all — not an empty box.
      expect(find.byKey(const Key('practice.exerciseInfo')), findsNothing);
    });

    testWidgets('turning a field back on shows the value again',
        (tester) async {
      final data = insight();

      await tester.pumpWidget(
        panelUnder(
          PracticeFields.defaults.copyWith(difficulty: false),
          data,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('practice.info.difficulty')), findsNothing);

      await tester.pumpWidget(panelUnder(PracticeFields.defaults, data));
      await tester.pumpAndSettle();

      // The value was never touched by the toggle.
      expect(find.text('★★★★☆'), findsOneWidget);
    });

    testWidgets('one point is not a graph', (tester) async {
      await tester.pumpWidget(
        panelUnder(PracticeFields.defaults, insight(points: 1)),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.info.graph')), findsNothing);
    });

    testWidgets('an unconfigured target simply is not shown', (tester) async {
      await tester.pumpWidget(
        panelUnder(PracticeFields.defaults, insight(targetBpm: null)),
      );
      await tester.pumpAndSettle();

      // No target is invented when no progression is configured.
      expect(find.byKey(const Key('practice.info.targetBpm')), findsNothing);
      expect(find.byKey(const Key('practice.info.currentBpm')), findsOneWidget);
    });

    testWidgets('a brand new exercise shows nothing rather than zeroes',
        (tester) async {
      await tester.pumpWidget(
        panelUnder(
          PracticeFields.defaults,
          const ExerciseInsight(summary: ExerciseProgressSummary.empty),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.exerciseInfo')), findsNothing);
    });
  });

  group('practice field settings', () {
    Widget settingsUnder(SettingsController controller) => ListenableBuilder(
          listenable: controller,
          builder: (context, _) => MaterialApp(
            theme: toThemeData(controller.theme),
            home: SettingsScreen(controller: controller),
          ),
        );

    testWidgets('every toggle is offered and persists', (tester) async {
      final store = _InMemorySettings();
      final controller = SettingsController(store);
      await controller.load();

      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      for (final key in [
        'targetBpm',
        'currentBpm',
        'progressGraph',
        'streak',
        'techniquesTrained',
        'fatigueRating',
        'qualityScore',
        'outcomeRating',
      ]) {
        await tester.scrollUntilVisible(
          find.byKey(Key('settings.field.$key')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.byKey(Key('settings.field.$key')), findsOneWidget,
            reason: key);
      }

      await tester.scrollUntilVisible(
        find.byKey(const Key('settings.field.fatigueRating')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('settings.field.fatigueRating')));
      await tester.pumpAndSettle();

      expect(controller.fields.fatigueRating, isTrue);
      expect(store.stored.fields.fatigueRating, isTrue);
    });

    testWidgets('turning outcomes off explains what it costs', (tester) async {
      final controller = SettingsController(_InMemorySettings());
      await controller.load();

      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      await controller.setFields(
        PracticeFields.defaults.copyWith(outcomeRating: false),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings.practiceFields')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      // Explained, never prevented.
      expect(find.byKey(const Key('settings.outcomeNote')), findsOneWidget);
      expect(find.textContaining('will not advance'), findsOneWidget);
    });

    test('defaults match the specified visibility', () async {
      const fields = PracticeFields.defaults;

      expect(fields.targetBpm, isTrue);
      expect(fields.currentBpm, isTrue);
      expect(fields.progressGraph, isTrue);
      expect(fields.streak, isTrue);
      expect(fields.difficulty, isTrue);
      expect(fields.tags, isTrue);
      expect(fields.videoReference, isFalse);
      expect(fields.techniquesTrained, isTrue);
      expect(fields.fatigueRating, isFalse);
      expect(fields.qualityScore, isTrue);
      expect(fields.outcomeRating, isTrue);
    });

    test('with every rating off, nothing is asked after an attempt', () {
      const none = PracticeFields(
        outcomeRating: false,
        qualityScore: false,
        fatigueRating: false,
      );

      expect(none.showsAnyRating, isFalse);
      expect(PracticeFields.defaults.showsAnyRating, isTrue);
    });
  });

  group('the seeded routine is not replaced by the catalog', () {
    test('a fresh install still gets one small example routine', () async {
      await SeedContent.seedIfEmpty(content, _utc);

      final routines = await content.listSessionTemplates();
      expect(routines, hasLength(1));
      expect(routines.single.name, '30 Minute Practice');

      // Emphatically not fifteen sections, one per category.
      final sections = await content.listSections(routines.single.id);
      expect(sections, hasLength(3));
    });
  });
}
