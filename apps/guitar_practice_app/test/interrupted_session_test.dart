import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/interrupted_session.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/session_summary_screen.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/theme/practice_theme.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart';
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

const _minute = Duration(minutes: 1);

/// 19:10 in Cairo, where it is UTC+2.
final _saved = DateTime.utc(2026, 12, 24, 17, 10);

void main() {
  late PracticeDatabase db;
  late DriftActiveSessionRepository store;
  late SessionTemplate routine;
  late List<SectionTemplate> sections;
  late FakeMonotonicClock clock;

  Future<AppDependencies> open() => AppDependencies.create(
        databaseOverride: db,
        audioOverride: PracticeAudioBinding(
          metronome: FakeMetronomeController(),
          cuePlayer: FakeCuePlayer(),
        ),
        monotonicOverride: clock,
        wallOverride: FakeWallClock(
          _saved.add(const Duration(hours: 2)),
          timezoneOffsetMinutes: 120,
        ),
        deadlineOverride: FakePracticeDeadlineScheduler(),
      );

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    store = DriftActiveSessionRepository(db);
    clock = FakeMonotonicClock();
    final first = await open();
    routine = (await first.content.listSessionTemplates()).single;
    sections = await first.content.listSections(routine.id);
  });
  tearDown(() => db.close());

  /// Practising the second section, five exercises in.
  ActiveSession session({
    Duration active = const Duration(minutes: 14),
    int attempts = 4,
    bool running = true,
  }) =>
      ActiveSession(
        sessionRunId: 'run-1',
        templateId: routine.id,
        routineName: 'Normal Practice',
        startedAtUtc: _saved.subtract(_minute * 40),
        savedAtUtc: _saved,
        timezoneOffsetMinutes: 120,
        completionMode: SectionCompletionMode.manual,
        currentIndex: 1,
        autoAdvancePending: false,
        metronomeBpm: 96,
        sections: [
          for (var i = 0; i < sections.length; i++)
            ActiveSection(
              sectionRunId: 'sr-$i',
              sectionTemplateId: sections[i].id,
              name: sections[i].name,
              position: i,
              plannedDuration: sections[i].plannedDuration,
              activeDuration: switch (i) {
                0 when attempts > 0 => _minute * 20,
                1 => active,
                _ => Duration.zero,
              },
              pausedDuration: Duration.zero,
              targetCueEmitted: true,
            ),
        ],
        attempts: [
          for (var i = 0; i < attempts; i++)
            ExerciseAttempt(
              id: 'a-$i',
              sessionRunId: 'run-1',
              sectionRunId: 'sr-0',
              exerciseNameSnapshot: 'Exercise $i',
              activeDuration: _minute * 4,
              pausedDuration: Duration.zero,
              startedAtUtc: _saved.subtract(_minute * 40),
              endedAtUtc: _saved.subtract(_minute * 36),
            ),
        ],
        focus: !running
            ? null
            : ActiveFocus(
                attemptId: 'a-running',
                exerciseName: 'Legato',
                startedAtUtc: _saved.subtract(_minute * 3),
                activeDuration: _minute * 3,
                pausedDuration: Duration.zero,
                targetCueEmitted: false,
              ),
      );

  Future<AppDependencies> launch(
    WidgetTester tester, {
    PracticeTheme? theme,
    double textScale = 1,
  }) async {
    final deps = await open();
    final settings = SettingsController(deps.settings);
    await settings.load();
    addTearDown(settings.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: toThemeData(theme ?? ThemeRegistry.defaultTheme),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: AppShell(dependencies: deps, settings: settings),
      ),
    );
    await tester.pumpAndSettle();
    return deps;
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  final prompt = find.byKey(const Key('interrupted'));

  testWidgets('says what was interrupted', (tester) async {
    await store.save(session());
    await launch(tester);

    expect(find.text('Your session was interrupted'), findsOneWidget);
    expect(
      find.descendant(of: prompt, matching: find.text('Normal Practice')),
      findsOneWidget,
    );
    expect(find.text('34 min · 5 exercises · today at 19:10'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Save and finish'), findsOneWidget);
    expect(find.text('Discard'), findsOneWidget);
  });

  testWidgets('has to be answered', (tester) async {
    await store.save(session());
    await launch(tester);

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(prompt, findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(prompt, findsOneWidget);
    expect(await store.load(), isNotNull);
  });

  testWidgets('Continue opens practice paused where it stopped',
      (tester) async {
    await store.save(session());
    await launch(tester);
    await tap(tester, 'interrupted.continue');

    expect(find.byType(PracticeScreen), findsOneWidget);
    expect(find.byKey(const Key('practice.paused')), findsOneWidget);
    Text text(String key) => tester.widget<Text>(find.byKey(Key(key)));
    expect(text('practice.sectionName').data, sections[1].name);
    expect(text('practice.sectionElapsed').data, '14:00');
    expect(text('practice.focusElapsed').data, '03:00');

    // Time passes, but nothing counts until Resume.
    clock.advance(_minute * 9);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(text('practice.sectionElapsed').data, '14:00');
    expect(await store.load(), isNotNull);
  });

  testWidgets('Save and finish records it once, ended at the last save',
      (tester) async {
    await store.save(session());
    final deps = await launch(tester);
    await tap(tester, 'interrupted.finish');

    expect(find.byType(SessionSummaryScreen), findsOneWidget);
    final run = (await deps.history.listSessionRuns()).single;
    expect(run.id, 'run-1');
    expect(run.activeDuration, _minute * 34);
    expect(run.endedAtUtc, _saved);
    expect(await deps.history.listAttemptsForRun('run-1'), hasLength(5));
    expect(await store.load(), isNull);

    await tap(tester, 'summary.done');
    expect(prompt, findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('a save that fails says so and keeps the session',
      (tester) async {
    await store.save(session());
    final deps = await launch(tester);
    await db.customStatement(
      'ALTER TABLE session_runs RENAME TO session_runs_away;',
    );
    await tap(tester, 'interrupted.finish');
    expect(
      find.text("This session couldn't be saved. It is still here."),
      findsOneWidget,
    );
    expect(await store.load(), isNotNull);

    await db.customStatement(
      'ALTER TABLE session_runs_away RENAME TO session_runs;',
    );
    await tap(tester, 'interrupted.finish');
    expect(await deps.history.listSessionRuns(), hasLength(1));
  });

  testWidgets('Discard asks once more', (tester) async {
    await store.save(session());
    final deps = await launch(tester);

    await tap(tester, 'interrupted.discard');
    expect(find.text('Discard this session?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(prompt, findsOneWidget);
    expect(await store.load(), isNotNull);

    await tap(tester, 'interrupted.discard');
    await tester.tap(find.text('Discard').last);
    await tester.pumpAndSettle();
    expect(prompt, findsNothing);
    expect(await store.load(), isNull);
    expect(await deps.history.listSessionRuns(), isEmpty);
  });

  testWidgets('a changed routine can only be finished', (tester) async {
    await store.save(session());
    await DriftContentRepository(db).softDeleteSection(sections.last.id, _saved);
    final deps = await launch(tester);

    expect(find.byKey(const Key('interrupted.continue')), findsNothing);
    await tap(tester, 'interrupted.finish');
    expect(await deps.history.listSessionRuns(), hasLength(1));
  });

  testWidgets('a session barely started is dropped without asking',
      (tester) async {
    await store.save(
      session(
        active: const Duration(seconds: 59),
        attempts: 0,
        running: false,
      ),
    );
    await launch(tester);
    expect(prompt, findsNothing);
    expect(await store.load(), isNull);
  });

  testWidgets('one that cannot be read is mentioned once', (tester) async {
    await db.into(db.activeSessions).insert(
          ActiveSessionsCompanion.insert(
            id: const Value(1),
            savedAtUtc: 0,
            formatVersion: 1,
            payload: '{"runId":',
          ),
        );
    await launch(tester);
    expect(
      find.byKey(const Key('interrupted.unreadable')),
      findsOneWidget,
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(await store.load(), isNull);

    await tester.pumpWidget(const SizedBox());
    await launch(tester);
    expect(find.byKey(const Key('interrupted.unreadable')), findsNothing);
  });

  testWidgets('a forgotten one can be cut to its plan', (tester) async {
    await store.save(session(active: const Duration(hours: 9)));
    final deps = await launch(tester);

    await tap(tester, 'interrupted.finish');
    expect(find.text('This session ran long'), findsOneWidget);
    await tap(tester, 'longRun.cancel');
    expect(prompt, findsOneWidget);
    expect(await deps.history.listSessionRuns(), isEmpty);

    await tap(tester, 'interrupted.finish');
    await tap(tester, 'longRun.planned');
    final run = (await deps.history.listSessionRuns()).single;
    expect(run.activeDuration, _minute * 20 + sections[1].plannedDuration);
  });

  test('names the day it was saved', () {
    String at(DateTime now) => formatSavedAt(session(), now);
    expect(at(_saved.add(_minute)), 'today at 19:10');
    // 00:10 in Cairo, though still the 24th in UTC.
    expect(at(_saved.add(const Duration(hours: 5))), 'yesterday at 19:10');
    expect(at(_saved.add(const Duration(days: 3))), '24 Dec 2026 at 19:10');
  });

  for (final theme in ThemeRegistry.all) {
    testWidgets('fits at the largest text in ${theme.id}', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await store.save(session(active: const Duration(hours: 9)));
      await launch(tester, theme: theme, textScale: 2);
      expect(tester.takeException(), isNull);
      await tap(tester, 'interrupted.finish');
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('longRun')), findsOneWidget);
      await tap(tester, 'longRun.cancel');
      expect(tester.takeException(), isNull);

      // On to the practice screen, whose buttons once overflowed here.
      await tap(tester, 'interrupted.continue');
      expect(find.byType(PracticeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
