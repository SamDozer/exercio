import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/runtime/practice_deadline_scheduler.dart';
import 'package:guitar_practice_app/theme/audio_resolver.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

final _utc = DateTime.utc(2026, 7, 29, 20);

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

class _InMemorySettings implements SettingsRepository {
  AppSettings stored = const AppSettings();

  @override
  Future<AppSettings> load() async => stored;

  @override
  Future<void> save(AppSettings settings) async => stored = settings;
}

class _Harness {
  _Harness({
    required this.controller,
    required this.clock,
    required this.cues,
    required this.deadlines,
    required this.db,
    required this.sectionIds,
    required this.slotIds,
  });

  final PracticeSessionController controller;
  final FakeMonotonicClock clock;
  final FakeCuePlayer cues;
  final FakePracticeDeadlineScheduler deadlines;
  final PracticeDatabase db;

  /// Section template ids in running order.
  final List<String> sectionIds;
  final Map<String, String> slotIds;

  String sectionDeadline(int index) => sectionDeadlineId(sectionIds[index]);

  Future<void> advance(Duration delta) async {
    clock.advance(delta);
    await controller.tick();
  }

  Future<void> close() async {
    controller.dispose();
    await db.close();
  }
}

/// Builds a session wired to a fake scheduler.
// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  required Map<String, List<String>> layout,
  Map<String, Duration> sectionDurations = const {},
  Map<String, Duration> focusTargets = const {},
  String themeId = 'studio_dark',
  FakePracticeDeadlineScheduler? scheduler,
  SectionCompletionMode completionMode = SectionCompletionMode.manual,
}) async {
  final db = PracticeDatabase(NativeDatabase.memory());
  final content = DriftContentRepository(db);

  final template = await content.saveSessionTemplate(
    SessionTemplate(id: '', name: 'Routine', lifecycle: Lifecycle.initial(_utc)),
  );

  final sectionIds = <String>[];
  final slotIds = <String, String>{};
  var position = 0;

  for (final entry in layout.entries) {
    final section = await content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: entry.key,
        plannedDuration: sectionDurations[entry.key] ??
            const Duration(minutes: 10),
        position: position++,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    sectionIds.add(section.id);

    var slotPosition = 0;
    for (final name in entry.value) {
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
          position: slotPosition++,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      slotIds[name] = slot.id;
    }
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final clock = FakeMonotonicClock();
  final cues = FakeCuePlayer();
  final deadlines = scheduler ?? FakePracticeDeadlineScheduler();

  return _Harness(
    db: db,
    clock: clock,
    cues: cues,
    deadlines: deadlines,
    sectionIds: sectionIds,
    slotIds: slotIds,
    controller: PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: _FixedWallClock(),
      history: DriftHistoryRepository(db),
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: cues,
      ),
      theme: ThemeRegistry.resolve(themeId),
      deadlines: deadlines,
      completionMode: completionMode,
      tickInterval: const Duration(days: 1),
    ),
  );
}

