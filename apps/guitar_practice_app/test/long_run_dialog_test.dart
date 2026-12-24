import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/features/practice/session_summary_screen.dart';
import 'package:guitar_practice_app/runtime/screen_wake.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart';
import 'package:practice_data/practice_data.dart';

const _minute = Duration(minutes: 1);
final _start = DateTime.utc(2026, 12, 24, 19);

void main() {
  late PracticeDatabase db;
  late DriftHistoryRepository history;
  late FakeMonotonicClock clock;
  late FakeWallClock wall;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    history = DriftHistoryRepository(db);
    clock = FakeMonotonicClock();
    wall = FakeWallClock(_start);
  });
  tearDown(() => db.close());

  /// Opens practice on a ten-minute section and leaves it for [time].
  Future<PracticeSessionController> practise(
    WidgetTester tester,
    Duration time,
  ) async {
    final content = DriftContentRepository(db);
    final now = Lifecycle.initial(_start);
    await content.saveSessionTemplate(
      SessionTemplate(id: 'tpl', name: 'Normal Practice', lifecycle: now),
    );
    await content.saveSection(
      SectionTemplate(
        id: 'sec',
        sessionTemplateId: 'tpl',
        name: 'Warm-up',
        plannedDuration: _minute * 10,
        position: 0,
        lifecycle: now,
      ),
    );
    final controller = PracticeSessionController(
      plan: (await PracticePlan.load(content, 'tpl'))!,
      monotonic: clock,
      wall: wall,
      history: history,
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      theme: ThemeRegistry.defaultTheme,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: PracticeScreen(
          controller: controller,
          screenWake: PlatformScreenWake(),
          keepScreenAwake: false,
        ),
      ),
    );
    await tester.pump();
    clock.advance(time);
    wall.now = _start.add(time);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    return controller;
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.pump();
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  const overnight = Duration(hours: 9, minutes: 12);

  testWidgets('an ordinary session is asked the ordinary question',
      (tester) async {
    await practise(tester, _minute * 25);
    await tap(tester, 'practice.end');
    expect(find.text('End this session?'), findsOneWidget);
  });

  testWidgets('says what was planned and what ran', (tester) async {
    await practise(tester, overnight);
    await tap(tester, 'practice.end');
    expect(find.text('This session ran long'), findsOneWidget);
    expect(
      find.text('Warm-up was planned for 10 min and ran for 9h 12m.'),
      findsOneWidget,
    );
    expect(find.text('End this session?'), findsNothing);
  });

  testWidgets('Use planned time keeps the plan', (tester) async {
    await practise(tester, overnight);
    await tap(tester, 'practice.end');
    await tap(tester, 'longRun.planned');

    expect(find.byType(SessionSummaryScreen), findsOneWidget);
    final run = (await history.listSessionRuns()).single;
    expect(run.activeDuration, _minute * 10);
    expect(run.practiceLocalDate, DateTime.utc(2026, 12, 24));
  });

  testWidgets('Keep full time keeps it all', (tester) async {
    await practise(tester, overnight);
    await tap(tester, 'practice.end');
    await tap(tester, 'longRun.full');
    final run = (await history.listSessionRuns()).single;
    expect(run.activeDuration, overnight);
  });

  testWidgets('Cancel goes back to practice', (tester) async {
    final controller = await practise(tester, overnight);
    await tap(tester, 'practice.end');
    await tap(tester, 'longRun.cancel');
    expect(find.byType(PracticeScreen), findsOneWidget);
    expect(controller.state.isNavigable, isTrue);
    expect(await history.listSessionRuns(), isEmpty);
  });

  testWidgets('the answer survives a failed save', (tester) async {
    await practise(tester, overnight);
    await db.customStatement(
      'ALTER TABLE session_runs RENAME TO session_runs_away;',
    );
    await tap(tester, 'practice.end');
    await tap(tester, 'longRun.planned');
    expect(find.byKey(const Key('practice.endFailed')), findsOneWidget);

    await db.customStatement(
      'ALTER TABLE session_runs_away RENAME TO session_runs;',
    );
    await tap(tester, 'practice.retryEnd');
    final run = (await history.listSessionRuns()).single;
    expect(run.activeDuration, _minute * 10);
  });
}
