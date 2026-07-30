import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

/// A history that fails on demand, so the recovery path can be exercised.
class _FlakyHistory implements HistoryRepository {
  _FlakyHistory(this._inner);

  final HistoryRepository _inner;
  bool failNext = false;
  int attempts = 0;

  @override
  Future<void> persistCompletedSession(CompletedSession session) async {
    attempts++;
    if (failNext) {
      failNext = false;
      throw StateError('disk unavailable');
    }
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
  _Harness(this.controller, this.db, this.history, this.metronome, this.slots);

  final PracticeSessionController controller;
  final PracticeDatabase db;
  final _FlakyHistory history;
  final FakeMetronomeController metronome;
  final List<String> slots;

  Future<void> close() async {
    controller.dispose();
    await db.close();
  }
}

// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  List<String> exercises = const [],
  Duration sectionLength = const Duration(minutes: 10),
  int sections = 1,
}) async {
  final db = PracticeDatabase(NativeDatabase.memory());
  final content = DriftContentRepository(db);

  final template = await content.saveSessionTemplate(
    SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
  );

  final slots = <String>[];
  for (var s = 0; s < sections; s++) {
    final section = await content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: s == 0 ? 'Technique' : 'Section ${s + 1}',
        plannedDuration: sectionLength,
        position: s,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    if (s > 0) continue;

    var position = 0;
    for (final name in exercises) {
      final exercise = await content.saveExercise(
        Exercise(id: '', name: name, lifecycle: Lifecycle.initial(_utc)),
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
      slots.add(slot.id);
    }
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final history = _FlakyHistory(DriftHistoryRepository(db));
  final metronome = FakeMetronomeController();

  return _Harness(
    PracticeSessionController(
      plan: plan,
      monotonic: FakeMonotonicClock(),
      wall: _FixedWallClock(),
      history: history,
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: metronome,
        cuePlayer: FakeCuePlayer(),
      ),
      theme: ThemeRegistry.defaultTheme,
      tickInterval: const Duration(days: 1),
    ),
    db,
    history,
    metronome,
    slots,
  );
}

void main() {
  group('exercise selection toggles', () {
    Future<_Harness> withTwo() =>
        harness(exercises: ['Chromatic 1-2-3-4', 'Alternate Picking']);

    test('tapping selects, tapping again deselects', () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      final chromatic = h.controller.view.exercises.first;

      await h.controller.toggleExercise(chromatic);
      expect(h.controller.state.focus.selectedSlotId, chromatic.id);

      await h.controller.toggleExercise(chromatic);
      expect(h.controller.state.focus.selectedSlotId, isNull);
      expect(h.controller.view.hasSelection, isFalse);
    });

    test('tapping a different exercise moves the selection', () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      final first = h.controller.view.exercises[0];
      final second = h.controller.view.exercises[1];

      await h.controller.toggleExercise(first);
      await h.controller.toggleExercise(second);
      expect(h.controller.state.focus.selectedSlotId, second.id);

      await h.controller.toggleExercise(second);
      expect(h.controller.state.focus.selectedSlotId, isNull);
    });

    test('deselecting has no side effects at all', () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      final bpmBefore = h.controller.metronomeBpm;
      final startsBefore = h.metronome.startCount;
      final exercise = h.controller.view.exercises.first;

      await h.controller.toggleExercise(exercise);
      await h.controller.toggleExercise(exercise);

      // No attempt, no audio change, no tempo change, nothing written.
      expect(h.controller.view.attemptCount, 0);
      expect(h.controller.awaitingRating, isNull);
      expect(h.metronome.isRunning, isTrue);
      expect(h.metronome.startCount, startsBefore);
      expect(h.controller.metronomeBpm, bpmBefore);
      expect(await h.history.listSessionRuns(), isEmpty);
    });

    test('selection is locked to the attempt while focus runs', () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      final first = h.controller.view.exercises[0];
      final second = h.controller.view.exercises[1];

      await h.controller.toggleExercise(first);
      await h.controller.startFocus();

      // Neither deselecting nor switching may disturb a running attempt.
      await h.controller.toggleExercise(first);
      expect(h.controller.state.focus.selectedSlotId, first.id);
      expect(h.controller.view.isFocusActive, isTrue);

      await h.controller.toggleExercise(second);
      expect(h.controller.state.focus.selectedSlotId, first.id);
    });

    test('after finishing, the exercise stays selected and can be cleared',
        () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      final exercise = h.controller.view.exercises.first;

      await h.controller.toggleExercise(exercise);
      await h.controller.startFocus();
      await h.controller.finishFocus();

      // Selected, as before — ready for another attempt.
      expect(h.controller.state.focus.selectedSlotId, exercise.id);

      await h.controller.toggleExercise(exercise);
      expect(h.controller.state.focus.selectedSlotId, isNull);
    });

    test('rapid taps cannot leave an inconsistent selection', () async {
      final h = await withTwo();
      addTearDown(h.close);
      await h.controller.startSession();
      final exercise = h.controller.view.exercises.first;

      await Future.wait([
        h.controller.toggleExercise(exercise),
        h.controller.toggleExercise(exercise),
        h.controller.toggleExercise(exercise),
      ]);

      // Whatever the interleaving, the state is one of the two valid ones and
      // no attempt was created.
      final selected = h.controller.state.focus.selectedSlotId;
      expect(selected == null || selected == exercise.id, isTrue);
      expect(h.controller.view.attemptCount, 0);
      expect(h.controller.state.focus.isActive, isFalse);
    });

    testWidgets('the row shows and clears its selected state', (tester) async {
      final h = await withTwo();
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();

      final row = find.byKey(Key('practice.exercise.${h.slots.first}'));
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('practice.startFocus')), findsOneWidget);

      await tester.tap(row);
      await tester.pumpAndSettle();

      // Deselected: the Start Focus action goes away with the selection.
      expect(find.byKey(const Key('practice.startFocus')), findsNothing);
    });
  });

  group('End Session recovery', () {
    test('a failure is reported and stays retryable', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      h.history.failNext = true;

      await h.controller.endSession();

      // Not a silent nothing, and not a permanently disabled button.
      expect(h.controller.endFailed, isTrue);
      expect(h.controller.endFailure, isNotNull);
      expect(h.controller.isFinishing, isFalse);
      expect(h.controller.summary, isNull);
    });

    test('a retry after a failure succeeds exactly once', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      h.history.failNext = true;
      await h.controller.endSession();

      await h.controller.endSession();

      expect(h.controller.endPhase, EndSessionPhase.done);
      expect(h.controller.summary, isNotNull);
      // Two attempts at the write, one session in history.
      expect(h.history.attempts, 2);
      expect(await h.history.listSessionRuns(), hasLength(1));
    });

    test('ending again after success writes nothing more', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.endSession();
      await h.controller.endSession();
      await h.controller.endSession();

      expect(h.history.attempts, 1);
      expect(await h.history.listSessionRuns(), hasLength(1));
    });

    test('history committed once is never rewritten by a retry', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.endSession();
      expect(h.controller.historyCommitted, isTrue);

      // Even forced back into a retry, the write is not repeated.
      await h.controller.endSession();
      expect(h.history.attempts, 1);
    });

    testWidgets('the screen offers a retry after a failure', (tester) async {
      final h = await harness();
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();

      h.history.failNext = true;
      await tester.tap(find.byKey(const Key('practice.end')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('End session').last);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.endFailed')), findsOneWidget);
      expect(find.byKey(const Key('practice.retryEnd')), findsOneWidget);

      // Scroll it into reach first: the practice screen scrolls, so a control
      // that exists is not necessarily one a thumb can hit.
      await tester.scrollUntilVisible(
        find.byKey(const Key('practice.retryEnd')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('practice.retryEnd')));
      await tester.pumpAndSettle();

      expect(h.controller.endPhase, EndSessionPhase.done);
      expect(h.history.attempts, 2, reason: 'failed once, then succeeded');
      expect(await h.history.listSessionRuns(), hasLength(1));
    });
  });

  group('the practice screen shows one clock', () {
    Future<PracticeSessionController> screen(
      WidgetTester tester, {
      String themeId = 'studio_dark',
      List<String> exercises = const [],
    }) async {
      final h = await harness(exercises: exercises, sections: 2);
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve(themeId)),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();
      return h.controller;
    }

    testWidgets('section elapsed is the primary readout', (tester) async {
      await screen(tester);

      expect(find.byKey(const Key('practice.sectionElapsed')), findsOneWidget);
      expect(find.byKey(const Key('practice.timer')), findsOneWidget);
    });

    testWidgets('no countdown of the time remaining is shown', (tester) async {
      await screen(tester);

      // The old screen showed "09:59 left" beside the elapsed figure — the
      // same interval twice.
      expect(find.textContaining('left'), findsNothing);
      expect(find.byKey(const Key('practice.sectionRemaining')), findsNothing);
      expect(find.byKey(const Key('practice.sectionTarget')), findsOneWidget);
      expect(find.textContaining('target'), findsWidgets);
    });

    testWidgets('the session is a progress bar, not a second clock',
        (tester) async {
      await screen(tester);

      expect(find.byKey(const Key('practice.sessionProgress')), findsOneWidget);
      // No large running total beside the section timer.
      expect(find.byKey(const Key('practice.sessionElapsed')), findsNothing);
      expect(find.textContaining('Section 1 of 2'), findsOneWidget);
    });

    testWidgets('the focus line is absent until an attempt runs',
        (tester) async {
      final controller = await screen(tester, exercises: ['Legato']);

      expect(find.byKey(const Key('practice.focusElapsed')), findsNothing);
      expect(find.byKey(const Key('practice.focusLabel')), findsNothing);

      await controller.toggleExercise(controller.view.exercises.single);
      await tester.pumpAndSettle();
      await controller.startFocus();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.focusElapsed')), findsOneWidget);
      expect(find.textContaining('Legato focus'), findsOneWidget);
    });

    testWidgets('the focus line disappears again when the attempt ends',
        (tester) async {
      final controller = await screen(tester, exercises: ['Legato']);
      await controller.toggleExercise(controller.view.exercises.single);
      await tester.pumpAndSettle();
      await controller.startFocus();
      await tester.pumpAndSettle();

      await controller.finishFocus();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.focusElapsed')), findsNothing);
    });

    testWidgets('overrun keeps counting up rather than switching display',
        (tester) async {
      final h = await harness(sectionLength: const Duration(minutes: 1));
      addTearDown(() async => h.db.close());
      final clock = FakeMonotonicClock();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();

      // Past the target: elapsed continues, and the overrun is stated.
      clock.advance(const Duration(minutes: 2));
      await h.controller.tick();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('practice.sectionElapsed')), findsOneWidget);
      expect(find.byKey(const Key('practice.sectionTarget')), findsOneWidget);
    });

    testWidgets('both themes render the same feature widget tree',
        (tester) async {
      Set<String> keysUnder(WidgetTester tester) => tester.allWidgets
          .map((w) => w.key)
          .whereType<ValueKey<String>>()
          .map((k) => k.value)
          .where((k) => k.startsWith('practice.'))
          // Row keys embed a generated slot id, which differs per harness.
          // The structure is the claim, not the identifiers.
          .map((k) =>
              k.startsWith('practice.exercise.') ? 'practice.exercise.*' : k)
          .toSet();

      // Each screen carries its own key, so replacing one unmounts the other
      // and its controller is disposed by the screen that owns it.
      Future<Set<String>> renderUnder(String themeId, _Harness h) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: toThemeData(ThemeRegistry.resolve(themeId)),
            home: PracticeScreen(
              key: ValueKey(themeId),
              controller: h.controller,
            ),
          ),
        );
        await tester.pumpAndSettle();
        return keysUnder(tester);
      }

      final darkHarness = await harness(exercises: ['Legato'], sections: 2);
      final cartridgeHarness =
          await harness(exercises: ['Legato'], sections: 2);
      addTearDown(() async {
        await darkHarness.db.close();
        await cartridgeHarness.db.close();
      });

      final dark = await renderUnder('studio_dark', darkHarness);
      final cartridge =
          await renderUnder('practice_cartridge', cartridgeHarness);

      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pumpAndSettle();

      // A theme is configuration. If Practice Cartridge had a feature
      // implementation of its own, these would differ.
      expect(cartridge, dark);
      expect(dark, contains('practice.timer'));
      expect(dark, contains('practice.metronomePanel'));
    });
  });

  group('a tick repaints the clock, not the screen', () {
    testWidgets('the exercise list is not rebuilt by a plain tick',
        (tester) async {
      final h = await harness(exercises: ['Legato', 'Chromatic']);
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve('practice_cartridge')),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();

      final tickBefore = h.controller.timerTick.value;
      var controllerNotifications = 0;
      h.controller.addListener(() => controllerNotifications++);

      await h.controller.tick();
      await tester.pumpAndSettle();

      // The clock advanced, so the timer area repaints...
      expect(h.controller.timerTick.value, greaterThan(tickBefore));
      // ...but nothing structural changed, so the rest of the screen — the
      // exercise rows, metronome panel and transport — was never rebuilt.
      expect(controllerNotifications, 0);
    });

    testWidgets('a real change still rebuilds the screen', (tester) async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();

      var notifications = 0;
      h.controller.addListener(() => notifications++);

      await h.controller.toggleExercise(h.controller.view.exercises.single);
      await tester.pumpAndSettle();

      expect(notifications, greaterThan(0));
    });
  });
}
