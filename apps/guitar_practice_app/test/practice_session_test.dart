import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 7, 29, 20);

/// A wall clock that never advances — timestamps are metadata, and no test
/// asserts on them beyond ordering.
class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

class _Harness {
  _Harness._({
    required this.db,
    required this.controller,
    required this.clock,
    required this.metronome,
    required this.cues,
    required this.history,
    required this.notes,
    required this.plan,
  });

  final PracticeDatabase db;
  final PracticeSessionController controller;
  final FakeMonotonicClock clock;
  final FakeMetronomeController metronome;
  final FakeCuePlayer cues;
  final HistoryRepository history;
  final NotesRepository notes;
  final PracticePlan plan;

  /// Advances the clock, then ticks — exactly what the 1 Hz ticker does, but
  /// instantly. A 60-minute session runs in microseconds.
  Future<void> advance(Duration delta) async {
    clock.advance(delta);
    await controller.tick();
  }

  Future<void> close() => db.close();
}

/// Builds a routine and a controller wired to fakes.
// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  required Map<String, List<String>> layout,
  Map<String, Duration> durations = const {},
  Map<String, int> exerciseBpm = const {},
  Map<String, Duration> focusTargets = const {},
  Map<String, String> tunings = const {},
  Map<String, TempoProgressionPolicy> progressions = const {},
  String themeId = 'studio_dark',
}) async {
  final db = PracticeDatabase(NativeDatabase.memory());
  final content = DriftContentRepository(db);

  final template = await content.saveSessionTemplate(
    SessionTemplate(id: '', name: 'Test Routine', lifecycle: Lifecycle.initial(_utc)),
  );

  var position = 0;
  for (final entry in layout.entries) {
    final section = await content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: entry.key,
        plannedDuration: durations[entry.key] ?? const Duration(minutes: 10),
        position: position++,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );

    var slotPosition = 0;
    for (final name in entry.value) {
      final exercise = await content.saveExercise(
        Exercise(
          id: '',
          name: name,
          defaultBpm: exerciseBpm[name],
          defaultFocusDuration: focusTargets[name],
          defaultTuningLabel: tunings[name],
          defaultProgression: progressions[name],
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      await content.saveSlot(
        ExerciseSlot(
          id: '',
          sectionTemplateId: section.id,
          exerciseId: exercise.id,
          position: slotPosition++,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
    }
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final clock = FakeMonotonicClock();
  final metronome = FakeMetronomeController();
  final cues = FakeCuePlayer();
  final history = DriftHistoryRepository(db);
  final notes = DriftNotesRepository(db);

  return _Harness._(
    db: db,
    clock: clock,
    metronome: metronome,
    cues: cues,
    history: history,
    notes: notes,
    plan: plan,
    controller: PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: _FixedWallClock(),
      history: history,
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(metronome: metronome, cuePlayer: cues),
      theme: ThemeRegistry.resolve(themeId),
      // Never fires in tests; every tick is driven explicitly.
      tickInterval: const Duration(days: 1),
    ),
  );
}

void main() {
  group('starting a session', () {
    test('enters the first section', () async {
      final h = await harness(layout: {'Warm-up': [], 'Technique': []});
      addTearDown(h.close);

      await h.controller.startSession();

      expect(h.controller.view.sectionName, 'Warm-up');
      expect(h.controller.view.isRunning, isTrue);
      expect(h.controller.view.sectionIndex, 0);
    });

    test('does not mutate the template it came from', () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);

      await h.controller.startSession();
      await h.advance(const Duration(minutes: 5));

      // The plan is a snapshot; the stored section is untouched.
      expect(h.plan.sections.single.plannedDuration,
          const Duration(minutes: 10));
    });
  });

  group('section timing', () {
    test('derives elapsed from monotonic time, not from tick counting',
        () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);
      await h.controller.startSession();

      // One jump of five minutes, not 300 ticks — the reducer computes from
      // the clock, so a dropped tick costs nothing.
      await h.advance(const Duration(minutes: 5));

      expect(h.controller.view.sectionElapsed, const Duration(minutes: 5));
      expect(h.controller.view.sessionElapsed, const Duration(minutes: 5));
    });

    test('reaches its target, cues once, and continues into overrun',
        () async {
      final h = await harness(
        layout: {'Warm-up': []},
        durations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 10));
      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);
      expect(h.controller.view.status, SessionStatus.awaitingAdvance);

      await h.advance(const Duration(minutes: 3));
      expect(h.controller.view.sectionElapsed, const Duration(minutes: 13));
      expect(h.controller.view.isOverrunning, isTrue);
      expect(h.controller.view.sectionOverrun, const Duration(minutes: 3));
      expect(
        h.cues.playedCues,
        [AudioCueId.sectionTargetCue],
        reason: 'the cue fires once per section, never again',
      );
    });

    test('does not auto-advance under the default manual mode', () async {
      final h = await harness(
        layout: {'A': [], 'B': []},
        durations: {'A': const Duration(minutes: 5)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 20));

      expect(h.controller.view.sectionName, 'A');
      expect(h.controller.view.sectionIndex, 0);
    });
  });

  group('pause and resume', () {
    test('paused time is excluded from active time', () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 3));
      await h.controller.pause();

      h.clock.advance(const Duration(minutes: 10));
      await h.controller.resume();
      await h.advance(const Duration(minutes: 2));

      expect(
        h.controller.view.sectionElapsed,
        const Duration(minutes: 5),
        reason: '3 + 2 practised; the 10 paused minutes do not count',
      );
    });

    test('pause is reflected in the view', () async {
      final h = await harness(layout: {'A': []});
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.pause();
      expect(h.controller.view.isPaused, isTrue);

      await h.controller.resume();
      expect(h.controller.view.isPaused, isFalse);
    });

    test('pause stops the metronome and resume restarts it', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.setMetronomeEnabled(true);

      expect(h.metronome.isRunning, isTrue);

      await h.controller.pause();
      expect(h.metronome.isRunning, isFalse);

      await h.controller.resume();
      expect(h.metronome.isRunning, isTrue);
    });

    test('pause freezes the focus clock too', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();

      await h.advance(const Duration(minutes: 2));
      await h.controller.pause();
      h.clock.advance(const Duration(minutes: 8));
      await h.controller.resume();
      await h.advance(const Duration(minutes: 1));

      expect(h.controller.view.focusElapsed, const Duration(minutes: 3));
      expect(h.controller.view.sectionElapsed, const Duration(minutes: 3));
    });
  });

  group('navigation', () {
    test('Next moves forward', () async {
      final h = await harness(layout: {'A': [], 'B': []});
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 4));
      await h.controller.nextSection();

      expect(h.controller.view.sectionName, 'B');
    });

    test('Previous revisits and accumulates rather than restarting', () async {
      final h = await harness(
        layout: {'Technique': [], 'Triads': []},
        durations: {
          'Technique': const Duration(minutes: 30),
          'Triads': const Duration(minutes: 10),
        },
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 8));
      await h.controller.nextSection();

      await h.advance(const Duration(minutes: 5));
      await h.controller.previousSection();

      await h.advance(const Duration(minutes: 4));

      expect(
        h.controller.view.sectionElapsed,
        const Duration(minutes: 12),
        reason: '8 from the first visit + 4 from the second',
      );
    });

    test('a revisited section does not cue again', () async {
      final h = await harness(
        layout: {'A': [], 'B': []},
        durations: {'A': const Duration(minutes: 5)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 5));
      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);

      await h.controller.nextSection();
      await h.controller.previousSection();
      await h.advance(const Duration(minutes: 2));

      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });
  });

  group('simple mode', () {
    test('a session with no exercises works end to end', () async {
      final h = await harness(
        layout: {'Songs': []},
        durations: {'Songs': const Duration(minutes: 20)},
      );
      addTearDown(h.close);

      await h.controller.startSession();
      await h.advance(const Duration(minutes: 12));
      await h.controller.pause();
      h.clock.advance(const Duration(minutes: 3));
      await h.controller.resume();
      await h.advance(const Duration(minutes: 8));
      await h.controller.endSession();

      expect(h.controller.view.hasExercises, isFalse);
      expect(h.controller.summary!.activeDuration,
          const Duration(minutes: 20));
      expect(h.controller.summary!.attemptCount, 0);

      final runs = await h.history.listSessionRuns();
      expect(runs, hasLength(1));
      expect(await h.history.listAttemptsForRun(runs.single.id), isEmpty);
    });
  });

  group('exercise focus', () {
    test('selecting is inert', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.selectExercise(h.plan.sections.first.exercises.first);

      expect(h.controller.view.focus.status, FocusStatus.selected);
      expect(h.controller.view.focus.startedAtMonotonic, isNull);
      expect(h.metronome.calls, isEmpty, reason: 'no audio on selection');
      expect(h.cues.played, isEmpty);
      expect(h.controller.view.attemptCount, 0);
    });

    test('Start Focus begins a new attempt at 00:00', () async {
      final h = await harness(layout: {'A': ['Legato']});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 6));

      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();

      expect(h.controller.view.focusElapsed, Duration.zero);
      expect(h.controller.view.isFocusActive, isTrue);
    });

    test('the section clock keeps running while focus runs', () async {
      final h = await harness(layout: {'A': ['Legato']});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 5));

      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 4));

      expect(h.controller.view.focusElapsed, const Duration(minutes: 4));
      expect(h.controller.view.sectionElapsed, const Duration(minutes: 9));
    });

    test('the focus target cues once and practice continues', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        focusTargets: {'Legato': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();

      await h.advance(const Duration(minutes: 10));
      expect(h.cues.playedCues, contains(AudioCueId.exerciseTargetCue));
      expect(h.controller.view.isFocusActive, isTrue);

      await h.advance(const Duration(minutes: 4));
      expect(h.controller.view.focusElapsed, const Duration(minutes: 14));
      expect(
        h.cues.playedCues.where((c) => c == AudioCueId.exerciseTargetCue),
        hasLength(1),
      );
    });

    test('Finish Focus records the attempt and keeps the selection', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 118},
        tunings: {'Legato': 'Drop D'},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 7));
      await h.controller.finishFocus();

      expect(h.controller.view.attemptCount, 1);
      expect(h.controller.view.focus.status, FocusStatus.selected);
      expect(h.controller.awaitingRating, isNotNull);

      final attempt = h.controller.awaitingRating!;
      expect(attempt.activeDuration, const Duration(minutes: 7));
      expect(attempt.bpmUsed, 118);
      expect(attempt.tuningSnapshot, 'Drop D');
      expect(attempt.exerciseNameSnapshot, 'Legato');
    });

    test('a second focus on the same exercise is a new attempt', () async {
      final h = await harness(layout: {'A': ['Legato']});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);

      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 4));
      await h.controller.finishFocus();

      await h.controller.startFocus();
      expect(h.controller.view.focusElapsed, Duration.zero,
          reason: 'a new attempt, never a resumed one');

      await h.advance(const Duration(minutes: 3));
      await h.controller.finishFocus();

      expect(h.controller.view.attemptCount, 2);
      expect(h.controller.awaitingRating!.activeDuration,
          const Duration(minutes: 3));
    });

    test('navigation auto-finishes a running attempt without blocking',
        () async {
      final h = await harness(layout: {'A': ['Legato'], 'B': []});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 7, seconds: 43));

      await h.controller.nextSection();

      expect(h.controller.view.sectionName, 'B');
      expect(h.controller.view.attemptCount, 1);
      expect(h.controller.awaitingRating!.activeDuration,
          const Duration(minutes: 7, seconds: 43));
    });

    test('ending the session auto-finishes a running attempt', () async {
      final h = await harness(layout: {'A': ['Legato']});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 5));

      await h.controller.endSession();

      expect(h.controller.summary!.attemptCount, 1);
      final runs = await h.history.listSessionRuns();
      expect(await h.history.listAttemptsForRun(runs.single.id), hasLength(1));
    });
  });

  group('staged BPM', () {
    test('is editable before an attempt starts', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);

      expect(h.controller.view.stagedBpm, 120);
      await h.controller.setStagedBpm(96);
      expect(h.controller.view.stagedBpm, 96);
    });

    test('is locked once an attempt is running', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();

      await h.controller.setStagedBpm(200);

      expect(h.controller.view.focus.stagedBpm, 120,
          reason: 'tempo never changes mid-attempt');
    });

    test('the started attempt records the staged tempo', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 120},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.setStagedBpm(96);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 2));
      await h.controller.finishFocus();

      expect(h.controller.awaitingRating!.bpmUsed, 96);
    });
  });

  group('metronome wiring', () {
    test('turning it on starts it at the metronome tempo, not the exercise',
        () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 132},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);

      await h.controller.setMetronomeEnabled(true);

      // The metronome owns its tempo. Selecting Legato offers 132 as a
      // recommendation; it does not change what the user is hearing.
      expect(h.metronome.isRunning, isTrue);
      expect(h.metronome.spec!.bpm, MetronomeBpm.defaultBpm);
      expect(h.controller.suggestedBpm, 132);
    });

    test('turning it off stops it', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 132},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.setMetronomeEnabled(true);

      await h.controller.setMetronomeEnabled(false);
      expect(h.metronome.isRunning, isFalse);
    });

    test('ending the session stops it', () async {
      final h = await harness(
        layout: {'A': ['Legato']},
        exerciseBpm: {'Legato': 132},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.setMetronomeEnabled(true);

      await h.controller.endSession();
      expect(h.metronome.isRunning, isFalse);
    });

    test('cues use the active theme sounds', () async {
      final h = await harness(
        layout: {'A': []},
        durations: {'A': const Duration(minutes: 5)},
        themeId: 'practice_cartridge',
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 5));

      expect(
        h.cues.played.single.sound,
        ThemeRegistry.resolve('practice_cartridge').audio.sectionTargetCue,
      );
    });
  });

  group('progression', () {
    const policy = TempoProgressionPolicy(
      startBpm: 100,
      targetBpm: 140,
      incrementBpm: 5,
      cleanAttemptsRequired: 3,
    );

    Future<_Harness> progressionHarness() => harness(
          layout: {'A': ['Alternate Picking']},
          progressions: {'Alternate Picking': policy},
        );

    Future<void> doAttempt(_Harness h, AttemptOutcome outcome) async {
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 2));
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(outcome);
    }

    test('starts at the policy tempo', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.selectExercise(h.plan.sections.first.exercises.first);

      expect(h.controller.view.stagedBpm, 100);
      expect(h.controller.view.progression!.consecutiveClean, 0);
    });

    test('three clean attempts recommend the next tempo', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.clean);

      final progression = h.controller.view.progression!;
      expect(progression.consecutiveClean, 3);
      expect(progression.readyToAdvance, isTrue);
      expect(progression.recommendedNextBpm, 105);
    });

    test('a shaky attempt resets the streak', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.shaky);

      expect(h.controller.view.progression!.consecutiveClean, 0);
    });

    test('a failed attempt resets the streak', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.failed);

      expect(h.controller.view.progression!.consecutiveClean, 0);
    });

    test('an unrated attempt blocks qualification', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.clean);
      // Skip: stores nothing, which is exactly what unrated means.
      await doAttempt(h, AttemptOutcome.unrated);

      final progression = h.controller.view.progression!;
      expect(progression.consecutiveClean, 0);
      expect(progression.readyToAdvance, isFalse);
    });

    test('rating immediately changes the recommendation', () async {
      final h = await progressionHarness();
      addTearDown(h.close);
      await h.controller.startSession();

      await doAttempt(h, AttemptOutcome.clean);
      await doAttempt(h, AttemptOutcome.clean);

      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 2));
      await h.controller.finishFocus();

      expect(h.controller.view.progression!.readyToAdvance, isFalse);

      await h.controller.rateLastAttempt(AttemptOutcome.clean);

      expect(h.controller.view.progression!.readyToAdvance, isTrue);
    });
  });

  group('history persistence', () {
    test('a full session writes run, sections and attempts', () async {
      final h = await harness(
        layout: {'Warm-up': [], 'Technique': ['Legato']},
        durations: {
          'Warm-up': const Duration(minutes: 5),
          'Technique': const Duration(minutes: 15),
        },
        exerciseBpm: {'Legato': 110},
        tunings: {'Legato': 'Standard'},
      );
      addTearDown(h.close);

      await h.controller.startSession();
      await h.advance(const Duration(minutes: 5));
      await h.controller.nextSection();

      await h.controller.selectExercise(
        h.plan.sections[1].exercises.first,
      );
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 9));
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(AttemptOutcome.clean);

      await h.controller.endSession();

      final runs = await h.history.listSessionRuns();
      expect(runs, hasLength(1));

      final run = runs.single;
      expect(run.templateNameSnapshot, 'Test Routine');
      expect(run.activeDuration, const Duration(minutes: 14));
      expect(run.plannedDuration, const Duration(minutes: 20));

      final sections = await h.history.listSectionRuns(run.id);
      expect(sections, hasLength(2));
      expect(sections.first.sectionNameSnapshot, 'Warm-up');
      expect(sections.first.activeDuration, const Duration(minutes: 5));

      final attempts = await h.history.listAttemptsForRun(run.id);
      expect(attempts, hasLength(1));
      expect(attempts.single.bpmUsed, 110);
      expect(attempts.single.tuningSnapshot, 'Standard');
      expect(attempts.single.sectionRunId, sections[1].id);

      final assessment =
          await h.notes.findAssessment(attempts.single.id);
      expect(assessment!.outcome, AttemptOutcome.clean);
    });

    test('skipped ratings leave no assessment row', () async {
      final h = await harness(layout: {'A': ['Legato']});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.plan.sections.first.exercises.first);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 3));
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(AttemptOutcome.unrated);
      await h.controller.endSession();

      final runs = await h.history.listSessionRuns();
      final attempts = await h.history.listAttemptsForRun(runs.single.id);
      expect(await h.notes.findAssessment(attempts.single.id), isNull);
    });

    test('the practice date is recorded for later history browsing', () async {
      final h = await harness(layout: {'A': []});
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 5));
      await h.controller.endSession();

      final dates = await h.history.listPracticeDates();
      expect(dates, hasLength(1));
    });
  });

  group('a realistic session', () {
    test('60 minutes across three sections runs in milliseconds', () async {
      final h = await harness(
        layout: {
          'Warm-up': [],
          'Technique': ['Alternate Picking', 'Legato'],
          'Songs': [],
        },
        durations: {
          'Warm-up': const Duration(minutes: 10),
          'Technique': const Duration(minutes: 30),
          'Songs': const Duration(minutes: 20),
        },
        exerciseBpm: {'Alternate Picking': 120, 'Legato': 96},
        focusTargets: {'Alternate Picking': const Duration(minutes: 10)},
      );
      addTearDown(h.close);

      await h.controller.startSession();

      // Warm-up: simple mode, overrun a little.
      await h.advance(const Duration(minutes: 12));
      await h.controller.nextSection();

      // Technique: two exercises, one overrunning its focus target.
      final technique = h.plan.sections[1].exercises;
      await h.controller.selectExercise(technique[0]);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 12));
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(AttemptOutcome.clean);

      await h.controller.selectExercise(technique[1]);
      await h.controller.startFocus();
      await h.advance(const Duration(minutes: 8));
      await h.controller.finishFocus();
      await h.controller.rateLastAttempt(AttemptOutcome.shaky);

      // A break.
      await h.controller.pause();
      h.clock.advance(const Duration(minutes: 5));
      await h.controller.resume();

      await h.advance(const Duration(minutes: 10));
      await h.controller.nextSection();

      await h.advance(const Duration(minutes: 18));
      await h.controller.endSession();

      final summary = h.controller.summary!;
      expect(summary.activeDuration, const Duration(minutes: 60));
      expect(summary.pausedDuration, const Duration(minutes: 5));
      expect(summary.sectionsVisited, 3);
      expect(summary.attemptCount, 2);

      final runs = await h.history.listSessionRuns();
      final attempts = await h.history.listAttemptsForRun(runs.single.id);
      expect(attempts, hasLength(2));
      expect(
        h.cues.playedCues.where((c) => c == AudioCueId.exerciseTargetCue),
        hasLength(1),
        reason: 'only Alternate Picking had a focus target',
      );
    });
  });
}