void main() {
  group('section deadlines', () {
    test('starting a session arms the first section target', () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);

      await h.controller.startSession();

      final armed = h.deadlines.lastFor(h.sectionDeadline(0))!;
      expect(armed.type, PracticeDeadlineType.sectionTarget);
      expect(armed.atMonotonic, const Duration(minutes: 10));
      expect(armed.cue, AudioCueId.sectionTargetCue);
    });

    test('pausing disarms it and resuming rearms the remaining time',
        () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 4));
      await h.controller.pause();
      expect(h.deadlines.cancelled, contains(h.sectionDeadline(0)));
      expect(h.deadlines.armed, isEmpty);

      // A long pause must not shorten the section.
      h.clock.advance(const Duration(minutes: 30));
      await h.controller.resume();

      // Resumed at 34 minutes with six still owed: 40, not 44.
      final rearmed = h.deadlines.lastFor(h.sectionDeadline(0))!;
      expect(rearmed.atMonotonic, const Duration(minutes: 40));
    });

    test('Next disarms the old section and arms the new one', () async {
      final h = await harness(layout: {'Warm-up': [], 'Technique': []});
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.nextSection();

      expect(h.deadlines.cancelled, contains(h.sectionDeadline(0)));
      expect(h.deadlines.armed, [h.sectionDeadline(1)]);
    });

    test('revisiting a section whose target already sounded arms nothing',
        () async {
      final h = await harness(
        layout: {'Warm-up': [], 'Technique': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      // Run the first section past its target so the cue is spent.
      await h.advance(const Duration(minutes: 11));
      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);

      await h.controller.nextSection();
      final beforeReturn = h.deadlines.scheduled.length;
      await h.controller.previousSection();

      // The cue is once per section. Rearming it would sound twice.
      expect(
        h.deadlines.scheduled.length,
        beforeReturn,
        reason: 'no new deadline for a section that already cued',
      );
      expect(h.deadlines.armed, isEmpty);
    });

    test('a revisit before the target arms only the time still owed',
        () async {
      final h = await harness(
        layout: {'Warm-up': [], 'Technique': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 4));
      await h.controller.nextSection();
      await h.advance(const Duration(minutes: 3));
      await h.controller.previousSection();

      // Accumulated active time, not a fresh ten minutes.
      final rearmed = h.deadlines.lastFor(h.sectionDeadline(0))!;
      expect(
        rearmed.atMonotonic - const Duration(minutes: 7),
        const Duration(minutes: 6),
      );
    });

    test('ending the session drops everything', () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.endSession();

      expect(h.deadlines.cancelled, contains(h.sectionDeadline(0)));
      expect(h.deadlines.cancelAllCount, greaterThan(0));
    });
  });

  group('focus deadlines', () {
    Future<_Harness> withFocus({Duration? target}) => harness(
          layout: {
            'Technique': ['Picking'],
          },
          focusTargets: target == null ? const {} : {'Picking': target},
        );

    test('Start Focus arms the focus target', () async {
      final h = await withFocus(target: const Duration(minutes: 5));
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();

      final focusId = h.controller.state.focus.deadlineId!;
      final armed = h.deadlines.lastFor(focusId)!;
      expect(armed.type, PracticeDeadlineType.exerciseTarget);
      expect(armed.cue, AudioCueId.exerciseTargetCue);
      expect(armed.atMonotonic, const Duration(minutes: 5));
    });

    test('an attempt with no target arms nothing', () async {
      final h = await withFocus();
      addTearDown(h.close);
      await h.controller.startSession();
      final armedBefore = h.deadlines.scheduled.length;

      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();

      expect(h.deadlines.scheduled.length, armedBefore);
    });

    test('pausing disarms the focus target and resuming rearms the rest',
        () async {
      final h = await withFocus(target: const Duration(minutes: 5));
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      final focusId = h.controller.state.focus.deadlineId!;

      await h.advance(const Duration(minutes: 2));
      await h.controller.pause();
      expect(h.deadlines.cancelled, contains(focusId));

      h.clock.advance(const Duration(minutes: 20));
      await h.controller.resume();

      // Three minutes still owed, measured from the moment of resuming.
      final rearmed = h.deadlines.lastFor(focusId)!;
      expect(
        rearmed.atMonotonic - const Duration(minutes: 22),
        const Duration(minutes: 3),
      );
    });

    test('Finish Focus disarms it', () async {
      final h = await withFocus(target: const Duration(minutes: 5));
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      final focusId = h.controller.state.focus.deadlineId!;

      await h.controller.finishFocus();

      expect(h.deadlines.cancelled, contains(focusId));
      expect(h.deadlines.armed, [h.sectionDeadline(0)]);
    });

    test('navigating away auto-finishes and disarms the focus target',
        () async {
      final h = await harness(
        layout: {
          'Technique': ['Picking'],
          'Repertoire': [],
        },
        focusTargets: {'Picking': const Duration(minutes: 5)},
      );
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.selectExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      final focusId = h.controller.state.focus.deadlineId!;

      await h.controller.nextSection();

      expect(h.deadlines.cancelled, contains(focusId));
      expect(h.deadlines.armed, [h.sectionDeadline(1)]);
    });
  });

  group('duplicate delivery', () {
    test('a cue native already sounded does not sound twice', () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      // The phone was locked: the alarm fired and made the sound.
      h.deadlines.deliverNatively(h.sectionDeadline(0));

      // Flutter resumes and the reducer reaches the same target.
      await h.advance(const Duration(minutes: 10));

      expect(h.cues.playedCues, isEmpty, reason: 'native already sounded it');
      // The domain still transitioned — this suppresses noise, not state.
      expect(h.controller.state.currentSection.targetCueEmitted, isTrue);
      expect(h.controller.view.status, SessionStatus.awaitingAdvance);
    });

    test('a cue native did not sound still plays', () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      h.deadlines.deliverNatively('section:some-other-section');
      await h.advance(const Duration(minutes: 10));

      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });

    test('a delivery from one target cannot silence the next', () async {
      final h = await harness(
        layout: {'Warm-up': [], 'Technique': []},
        sectionDurations: {
          'Warm-up': const Duration(minutes: 10),
          'Technique': const Duration(minutes: 5),
        },
      );
      addTearDown(h.close);
      await h.controller.startSession();

      h.deadlines.deliverNatively(h.sectionDeadline(0));
      await h.advance(const Duration(minutes: 10));
      expect(h.cues.playedCues, isEmpty);

      await h.controller.nextSection();
      await h.advance(const Duration(minutes: 5));

      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });

    test('the platform is only asked when a cue is actually due', () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
      );
      addTearDown(h.close);
      await h.controller.startSession();

      for (var i = 0; i < 5; i++) {
        await h.advance(const Duration(minutes: 1));
      }

      // Ticking is not a reason to cross the platform boundary.
      expect(h.deadlines.takeDeliveredCount, 0);

      await h.advance(const Duration(minutes: 5));
      expect(h.deadlines.takeDeliveredCount, 1);
    });
  });

  group('sound resolution', () {
    test('the deadline carries the active theme sound, not a theme id',
        () async {
      for (final themeId in ThemeRegistry.ids) {
        final h = await harness(layout: {'Warm-up': []}, themeId: themeId);
        addTearDown(h.close);
        await h.controller.startSession();

        final armed = h.deadlines.lastFor(h.sectionDeadline(0))!;
        expect(
          armed.sound,
          AudioResolver.resolve(
            ThemeRegistry.resolve(themeId),
            AudioCueId.sectionTargetCue,
          ),
          reason: '$themeId must schedule its own sound',
        );
      }
    });

    test('an unsupported sound is resolved to a playable one before it leaves '
        'Dart', () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);
      await h.controller.startSession();

      final armed = h.deadlines.lastFor(h.sectionDeadline(0))!;
      // AssetSound is unsupported by the engine; role fallback must already
      // have replaced it, so native never receives something it cannot play.
      expect(armed.sound, isA<SynthSound>());
      expect(armed.toWire()['sound'], isA<Map<String, Object?>>());
    });

    test('the wire form carries the session it belongs to', () async {
      final h = await harness(layout: {'Warm-up': []});
      addTearDown(h.close);
      await h.controller.startSession();

      final wire = h.deadlines.lastFor(h.sectionDeadline(0))!.toWire();
      expect(wire['sessionToken'], isNotEmpty);
      expect(wire['triggerAtElapsedMs'], isA<int>());
      expect(wire['type'], 'sectionTarget');
    });
  });

  group('degraded platforms', () {
    test('practice is unaffected when nothing can be scheduled', () async {
      final h = await harness(
        layout: {'Warm-up': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
        scheduler: FakePracticeDeadlineScheduler(
          capabilityValue: DeadlineCapability.needsPermission,
          failEverySchedule: true,
        ),
      );
      addTearDown(h.close);
      await h.controller.startSession();

      await h.advance(const Duration(minutes: 10));

      // The foreground tick delivers the cue regardless.
      expect(h.cues.playedCues, [AudioCueId.sectionTargetCue]);
      expect(h.controller.view.status, SessionStatus.awaitingAdvance);
    });

    test('a scheduler that throws cannot corrupt the session', () async {
      final h = await harness(
        layout: {'Warm-up': [], 'Technique': []},
        sectionDurations: {'Warm-up': const Duration(minutes: 10)},
        scheduler: FakePracticeDeadlineScheduler(throwOnSchedule: true),
      );
      addTearDown(h.close);

      // The effect throws inside startSession. The exception is contained: the
      // state transition stands and the caller never sees it, because an
      // exception escaping here would abort the rest of effect application.
      await h.controller.startSession();

      expect(h.controller.state.status, SessionStatus.running);
      expect(h.controller.view.sectionName, 'Warm-up');

      await h.advance(const Duration(minutes: 10));
      expect(h.controller.state.currentSection.targetCueEmitted, isTrue);
    });
  });

  group('settings capability', () {
    test('reports what the platform says without asking for anything',
        () async {
      final scheduler = FakePracticeDeadlineScheduler(
        capabilityValue: DeadlineCapability.needsPermission,
      );
      final controller =
          SettingsController(_InMemorySettings(), deadlines: scheduler);

      await controller.load();

      expect(controller.backgroundCues, DeadlineCapability.needsPermission);
      // Loading settings must never open a system permission screen.
      expect(scheduler.settingsOpened, 0);
    });

    test('the enable action opens system settings once and re-reads',
        () async {
      final scheduler = FakePracticeDeadlineScheduler(
        capabilityValue: DeadlineCapability.needsPermission,
      );
      final controller =
          SettingsController(_InMemorySettings(), deadlines: scheduler);
      await controller.load();

      scheduler.capabilityValue = DeadlineCapability.available;
      await controller.requestBackgroundCueAccess();

      expect(scheduler.settingsOpened, 1);
      expect(controller.backgroundCues, DeadlineCapability.available);
    });

    test('an unsupported platform still loads settings', () async {
      final controller = SettingsController(
        _InMemorySettings(),
        deadlines: const NoopPracticeDeadlineScheduler(),
      );

      await controller.load();

      expect(controller.backgroundCues, DeadlineCapability.unsupported);
      expect(controller.error, isNull);
    });
  });
}
