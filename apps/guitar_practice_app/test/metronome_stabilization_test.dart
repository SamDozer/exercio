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

/// A metronome that refuses to start, the way a device without audio would.
class _RefusingMetronome implements MetronomeController {
  int startAttempts = 0;

  @override
  Future<void> start(MetronomeSpec spec) async {
    startAttempts++;
    throw const AudioException(
      AudioFailure.engineUnavailable,
      'AudioTrack could not be created',
    );
  }

  @override
  Future<void> stop() async {}
  @override
  Future<void> setBpm(int bpm) async {}
  @override
  Future<void> setAccentPattern(AccentPattern pattern) async {}
  @override
  Future<MetronomeStatus> status() async => const MetronomeStatus(
        isRunning: false,
        bpm: 0,
        beatCount: 0,
        sampleRate: 0,
        bufferFrames: 0,
        underrunCount: 0,
      );
}

class _Harness {
  _Harness(this.controller, this.metronome, this.db, this.persistedBpm);

  final PracticeSessionController controller;
  final MetronomeController metronome;
  final PracticeDatabase db;
  final List<int> persistedBpm;

  FakeMetronomeController get fake => metronome as FakeMetronomeController;

  Future<void> close() async {
    controller.dispose();
    await db.close();
  }
}

/// Builds a session. [exercises] empty means a section-only routine — the case
/// that used to make the metronome permanently silent.
// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  List<String> exercises = const [],
  Map<String, int> exerciseBpm = const {},
  int metronomeBpm = MetronomeBpm.defaultBpm,
  MetronomeController? metronome,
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

  var position = 0;
  for (final name in exercises) {
    final exercise = await content.saveExercise(
      Exercise(
        id: '',
        name: name,
        defaultBpm: exerciseBpm[name],
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    await content.saveSlot(
      ExerciseSlot(
        id: '',
        sectionTemplateId: section.id,
        exerciseId: exercise.id,
        position: position++,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final engine = metronome ?? FakeMetronomeController();
  final persisted = <int>[];

  return _Harness(
    PracticeSessionController(
      plan: plan,
      monotonic: FakeMonotonicClock(),
      wall: _FixedWallClock(),
      history: DriftHistoryRepository(db),
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: engine,
        cuePlayer: FakeCuePlayer(),
      ),
      theme: ThemeRegistry.defaultTheme,
      metronomeBpm: metronomeBpm,
      onMetronomeBpmChanged: persisted.add,
      tickInterval: const Duration(days: 1),
    ),
    engine,
    db,
    persisted,
  );
}

void main() {
  test('Stop on the notification turns the switch off here too', () async {
    final h = await harness();
    addTearDown(h.close);
    await h.controller.startSession();
    await h.controller.setMetronomeEnabled(true);
    expect(h.controller.metronomeEnabled, isTrue);

    // The engine stops without the app asking, as the notification does it.
    await h.fake.stop();
    await h.controller.tick();

    expect(h.controller.metronomeState, MetronomeState.off);
  });

  group('the metronome owns its tempo', () {
    test('a section with no exercises can still start it', () async {
      // The reported P0: nothing selected, nothing selectable, and the
      // metronome silently never started.
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.setMetronomeEnabled(true);

      expect(h.fake.isRunning, isTrue);
      expect(h.fake.spec!.bpm, 120);
      expect(h.controller.metronomeEnabled, isTrue);
    });

    test('an exercise with no BPM does not prevent it starting', () async {
      // The seeded routine's exercises carry no defaultBpm, which is what made
      // a fresh install silent.
      final h = await harness(exercises: ['Chromatic 1-2-3-4']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await h.controller.setMetronomeEnabled(true);

      expect(h.fake.isRunning, isTrue);
      expect(h.fake.spec!.bpm, 120);
    });

    test('a fresh session starts at the default tempo', () async {
      final h = await harness();
      addTearDown(h.close);

      expect(h.controller.metronomeBpm, 120);
      expect(MetronomeBpm.defaultBpm, 120);
    });

    test('a remembered tempo is used instead of the default', () async {
      final h = await harness(metronomeBpm: 96);
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.setMetronomeEnabled(true);

      expect(h.controller.metronomeBpm, 96);
      expect(h.fake.spec!.bpm, 96);
    });

    test('an out-of-range remembered tempo is clamped, never rejected',
        () async {
      final low = await harness(metronomeBpm: 1);
      addTearDown(low.close);
      expect(low.controller.metronomeBpm, MetronomeBpm.min);

      final high = await harness(metronomeBpm: 99999);
      addTearDown(high.close);
      expect(high.controller.metronomeBpm, MetronomeBpm.max);
    });
  });

  group('exercise BPM is a recommendation', () {
    Future<_Harness> withLegato() =>
        harness(exercises: ['Legato'], exerciseBpm: {'Legato': 135});

    test('selecting an exercise never changes the metronome', () async {
      final h = await withLegato();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      expect(h.fake.spec!.bpm, 120);

      await h.controller.selectExercise(h.controller.view.exercises.single);

      // A guitarist must not get a different tempo just for tapping a name.
      expect(h.controller.metronomeBpm, 120);
      expect(h.fake.bpm, 120);
    });

    test('the recommendation is offered when it differs', () async {
      final h = await withLegato();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      expect(h.controller.suggestedBpm, 135);
    });

    test('using it copies the recommendation across explicitly', () async {
      final h = await withLegato();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      await h.controller.selectExercise(h.controller.view.exercises.single);

      h.controller.useSuggestedBpm();
      await Future<void>.delayed(Duration.zero);

      expect(h.controller.metronomeBpm, 135);
      expect(h.fake.bpm, 135, reason: 'applied to the running engine');
      expect(h.fake.startCount, 1, reason: 'never restarted');
      // Nothing left to offer once it has been taken.
      expect(h.controller.suggestedBpm, isNull);
    });

    test('no recommendation is offered when the tempos already agree',
        () async {
      final h = await harness(
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      expect(h.controller.suggestedBpm, isNull);
    });
  });

  group('start failure is never reported as success', () {
    test('a refused start leaves the metronome off with an error', () async {
      final refusing = _RefusingMetronome();
      final h = await harness(metronome: refusing);
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.setMetronomeEnabled(true);

      // Previously the flag was set before the attempt, so a refusal showed
      // the switch ON with nothing playing.
      expect(refusing.startAttempts, 1);
      expect(h.controller.metronomeState, MetronomeState.failed);
      expect(h.controller.metronomeEnabled, isFalse);
      expect(h.controller.metronomeError, isNotNull);
    });

    test('a successful start reports running', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.setMetronomeEnabled(true);

      expect(h.controller.metronomeState, MetronomeState.running);
      expect(h.controller.metronomeError, isNull);
    });

    test('turning it off reports off immediately', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);

      await h.controller.setMetronomeEnabled(false);

      expect(h.controller.metronomeState, MetronomeState.off);
      expect(h.fake.isRunning, isFalse);
    });
  });

  group('tempo changes', () {
    test('a step of one moves the tempo and persists it', () async {
      final h = await harness();
      addTearDown(h.close);

      h.controller.setMetronomeBpm(121, commit: true);
      expect(h.controller.metronomeBpm, 121);

      h.controller.setMetronomeBpm(120, commit: true);
      expect(h.controller.metronomeBpm, 120);

      expect(h.persistedBpm, [121, 120]);
    });

    test('the tempo is clamped at both ends', () async {
      final h = await harness();
      addTearDown(h.close);

      h.controller.setMetronomeBpm(MetronomeBpm.min - 50, commit: true);
      expect(h.controller.metronomeBpm, MetronomeBpm.min);

      h.controller.setMetronomeBpm(MetronomeBpm.max + 50, commit: true);
      expect(h.controller.metronomeBpm, MetronomeBpm.max);
    });

    test('a running engine is updated without being restarted', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      expect(h.fake.startCount, 1);

      h.controller.setMetronomeBpm(150, commit: true);
      await Future<void>.delayed(Duration.zero);

      // Beat continuity matters: setBpm on the live stream, never stop/start.
      expect(h.fake.bpm, 150);
      expect(h.fake.startCount, 1);
    });

    test('a drag is coalesced into one native update', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      final callsBefore = h.fake.setBpmCount;

      // Forty slider frames, as a real drag produces.
      for (var bpm = 120; bpm <= 160; bpm++) {
        h.controller.setMetronomeBpm(bpm);
      }

      // The UI is already showing the latest value...
      expect(h.controller.metronomeBpm, 160);
      // ...but the channel has not been flooded.
      expect(h.fake.setBpmCount, callsBefore);

      // The drag ends: the final value definitely reaches native.
      h.controller.setMetronomeBpm(160, commit: true);
      await Future<void>.delayed(Duration.zero);
      expect(h.fake.bpm, 160);
      expect(h.fake.setBpmCount, callsBefore + 1);
    });

    test('a drag persists once, at the end', () async {
      final h = await harness();
      addTearDown(h.close);

      for (var bpm = 120; bpm <= 140; bpm++) {
        h.controller.setMetronomeBpm(bpm);
      }
      expect(h.persistedBpm, isEmpty, reason: 'no write per slider frame');

      h.controller.setMetronomeBpm(140, commit: true);
      expect(h.persistedBpm, [140]);
    });

    test('the engine is not told a tempo it already has', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      final before = h.fake.setBpmCount;

      h.controller.setMetronomeBpm(120, commit: true);
      await Future<void>.delayed(Duration.zero);

      expect(h.fake.setBpmCount, before);
    });
  });

  group('tempo is locked during an attempt', () {
    Future<_Harness> inFocus() async {
      final h = await harness(exercises: ['Legato'], exerciseBpm: {'Legato': 90});
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      return h;
    }

    test('changes are refused while an attempt runs', () async {
      final h = await inFocus();
      addTearDown(h.close);
      expect(h.controller.isBpmLocked, isTrue);

      h.controller.setMetronomeBpm(200, commit: true);

      // The meaning of bpmUsed depends on the tempo not moving mid-attempt.
      expect(h.controller.metronomeBpm, 120);
      expect(h.persistedBpm, isEmpty);
    });

    test('the recommendation cannot be applied mid-attempt either', () async {
      final h = await inFocus();
      addTearDown(h.close);

      h.controller.useSuggestedBpm();

      expect(h.controller.metronomeBpm, 120);
    });

    test('finishing the attempt unlocks it', () async {
      final h = await inFocus();
      addTearDown(h.close);

      await h.controller.finishFocus();

      expect(h.controller.isBpmLocked, isFalse);
      h.controller.setMetronomeBpm(130, commit: true);
      expect(h.controller.metronomeBpm, 130);
    });
  });

  group('the attempt records the tempo actually used', () {
    test('the metronome tempo when the metronome is driving', () async {
      final h = await harness(
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 135},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      h.controller.setMetronomeBpm(104, commit: true);
      await h.controller.setMetronomeEnabled(true);
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await h.controller.startFocus();
      await h.controller.finishFocus();

      // Not 135: the user practised at what they could hear.
      expect(h.controller.awaitingRating!.bpmUsed, 104);
    });

    test('the exercise staging when the metronome is silent', () async {
      final h = await harness(
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 135},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await h.controller.startFocus();
      await h.controller.finishFocus();

      expect(h.controller.awaitingRating!.bpmUsed, 135);
    });

    test('null when there is neither', () async {
      final h = await harness(exercises: ['Free playing']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);

      await h.controller.startFocus();
      await h.controller.finishFocus();

      expect(h.controller.awaitingRating!.bpmUsed, isNull);
    });
  });

  group('the BPM control', () {
    Future<void> showPanel(WidgetTester tester) async {
      await tester.scrollUntilVisible(
        find.byKey(const Key('practice.metronomePanel')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
    }

    Future<PracticeSessionController> screenController(
      WidgetTester tester, {
      List<String> exercises = const [],
      Map<String, int> exerciseBpm = const {},
    }) async {
      final h = await harness(exercises: exercises, exerciseBpm: exerciseBpm);
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();
      // The panel is the last item in a lazily built ListView, so on a short
      // test viewport it does not exist until scrolled to — exactly what a real
      // thumb has to do.
      await showPanel(tester);
      return h.controller;
    }

    testWidgets('is present with no exercises at all', (tester) async {
      await screenController(tester);

      expect(find.byKey(const Key('practice.metronomePanel')), findsOneWidget);
      expect(find.byKey(const Key('practice.metronome.slider')), findsOneWidget);
      expect(find.byKey(const Key('practice.metronome.up')), findsOneWidget);
      expect(find.byKey(const Key('practice.metronome.down')), findsOneWidget);
      expect(find.text('120 BPM'), findsOneWidget);
    });

    testWidgets('every control clears 48 logical pixels', (tester) async {
      await screenController(tester);

      for (final key in [
        'practice.metronome.up',
        'practice.metronome.down',
        'practice.metronome.slider',
      ]) {
        final size = tester.getSize(find.byKey(Key(key)));
        expect(size.height, greaterThanOrEqualTo(48), reason: key);
      }
    });

    testWidgets('the slider moves the tempo and shows it immediately',
        (tester) async {
      final controller = await screenController(tester);

      await tester.drag(
        find.byKey(const Key('practice.metronome.slider')),
        const Offset(60, 0),
      );
      await tester.pumpAndSettle();

      expect(controller.metronomeBpm, greaterThan(120));
      expect(find.text('${controller.metronomeBpm} BPM'), findsOneWidget);
    });

    testWidgets('a tap on plus adds one and minus subtracts one',
        (tester) async {
      final controller = await screenController(tester);

      await tester.tap(find.byKey(const Key('practice.metronome.up')));
      await tester.pumpAndSettle();
      expect(controller.metronomeBpm, 121);

      await tester.tap(find.byKey(const Key('practice.metronome.down')));
      await tester.pumpAndSettle();
      expect(controller.metronomeBpm, 120);
    });

    testWidgets('holding plus repeats, and releasing stops it', (tester) async {
      final controller = await screenController(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('practice.metronome.up'))),
      );
      // The gesture arena has to resolve before onTapDown runs.
      await tester.pump();
      // The first change is immediate; repeating begins after the hold delay.
      expect(controller.metronomeBpm, 121);

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 350));
      final whileHeld = controller.metronomeBpm;
      expect(whileHeld, greaterThan(121), reason: 'repeating while held');

      await gesture.up();
      await tester.pumpAndSettle();

      final afterRelease = controller.metronomeBpm;
      await tester.pump(const Duration(milliseconds: 500));
      expect(controller.metronomeBpm, afterRelease,
          reason: 'repeating stops the moment the finger lifts');
    });

    testWidgets('holding minus repeats downwards', (tester) async {
      final controller = await screenController(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('practice.metronome.down'))),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 350));

      expect(controller.metronomeBpm, lessThan(119));
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('disposing the control cannot leave a repeat timer running',
        (tester) async {
      await screenController(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('practice.metronome.up'))),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // The screen goes away mid-hold. A surviving Timer.periodic would fail
      // the framework's pending-timer check.
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pumpAndSettle();
      await gesture.up();

      expect(tester.takeException(), isNull);
    });

    testWidgets('an active attempt visibly disables every control',
        (tester) async {
      final controller = await screenController(
        tester,
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 90},
      );
      await controller.selectExercise(controller.view.exercises.single);
      await tester.pumpAndSettle();
      await controller.startFocus();
      await tester.pumpAndSettle();
      await showPanel(tester);

      expect(find.byKey(const Key('practice.metronome.locked')), findsOneWidget);

      // Disabled, not merely rejected afterwards.
      final slider = tester.widget<Slider>(
        find.byKey(const Key('practice.metronome.slider')),
      );
      expect(slider.onChanged, isNull);

      // And a hold cannot start either.
      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('practice.metronome.up'))),
      );
      await tester.pump(const Duration(milliseconds: 800));
      expect(controller.metronomeBpm, 120);
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('finishing the attempt re-enables them', (tester) async {
      final controller = await screenController(
        tester,
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 90},
      );
      await controller.selectExercise(controller.view.exercises.single);
      await tester.pumpAndSettle();
      await controller.startFocus();
      await tester.pumpAndSettle();
      await controller.finishFocus();
      await tester.pumpAndSettle();
      await showPanel(tester);

      final slider = tester.widget<Slider>(
        find.byKey(const Key('practice.metronome.slider')),
      );
      expect(slider.onChanged, isNotNull);
      expect(find.byKey(const Key('practice.metronome.locked')), findsNothing);
    });

    testWidgets('the controls carry accessibility labels', (tester) async {
      final handle = tester.ensureSemantics();
      await screenController(tester);

      expect(
        find.bySemanticsLabel('Increase metronome tempo'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('Decrease metronome tempo'),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel(RegExp('Metronome tempo')), findsWidgets);
      handle.dispose();
    });

    testWidgets('offers the recommendation as an explicit action',
        (tester) async {
      final controller = await screenController(
        tester,
        exercises: ['Legato'],
        exerciseBpm: {'Legato': 135},
      );
      await controller.selectExercise(controller.view.exercises.single);
      await tester.pumpAndSettle();
      await showPanel(tester);

      final action = find.byKey(const Key('practice.metronome.useSuggested'));
      expect(action, findsOneWidget);
      expect(find.text('Use 135 BPM'), findsOneWidget);

      await tester.tap(action);
      await tester.pumpAndSettle();

      expect(controller.metronomeBpm, 135);
      expect(action, findsNothing, reason: 'nothing left to offer');
    });
  });
}
