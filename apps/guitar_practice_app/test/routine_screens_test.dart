import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/routines/routine_editor_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_list_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/features/routines/routine_validation.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _now = DateTime.utc(2026, 7, 29, 12);

void main() {
  late PracticeDatabase db;
  late RoutineRepositories repositories;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    repositories = RoutineRepositories(
      content: DriftContentRepository(db),
      catalog: DriftCatalogRepository(db),
    );
  });

  tearDown(() => db.close());

  Widget listUnder(String themeId) => MaterialApp(
        theme: toThemeData(ThemeRegistry.resolve(themeId)),
        home: RoutineListScreen(repositories: repositories),
      );

  Widget editorUnder(String themeId, String routineId) => MaterialApp(
        theme: toThemeData(ThemeRegistry.resolve(themeId)),
        home: RoutineEditorScreen(
          repositories: repositories,
          routineId: routineId,
        ),
      );

  Future<String> seedRoutine() async {
    final template = await repositories.content.saveSessionTemplate(
      SessionTemplate(
        id: '',
        name: 'Morning Practice',
        lifecycle: Lifecycle.initial(_now),
      ),
    );
    await repositories.content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 5),
        position: 0,
        lifecycle: Lifecycle.initial(_now),
      ),
    );
    return template.id;
  }

  group('routine list screen', () {
    testWidgets('shows an empty state before anything exists', (tester) async {
      await tester.pumpWidget(listUnder('studio_dark'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('routines.empty')), findsOneWidget);
      expect(find.text('No routines yet'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('lists a persisted routine with its derived total',
        (tester) async {
      await seedRoutine();
      await tester.pumpWidget(listUnder('studio_dark'));
      await tester.pumpAndSettle();

      expect(find.text('Morning Practice'), findsOneWidget);
      expect(find.textContaining('5 min'), findsOneWidget);
    });

    testWidgets('renders under the default theme', (tester) async {
      await seedRoutine();
      await tester.pumpWidget(listUnder('studio_dark'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('routines.list')), findsOneWidget);
    });

    testWidgets('renders under a very different theme', (tester) async {
      await seedRoutine();
      await tester.pumpWidget(listUnder('practice_cartridge'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Morning Practice'), findsOneWidget);

      // Same widget tree, different theme — no feature branch on theme id.
      final context = tester.element(find.byType(RoutineListScreen));
      expect(context.practiceTheme.id, 'practice_cartridge');
    });

    testWidgets('renders under every registered theme', (tester) async {
      await seedRoutine();
      for (final theme in ThemeRegistry.all) {
        await tester.pumpWidget(listUnder(theme.id));
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: 'failed under ${theme.id}',
        );
      }
    });

    testWidgets('the add action is reachable', (tester) async {
      await tester.pumpWidget(listUnder('studio_dark'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('routines.add')), findsOneWidget);
    });
  });

  group('routine editor screen', () {
    testWidgets('shows sections and the derived total', (tester) async {
      final id = await seedRoutine();
      await tester.pumpWidget(editorUnder('studio_dark', id));
      await tester.pumpAndSettle();

      expect(find.text('Warm-up'), findsOneWidget);
      expect(find.byKey(const Key('editor.total')), findsOneWidget);
      expect(find.textContaining('Total'), findsOneWidget);
    });

    testWidgets('shows an empty state for a routine with no sections',
        (tester) async {
      final template = await repositories.content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: 'Bare',
          lifecycle: Lifecycle.initial(_now),
        ),
      );

      await tester.pumpWidget(editorUnder('studio_dark', template.id));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('editor.empty')), findsOneWidget);
    });

    testWidgets('handles a routine that does not exist', (tester) async {
      await tester.pumpWidget(editorUnder('studio_dark', 'no-such-id'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('editor.missing')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders under another theme', (tester) async {
      final id = await seedRoutine();
      await tester.pumpWidget(editorUnder('memento_chrome', id));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Warm-up'), findsOneWidget);
    });
  });

  group('validation', () {
    test('rejects blank names', () {
      expect(RoutineValidation.routineName(''), isNotNull);
      expect(RoutineValidation.routineName('   '), isNotNull);
      expect(RoutineValidation.sectionName(''), isNotNull);
      expect(RoutineValidation.exerciseName(' '), isNotNull);
      expect(RoutineValidation.routineName('Morning'), isNull);
    });

    test('rejects an overlong name', () {
      expect(RoutineValidation.routineName('x' * 200), isNotNull);
    });

    test('rejects a non-positive duration', () {
      expect(RoutineValidation.durationMinutes('0'), isNotNull);
      expect(RoutineValidation.durationMinutes('-5'), isNotNull);
      expect(RoutineValidation.durationMinutes(''), isNotNull);
      expect(RoutineValidation.durationMinutes('abc'), isNotNull);
      expect(RoutineValidation.durationMinutes('20'), isNull);
    });

    test('BPM is optional but must be sane when present', () {
      expect(RoutineValidation.optionalBpm(''), isNull);
      expect(RoutineValidation.optionalBpm('0'), isNotNull);
      expect(RoutineValidation.optionalBpm('-10'), isNotNull);
      expect(RoutineValidation.optionalBpm('900'), isNotNull);
      expect(RoutineValidation.optionalBpm('120'), isNull);
    });

    test('progression requires all four fields', () {
      expect(
        RoutineValidation.progression(
          startBpm: '100',
          targetBpm: '140',
          incrementBpm: '',
          cleanAttempts: '3',
        ),
        isNotNull,
      );
    });

    test('progression rejects a target below the start', () {
      expect(
        RoutineValidation.progression(
          startBpm: '140',
          targetBpm: '100',
          incrementBpm: '5',
          cleanAttempts: '3',
        ),
        contains('below the start'),
      );
    });

    test('progression rejects a non-positive increment or attempt count', () {
      expect(
        RoutineValidation.progression(
          startBpm: '100',
          targetBpm: '140',
          incrementBpm: '0',
          cleanAttempts: '3',
        ),
        isNotNull,
      );
      expect(
        RoutineValidation.progression(
          startBpm: '100',
          targetBpm: '140',
          incrementBpm: '5',
          cleanAttempts: '0',
        ),
        isNotNull,
      );
    });

    test('a coherent policy validates and builds', () {
      expect(
        RoutineValidation.progression(
          startBpm: '100',
          targetBpm: '140',
          incrementBpm: '5',
          cleanAttempts: '3',
        ),
        isNull,
      );

      final policy = RoutineValidation.buildProgression(
        startBpm: '100',
        targetBpm: '140',
        incrementBpm: '5',
        cleanAttempts: '3',
      );

      expect(policy!.startBpm, 100);
      expect(policy.targetBpm, 140);
      expect(policy.incrementBpm, 5);
      expect(policy.cleanAttemptsRequired, 3);
    });

    test('an incoherent policy builds to null rather than a bad object', () {
      expect(
        RoutineValidation.buildProgression(
          startBpm: '140',
          targetBpm: '100',
          incrementBpm: '5',
          cleanAttempts: '3',
        ),
        isNull,
      );
    });
  });
}
