import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart';
import 'package:practice_data/practice_data.dart';

const _minute = Duration(minutes: 1);
const _second = Duration(seconds: 1);
final _utc = DateTime.utc(2026, 12, 24, 17);

/// The real store, counted, slowed down or broken on request.
class _Store implements ActiveSessionRepository {
  _Store(this._inner);

  final ActiveSessionRepository _inner;
  int saves = 0;
  int running = 0;
  int mostAtOnce = 0;
  bool broken = false;
  Completer<void>? gate;

  @override
  Future<void> save(ActiveSession session) async {
    saves++;
    running++;
    if (running > mostAtOnce) mostAtOnce = running;
    try {
      await gate?.future;
      if (broken) throw StateError('disk full');
      await _inner.save(session);
    } finally {
      running--;
    }
  }

  @override
  Future<ActiveSession?> load() => _inner.load();
  @override
  Future<void> clear() => _inner.clear();
}

void main() {
  late PracticeDatabase db;
  late DriftHistoryRepository history;
  late _Store store;
  late PracticePlan plan;
  late FakeWallClock wall;

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    history = DriftHistoryRepository(db);
    store = _Store(DriftActiveSessionRepository(db));
    wall = FakeWallClock(_utc);

    final content = DriftContentRepository(db);
    final now = Lifecycle.initial(_utc);
    final routine = await content.saveSessionTemplate(
      SessionTemplate(id: 'tpl', name: 'Normal Practice', lifecycle: now),
    );
    for (var i = 0; i < 2; i++) {
      await content.saveSection(
        SectionTemplate(
          id: 'sec-$i',
          sessionTemplateId: routine.id,
          name: 'Section $i',
          plannedDuration: _minute * 10,
          position: i,
          lifecycle: now,
        ),
      );
      await content.saveExercise(
        Exercise(id: 'ex-$i', name: 'Exercise $i', lifecycle: now),
      );
      await content.saveSlot(
        ExerciseSlot(
          id: 'slot-$i',
          sectionTemplateId: 'sec-$i',
          exerciseId: 'ex-$i',
          position: 0,
          lifecycle: now,
        ),
      );
    }
    plan = (await PracticePlan.load(content, routine.id))!;
  });
  tearDown(() => db.close());

  /// A fresh controller on a fresh clock: what a restarted phone gives us.
  (PracticeSessionController, FakeMonotonicClock) launch({
    ActiveSession? resume,
  }) {
    final clock = FakeMonotonicClock();
    final controller = PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: wall,
      history: history,
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      theme: ThemeRegistry.defaultTheme,
      activeSessions: store,
      resume: resume,
      tickInterval: const Duration(days: 1),
    );
    addTearDown(controller.dispose);
    return (controller, clock);
  }

  Future<void> settle() => pumpEventQueue();

  Future<void> practise(
    PracticeSessionController c,
    FakeMonotonicClock clock,
    Duration time,
  ) async {
    clock.advance(time);
    await c.tick();
    await settle();
  }

  Future<void> begin(PracticeSessionController c, int slot) async {
    await c.selectExercise(plan.sections[slot].exercises.single);
    await c.startFocus();
    await settle();
  }

  /// Runs [action] and says how many saves it caused.
  Future<int> savesDuring(Future<void> Function() action) async {
    await settle();
    final before = store.saves;
    await action();
    await settle();
    return store.saves - before;
  }

  group('when it saves', () {
    test('every five seconds, not every tick', () async {
      final (c, clock) = launch();
      await c.startSession();
      expect(await savesDuring(() => practise(c, clock, _second * 4)), 0);
      expect(await savesDuring(() => practise(c, clock, _second)), 1);
      expect(await savesDuring(() => practise(c, clock, _second * 4)), 0);
      expect(await savesDuring(() => practise(c, clock, _second)), 1);
      expect((await store.load())!.activeDuration, _second * 10);
    });

    test('at once when something happens', () async {
      final (c, _) = launch();
      expect(await savesDuring(c.startSession), greaterThan(0));
      await c.selectExercise(plan.sections[0].exercises.single);
      expect(await savesDuring(c.startFocus), greaterThan(0));
      expect((await store.load())!.focus, isNotNull);
      expect(await savesDuring(c.finishFocus), greaterThan(0));
      expect((await store.load())!.attempts, hasLength(1));
      expect(
        await savesDuring(() => c.rateLastAttempt(AttemptOutcome.clean)),
        greaterThan(0),
      );
      expect((await store.load())!.outcomes, hasLength(1));
      expect(await savesDuring(c.pause), greaterThan(0));
      expect(await savesDuring(c.resume), greaterThan(0));
      expect(await savesDuring(c.nextSection), greaterThan(0));
      expect((await store.load())!.currentIndex, 1);
    });

    test('not while paused, when nothing changes', () async {
      final (c, clock) = launch();
      await c.startSession();
      await c.pause();
      expect(await savesDuring(() => practise(c, clock, _minute * 5)), 0);
    });

    test('straight away when the app leaves the screen', () async {
      final (c, clock) = launch();
      await c.startSession();
      await settle();
      clock.advance(_second * 3);
      await c.saveProgress();
      expect((await store.load())!.activeDuration, _second * 3);
    });
  });

  group('a difficult disk', () {
    test('saves never overlap, and the newest state wins', () async {
      final (c, clock) = launch();
      await c.startSession();
      await settle();
      final gate = store.gate = Completer<void>();
      await practise(c, clock, _second * 5);
      await practise(c, clock, _second * 5);
      await practise(c, clock, _second * 5);
      gate.complete();
      await settle();

      expect(store.mostAtOnce, 1);
      expect((await store.load())!.activeDuration, _second * 15);
    });

    test('a save still being written cannot outlive the ending', () async {
      final (c, clock) = launch();
      await c.startSession();
      await settle();
      final gate = store.gate = Completer<void>();
      await practise(c, clock, _minute);
      final ending = c.endSession();
      await settle();
      gate.complete();
      await ending;
      await settle();

      expect(c.endPhase, EndSessionPhase.done);
      expect(await store.load(), isNull);
      expect(await history.listSessionRuns(), hasLength(1));
    });

    test('a failed save is tried again and never interrupts', () async {
      final (c, clock) = launch();
      await c.startSession();
      await settle();
      store.broken = true;
      await practise(c, clock, _second * 5);
      expect(c.state.status, SessionStatus.running);
      store.broken = false;
      await practise(c, clock, _second * 5);
      expect((await store.load())!.activeDuration, _second * 10);
    });

    test('a session that could not be recorded stays saved', () async {
      final (c, clock) = launch();
      await c.startSession();
      await practise(c, clock, _minute * 4);
      await db.customStatement(
        'ALTER TABLE session_runs RENAME TO session_runs_away;',
      );
      await c.endSession();
      expect(c.endPhase, EndSessionPhase.failed);
      expect((await store.load())!.activeDuration, _minute * 4);

      await db.customStatement(
        'ALTER TABLE session_runs_away RENAME TO session_runs;',
      );
      await c.endSession();
      expect(c.endPhase, EndSessionPhase.done);
      expect(await store.load(), isNull);
    });
  });

  test('closing the screen without ending keeps the saved session', () async {
    final (c, clock) = launch();
    await c.startSession();
    await practise(c, clock, _minute * 4);
    c.dispose();
    await settle();
    expect((await store.load())!.activeDuration, _minute * 4);
  });

  test('killed twice, it still ends as one complete session', () async {
    // Never interrupted, for comparison.
    Future<void> firstPart(
      PracticeSessionController c,
      FakeMonotonicClock clock,
    ) async {
      await c.startSession();
      await begin(c, 0);
      await practise(c, clock, _minute * 6);
      await c.finishFocus();
      await c.rateLastAttempt(AttemptOutcome.clean, fatigueRating: 2);
      await practise(c, clock, _minute * 5);
    }

    Future<void> secondPart(
      PracticeSessionController c,
      FakeMonotonicClock clock,
    ) async {
      await c.nextSection();
      await begin(c, 1);
      await practise(c, clock, _minute * 3);
    }

    Future<void> lastPart(
      PracticeSessionController c,
      FakeMonotonicClock clock,
    ) async {
      await practise(c, clock, _minute * 4);
      await c.finishFocus();
      await c.endSession();
    }

    final (whole, wholeClock) = launch();
    await firstPart(whole, wholeClock);
    await secondPart(whole, wholeClock);
    await lastPart(whole, wholeClock);

    final (one, oneClock) = launch();
    await firstPart(one, oneClock);
    one.dispose();

    final (two, twoClock) = launch(resume: await store.load());
    await two.startSession();
    expect(two.state.status, SessionStatus.paused);
    expect(two.view.sessionElapsed, _minute * 11);
    await two.resume();
    await secondPart(two, twoClock);
    two.dispose();

    final saved = await store.load();
    expect(saved!.exerciseCount, 2);
    final (three, threeClock) = launch(resume: saved);
    await three.startSession();
    expect(three.view.focusElapsed, _minute * 3);
    await three.resume();
    await lastPart(three, threeClock);

    final runs = await history.listSessionRuns();
    expect(runs, hasLength(2));
    expect(runs.map((run) => run.activeDuration).toSet(), {_minute * 18});
    expect(runs.map((run) => run.completionStatus).toSet(),
        {SessionCompletionStatus.completed});

    final recorded = [
      for (final run in runs)
        [
          for (final a in await history.listAttemptsForRun(run.id))
            (a.exerciseNameSnapshot, a.activeDuration, a.bpmUsed),
        ],
    ];
    expect(recorded.first, recorded.last);
    expect(recorded.first, hasLength(2));
    expect(await db.select(db.attemptAssessments).get(), hasLength(2));
    expect(await store.load(), isNull);
  });

  test('a session that ran long can be cut to its plan', () async {
    final (c, clock) = launch();
    await c.startSession();
    await practise(c, clock, _minute * 12);
    expect(await c.longSections(), isEmpty);
    clock.advance(const Duration(hours: 9));
    expect((await c.longSections()).single.sectionNameSnapshot, 'Section 0');

    await c.endSession(trimToPlan: true);
    final run = (await history.listSessionRuns()).single;
    expect(run.activeDuration, _minute * 10);
    expect(c.summary!.activeDuration, _minute * 10);
  });
}
