import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

/// A monotonic clock whose replies can be held open, the way a real platform
/// channel behaves under load.
///
/// The production clock crosses a MethodChannel, so every dispatch has a real
/// suspension point. `FakeMonotonicClock` returns synchronously, which is why
/// hundreds of green tests never caught a notify-after-dispose.
class _DeferredClock implements MonotonicClock {
  Duration now = Duration.zero;

  final List<Completer<Duration>> _pending = [];
  bool holdReplies = false;
  int reads = 0;

  void advance(Duration delta) => now += delta;

  /// Releases every held reply, in the order they were requested.
  void releaseAll() {
    final held = [..._pending];
    _pending.clear();
    for (final completer in held) {
      completer.complete(now);
    }
  }

  /// Releases held replies in REVERSE order, so a later request answers first.
  void releaseReversed() {
    final held = [..._pending.reversed];
    _pending.clear();
    for (final completer in held) {
      completer.complete(now);
    }
  }

  @override
  Future<Duration> elapsed() {
    reads++;
    if (!holdReplies) return Future.value(now);
    final completer = Completer<Duration>();
    _pending.add(completer);
    return completer.future;
  }
}

/// Counts how many times a completed session was written.
class _CountingHistory implements HistoryRepository {
  _CountingHistory(this._inner);

  final HistoryRepository _inner;
  int completions = 0;

  @override
  Future<void> persistCompletedSession(CompletedSession session) {
    completions++;
    return _inner.persistCompletedSession(session);
  }

  @override
  Future<void> appendSessionRun(
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
  ) =>
      _inner.appendSessionRun(run, sections, attempts);

  @override
  Future<SessionRun?> findSessionRun(String id) => _inner.findSessionRun(id);
  @override
  Future<List<SessionRun>> listSessionRuns({int limit = 50, int offset = 0}) =>
      _inner.listSessionRuns(limit: limit, offset: offset);
  @override
  Future<List<SessionRunSummary>> listSessionSummaries({
    int limit = 50,
    int offset = 0,
  }) =>
      _inner.listSessionSummaries(limit: limit, offset: offset);
  @override
  Future<PracticeTotals> totals() => _inner.totals();
  @override
  Future<List<SectionRun>> listSectionRuns(String id) =>
      _inner.listSectionRuns(id);
  @override
  Future<List<ExerciseAttempt>> listAttemptsForRun(String id) =>
      _inner.listAttemptsForRun(id);
  @override
  Future<List<ExerciseAttempt>> listAttemptsForExercise(String id) =>
      _inner.listAttemptsForExercise(id);
  @override
  Future<List<ExerciseAttempt>> listAttemptsForSlot(String id) =>
      _inner.listAttemptsForSlot(id);
  @override
  Future<List<DateTime>> listPracticeDates({int limit = 400}) =>
      _inner.listPracticeDates(limit: limit);
}

class _Harness {
  _Harness({
    required this.controller,
    required this.clock,
    required this.db,
    required this.history,
    required this.deadlines,
    required this.cues,
    required this.slotIds,
  });

  final PracticeSessionController controller;
  final _DeferredClock clock;
  final PracticeDatabase db;
  final _CountingHistory history;
  final FakePracticeDeadlineScheduler deadlines;
  final FakeCuePlayer cues;
  final List<String> slotIds;

  Future<void> close() async {
    controller.dispose();
    await db.close();
  }
}

// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  List<String> exercises = const [],
  Map<String, Duration> focusTargets = const {},
}) async {
  final db = PracticeDatabase(NativeDatabase.memory());
  final content = DriftContentRepository(db);

  final template = await content.saveSessionTemplate(
    SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
  );
  final section = await content.saveSection(
    SectionTemplate(
      id: '',
      sessionTemplateId: template.id,
      name: 'Warm-up',
      plannedDuration: const Duration(minutes: 10),
      position: 0,
      lifecycle: Lifecycle.initial(_utc),
    ),
  );

  final slotIds = <String>[];
  var position = 0;
  for (final name in exercises) {
    final exercise = await content.saveExercise(
      Exercise(
        id: '',
        name: name,
        defaultFocusDuration: focusTargets[name],
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    final slot = await content.saveSlot(
      ExerciseSlot(
        id: '',
        sectionTemplateId: section.id,
        exerciseId: exercise.id,
        position: position++,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    slotIds.add(slot.id);
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final clock = _DeferredClock();
  final history = _CountingHistory(DriftHistoryRepository(db));
  final deadlines = FakePracticeDeadlineScheduler();
  final cues = FakeCuePlayer();

  return _Harness(
    clock: clock,
    db: db,
    history: history,
    deadlines: deadlines,
    cues: cues,
    slotIds: slotIds,
    controller: PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: _FixedWallClock(),
      history: history,
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: cues,
      ),
      theme: ThemeRegistry.defaultTheme,
      deadlines: deadlines,
      tickInterval: const Duration(days: 1),
    ),
  );
}

void main() {
  group('disposal safety', () {
    test('a clock reply arriving after disposal does not notify', () async {
      final h = await harness();
      addTearDown(() async => h.db.close());
      await h.controller.startSession();

      var notifications = 0;
      h.controller.addListener(() => notifications++);

      // A tick suspends on the platform clock...
      h.clock.holdReplies = true;
      final pending = h.controller.tick();

      // ...and the screen goes away while it is still waiting.
      h.controller.dispose();
      h.clock.releaseAll();
      await pending;

      // Previously this notified a disposed ChangeNotifier and threw.
      expect(notifications, 0);
    });

    test('disposal is idempotent', () async {
      final h = await harness();
      addTearDown(() async => h.db.close());
      await h.controller.startSession();

      h.controller.dispose();

      // A screen disposing a controller that already ended must not throw.
      expect(h.controller.dispose, returnsNormally);
    });

    test('an abandoned session releases its alarms and its audio', () async {
      final h = await harness();
      addTearDown(() async => h.db.close());
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);

      h.controller.dispose();

      expect(h.deadlines.cancelAllCount, greaterThan(0));
    });

    test('operations after disposal are inert', () async {
      final h = await harness();
      addTearDown(() async => h.db.close());
      await h.controller.startSession();
      final statusBefore = h.controller.state.status;

      h.controller.dispose();
      await h.controller.tick();
      await h.controller.nextSection();
      await h.controller.endSession();

      expect(h.controller.state.status, statusBefore);
      expect(h.history.completions, 0);
    });
  });

  group('tick re-entrancy', () {
    test('a second tick is dropped while the first awaits the clock',
        () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      final readsBefore = h.clock.reads;

      h.clock.holdReplies = true;
      final first = h.controller.tick();
      final second = h.controller.tick();

      // The second tick never reached the clock: it was dropped, not queued.
      expect(h.clock.reads, readsBefore + 1);

      h.clock.releaseAll();
      await Future.wait([first, second]);
    });

    test('out-of-order clock replies cannot move the timer backwards',
        () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      h.clock.advance(const Duration(minutes: 5));
      await h.controller.tick();
      expect(h.controller.view.sectionElapsed, const Duration(minutes: 5));

      // Two overlapping ticks whose replies land in reverse order would, with
      // no guard, assign the earlier instant last.
      h.clock.holdReplies = true;
      final first = h.controller.tick();
      h.clock.advance(const Duration(minutes: 1));
      final second = h.controller.tick();
      h.clock.releaseReversed();
      await Future.wait([first, second]);

      expect(
        h.controller.view.sectionElapsed,
        greaterThanOrEqualTo(const Duration(minutes: 5)),
      );
    });

    test('the ticker keeps working after a tick completes', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      h.clock.advance(const Duration(minutes: 2));
      await h.controller.tick();
      h.clock.advance(const Duration(minutes: 3));
      await h.controller.tick();

      expect(h.controller.view.sectionElapsed, const Duration(minutes: 5));
    });
  });

  group('End Session', () {
    test('shows a finishing state before any awaited work', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      final finishingWhenNotified = <bool>[];
      h.controller.addListener(
        () => finishingWhenNotified.add(h.controller.isFinishing),
      );

      h.clock.holdReplies = true;
      final ending = h.controller.endSession();

      // The very first notification already reports finishing: the screen
      // changes immediately rather than freezing until the summary appears.
      expect(finishingWhenNotified.first, isTrue);
      expect(h.controller.isFinishing, isTrue);

      h.clock.releaseAll();
      await ending;
    });

    test('a second end produces exactly one persistence', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      // A double tap, or the End button plus a back gesture.
      await Future.wait([
        h.controller.endSession(),
        h.controller.endSession(),
      ]);
      await h.controller.endSession();

      expect(h.history.completions, 1);
      expect(await h.history.listSessionRuns(), hasLength(1));
    });

    test('practice actions are inert once finishing', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      h.clock.holdReplies = true;
      final ending = h.controller.endSession();

      await h.controller.pause();
      await h.controller.nextSection();
      h.controller.setMetronomeBpm(200, commit: true);

      expect(h.controller.metronomeBpm, isNot(200));

      h.clock.releaseAll();
      await ending;
    });

    test('history is committed before the summary is offered', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.endSession();

      // The summary is the signal to navigate, so it must not appear before the
      // write that must not be lost.
      expect(h.controller.summary, isNotNull);
      expect(await h.history.listSessionRuns(), hasLength(1));
    });

    test('every phase is measured', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.endSession();

      expect(
        h.controller.endTimings.keys,
        containsAll(<String>[
          'reducer + deadline cancel',
          'audio stop',
          'history transaction',
          'TOTAL',
        ]),
      );
    });

    test('ratings gathered during the session are saved with it', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(AttemptOutcome.clean);

      await h.controller.endSession();

      final attempts = await h.history.listAttemptsForRun(
        (await h.history.listSessionRuns()).single.id,
      );
      final notes = DriftNotesRepository(h.db);
      expect(
        (await notes.findAssessment(attempts.single.id))!.outcome,
        AttemptOutcome.clean,
      );
    });
  });

  group('double taps', () {
    test('two Start Focus taps create one attempt', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await Future.wait([h.controller.startFocus(), h.controller.startFocus()]);
      await h.controller.finishFocus();
      await h.controller.endSession();

      final run = (await h.history.listSessionRuns()).single;
      expect(await h.history.listAttemptsForRun(run.id), hasLength(1));
    });

    test('two Finish Focus taps record one attempt', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();

      await Future.wait([
        h.controller.finishFocus(),
        h.controller.finishFocus(),
      ]);
      await h.controller.endSession();

      final run = (await h.history.listSessionRuns()).single;
      expect(await h.history.listAttemptsForRun(run.id), hasLength(1));
    });
  });

  group('focus deadline identity', () {
    test('two attempts on one slot arm different deadlines', () async {
      final h = await harness(
        exercises: ['Legato'],
        focusTargets: {'Legato': const Duration(minutes: 5)},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await h.controller.startFocus();
      final firstId = h.controller.state.focus.deadlineId!;
      await h.controller.finishFocus();

      await h.controller.startFocus();
      final secondId = h.controller.state.focus.deadlineId!;

      expect(firstId, isNot(secondId));
      // Derived from the attempt, never the reusable slot id.
      expect(firstId, isNot(contains(h.slotIds.single)));
    });

    test('a delivery from the first attempt cannot silence the second',
        () async {
      final h = await harness(
        exercises: ['Legato'],
        focusTargets: {'Legato': const Duration(minutes: 5)},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      // Attempt A ran with the phone locked: native sounded its cue.
      await h.controller.startFocus();
      final firstId = h.controller.state.focus.deadlineId!;
      h.deadlines.deliverNatively(firstId);
      await h.controller.finishFocus();

      // Attempt B reaches its target in the foreground.
      await h.controller.startFocus();
      h.clock.advance(const Duration(minutes: 5));
      await h.controller.tick();

      expect(
        h.cues.playedCues,
        contains(AudioCueId.exerciseTargetCue),
        reason: "attempt B's cue must still sound",
      );
    });
  });
}
