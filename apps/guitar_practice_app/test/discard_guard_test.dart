import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/dna/dna_flow.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_editor_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/features/routines/slot_editor_sheet.dart';
import 'package:guitar_practice_app/features/routines/widgets/routine_widgets.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _now = DateTime.utc(2026, 12, 24);
final _life = Lifecycle.initial(_now);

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
  late RoutineRepositories repositories;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    repositories = RoutineRepositories(
      content: DriftContentRepository(db),
      catalog: DriftCatalogRepository(db),
    );
  });
  tearDown(() => db.close());

  /// A page with one button, so there is always something to go back to.
  Future<void> open(
    WidgetTester tester,
    void Function(BuildContext context) action,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: Scaffold(
          body: Center(
            child: Builder(
              builder: (context) => TextButton(
                onPressed: () => action(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> tapOutside(WidgetTester tester) async {
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  final question = find.text('Discard what you typed?');

  group('the text dialog', () {
    late List<String?> answers;
    setUp(() => answers = []);

    Future<void> prompt(WidgetTester tester) => open(
          tester,
          (context) async => answers.add(
            await promptForText(
              context,
              title: 'Session note',
              label: 'Note',
              initialValue: 'before',
            ),
          ),
        );

    testWidgets('closes at once when nothing changed', (tester) async {
      await prompt(tester);
      await tapOutside(tester);
      expect(question, findsNothing);
      expect(answers, [null]);
    });

    testWidgets('asks before losing typed text', (tester) async {
      await prompt(tester);
      await tester.enterText(find.byType(TextFormField), 'a long note');
      await tester.pump();
      await tapOutside(tester);
      expect(question, findsOneWidget);

      await tapText(tester, 'Keep editing');
      expect(find.text('a long note'), findsOneWidget);
      expect(answers, isEmpty);

      // The phone's Back asks the same.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tapText(tester, 'Discard');
      expect(answers, [null]);
    });

    testWidgets('Cancel and Save never ask', (tester) async {
      await prompt(tester);
      await tester.enterText(find.byType(TextFormField), 'one');
      await tapText(tester, 'Cancel');
      expect(question, findsNothing);
      await tapText(tester, 'open');
      await tester.enterText(find.byType(TextFormField), 'two');
      await tapText(tester, 'Save');
      expect(question, findsNothing);
      expect(answers, [null, 'two']);
    });
  });

  group('the exercise sheet', () {
    Future<void> sheet(WidgetTester tester) async {
      final content = repositories.content;
      await content.saveSessionTemplate(
        SessionTemplate(id: 'tpl', name: 'Routine', lifecycle: _life),
      );
      await content.saveSection(
        SectionTemplate(
          id: 'sec',
          sessionTemplateId: 'tpl',
          name: 'Warm-up',
          plannedDuration: const Duration(minutes: 5),
          position: 0,
          lifecycle: _life,
        ),
      );
      await content.saveExercise(
        Exercise(id: 'ex', name: 'Legato', lifecycle: _life),
      );
      await content.saveSlot(
        ExerciseSlot(
          id: 'slot',
          sectionTemplateId: 'sec',
          exerciseId: 'ex',
          position: 0,
          lifecycle: _life,
        ),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: RoutineEditorScreen(
            repositories: repositories,
            routineId: 'tpl',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tapText(tester, 'Legato');
      expect(find.byType(SlotEditorSheet), findsOneWidget);
    }

    Future<void> typeBpm(WidgetTester tester) async {
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('slot.bpm')),
          matching: find.byType(TextFormField),
        ),
        '120',
      );
      await tester.pump();
    }

    testWidgets('closes at once when nothing changed', (tester) async {
      await sheet(tester);
      await tapOutside(tester);
      expect(find.byType(SlotEditorSheet), findsNothing);
    });

    testWidgets('asks after a change, and keeps it', (tester) async {
      await sheet(tester);
      await typeBpm(tester);
      await tapOutside(tester);
      expect(question, findsOneWidget);
      await tapText(tester, 'Keep editing');
      expect(find.text('120'), findsOneWidget);
    });

    testWidgets('dragging it down cannot lose the change', (tester) async {
      await sheet(tester);
      await typeBpm(tester);
      // From the edge above the fields: lower down, a drag only scrolls.
      final top = tester.getTopLeft(find.byType(SlotEditorSheet));
      await tester.flingFrom(
        top + const Offset(40, 4),
        const Offset(0, 500),
        2000,
      );
      await tester.pumpAndSettle();
      expect(find.byType(SlotEditorSheet), findsOneWidget);
    });

    testWidgets('a tuning chip counts as a change', (tester) async {
      await sheet(tester);
      await tester.tap(find.byKey(const Key('tuning.Drop D')));
      await tester.pump();
      await tapOutside(tester);
      expect(question, findsOneWidget);
    });

    testWidgets('saving never asks', (tester) async {
      await sheet(tester);
      await typeBpm(tester);
      await tester.ensureVisible(find.byKey(const Key('slot.save')));
      await tester.tap(find.byKey(const Key('slot.save')));
      await tester.pumpAndSettle();
      expect(question, findsNothing);
      expect(find.byType(SlotEditorSheet), findsNothing);
      final slot = (await repositories.content.listSlots('sec')).single;
      expect(slot.bpmOverride, 120);
    });
  });

  group('a generated routine', () {
    final ask = find.text('Discard this routine?');

    Future<void> draft(WidgetTester tester) => open(
          tester,
          (context) => buildRoutineFrom(
            context: context,
            repositories: repositories,
            profile: _profile,
          ),
        );

    Future<void> removeFirst(WidgetTester tester) async {
      await tester.tap(find.byType(PopupMenuButton<String>).first);
      await tester.pumpAndSettle();
      await tapText(tester, 'Remove');
    }

    testWidgets('goes back at once when untouched', (tester) async {
      await draft(tester);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(ask, findsNothing);
      expect(find.byType(RoutineDraftScreen), findsNothing);
    });

    testWidgets('asks once edited', (tester) async {
      await draft(tester);
      await removeFirst(tester);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(ask, findsOneWidget);
      await tapText(tester, 'Keep editing');
      expect(find.byType(RoutineDraftScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tapText(tester, 'Discard');
      expect(find.byType(RoutineDraftScreen), findsNothing);
    });

    testWidgets('regenerating leaves nothing to lose', (tester) async {
      await draft(tester);
      await removeFirst(tester);
      await tester.tap(find.byKey(const Key('draft.regenerate')));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(RoutineDraftScreen), findsNothing);
    });

    testWidgets('saving never asks', (tester) async {
      await draft(tester);
      await removeFirst(tester);
      await tester.tap(find.byKey(const Key('draft.save')));
      await tester.pumpAndSettle();
      expect(ask, findsNothing);
      expect(find.byType(RoutineDraftScreen), findsNothing);
      expect(
        await repositories.content.listSessionTemplates(),
        hasLength(1),
      );
    });
  });
}
