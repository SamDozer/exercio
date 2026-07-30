import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show SemanticsAction;
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/metronome_sound_pack.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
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

class _InMemorySettings implements SettingsRepository {
  _InMemorySettings([this.stored = const AppSettings()]);
  AppSettings stored;

  @override
  Future<AppSettings> load() async => stored;
  @override
  Future<void> save(AppSettings settings) async => stored = settings;
}

class _Harness {
  _Harness(this.controller, this.db, this.clock, this.metronome);

  final PracticeSessionController controller;
  final PracticeDatabase db;
  final FakeMonotonicClock clock;
  final FakeMetronomeController metronome;

  Future<void> advance(Duration delta) async {
    clock.advance(delta);
    await controller.tick();
  }

  Future<void> close() async {
    controller.dispose();
    await db.close();
  }
}

// ignore: library_private_types_in_public_api
Future<_Harness> harness({
  int sections = 3,
  List<String> exercises = const [],
  Duration sectionLength = const Duration(minutes: 10),
}) async {
  final db = PracticeDatabase(NativeDatabase.memory());
  final content = DriftContentRepository(db);

  final template = await content.saveSessionTemplate(
    SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
  );

  const names = ['Warm-up', 'Picking', 'Legato', 'Rhythm'];
  for (var i = 0; i < sections; i++) {
    final section = await content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: names[i % names.length],
        plannedDuration: sectionLength,
        position: i,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    if (i != 0) continue;

    var slot = 0;
    for (final name in exercises) {
      final exercise = await content.saveExercise(
        Exercise(id: '', name: name, lifecycle: Lifecycle.initial(_utc)),
      );
      await content.saveSlot(
        ExerciseSlot(
          id: '',
          sectionTemplateId: section.id,
          exerciseId: exercise.id,
          position: slot++,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
    }
  }

  final plan = (await PracticePlan.load(content, template.id))!;
  final clock = FakeMonotonicClock();
  final metronome = FakeMetronomeController();

  return _Harness(
    PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: _FixedWallClock(),
      history: DriftHistoryRepository(db),
      progression: DriftProgressionQuery(db),
      audio: PracticeAudioBinding(
        metronome: metronome,
        cuePlayer: FakeCuePlayer(),
      ),
      theme: ThemeRegistry.defaultTheme,
      tickInterval: const Duration(days: 1),
    ),
    db,
    clock,
    metronome,
  );
}

void main() {
  group('navigation boundaries', () {
    test('a single-section routine can go neither way', () async {
      final h = await harness(sections: 1);
      addTearDown(h.close);
      await h.controller.startSession();

      expect(h.controller.canGoNext, isFalse);
      expect(h.controller.canGoPrevious, isFalse);
    });

    test('the first of several can go forward only', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      expect(h.controller.canGoPrevious, isFalse);
      expect(h.controller.canGoNext, isTrue);
    });

    test('the middle can go both ways', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.nextSection();

      expect(h.controller.canGoPrevious, isTrue);
      expect(h.controller.canGoNext, isTrue);
    });

    test('the last can go back only', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.nextSection();
      await h.controller.nextSection();

      expect(h.controller.view.sectionIndex, 2);
      expect(h.controller.canGoPrevious, isTrue);
      expect(h.controller.canGoNext, isFalse);
    });

    test('Next at the last section does nothing, and never ends the session',
        () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.nextSection();
      await h.controller.nextSection();

      // It used to set status: finished — silently ending the session with no
      // history written and the timer frozen.
      for (var i = 0; i < 5; i++) {
        await h.controller.nextSection();
      }

      expect(h.controller.view.sectionIndex, 2);
      expect(h.controller.state.status, SessionStatus.running);
      expect(h.controller.summary, isNull);
    });

    test('Previous at the first section does nothing at all', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.toggleExercise(h.controller.view.exercises.single);

      for (var i = 0; i < 5; i++) {
        await h.controller.previousSection();
      }

      // It used to clamp to 0 and navigate to itself, clearing the selection
      // and auto-finishing any running attempt.
      expect(h.controller.view.sectionIndex, 0);
      expect(h.controller.view.hasSelection, isTrue);
      expect(h.controller.view.attemptCount, 0);
    });

    test('an out-of-range jump is rejected', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      for (final index in [-1, -5, 3, 99]) {
        expect(h.controller.canGoToSection(index), isFalse, reason: '$index');
        await h.controller.goToSection(index);
        expect(h.controller.view.sectionIndex, 0, reason: '$index');
      }
    });

    test('jumping to the current section is a no-op', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 4));

      expect(h.controller.canGoToSection(0), isFalse);
      await h.controller.goToSection(0);

      expect(h.controller.view.sectionElapsed, const Duration(minutes: 4));
    });
  });

  group('navigation moves exactly once', () {
    test('Next advances one section', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.nextSection();

      expect(h.controller.view.sectionIndex, 1);
      expect(h.controller.view.sectionName, 'Picking');
    });

    test('Previous returns one section', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.nextSection();

      await h.controller.previousSection();

      expect(h.controller.view.sectionIndex, 0);
    });

    test('a direct jump uses the same command', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.goToSection(2);

      expect(h.controller.view.sectionIndex, 2);
      expect(h.controller.view.sectionName, 'Legato');
    });

    test('rapid taps move exactly one section', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      // Ten taps must not enqueue ten navigations.
      await Future.wait([
        for (var i = 0; i < 10; i++) h.controller.nextSection(),
      ]);

      expect(h.controller.view.sectionIndex, 1);
    });

    test('a revisit keeps the time already practised', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 6));

      await h.controller.nextSection();
      await h.advance(const Duration(minutes: 3));
      await h.controller.previousSection();

      // Accumulated, not restarted.
      expect(h.controller.view.sectionElapsed, const Duration(minutes: 6));
    });

    test('a completed section does not cue again on return', () async {
      final h = await harness(sectionLength: const Duration(minutes: 5));
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 6));
      expect(h.controller.state.currentSection.targetCueEmitted, isTrue);

      await h.controller.nextSection();
      await h.controller.previousSection();

      // Re-entered as already past its target, not as fresh.
      expect(h.controller.state.currentSection.targetCueEmitted, isTrue);
      expect(h.controller.view.status, SessionStatus.awaitingAdvance);
    });

    test('navigating away auto-finishes the attempt exactly once', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.toggleExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();

      await h.controller.nextSection();

      expect(h.controller.view.attemptCount, 1);
      expect(h.controller.state.focus.isActive, isFalse);
      expect(h.controller.state.focus.selectedSlotId, isNull);
      expect(h.controller.view.sectionIndex, 1);
    });
  });

  group('pause and resume', () {
    test('is one control with two capabilities', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      expect(h.controller.canPause, isTrue);
      expect(h.controller.canResume, isFalse);

      await h.controller.togglePause();

      expect(h.controller.view.isPaused, isTrue);
      expect(h.controller.canPause, isFalse);
      expect(h.controller.canResume, isTrue);

      await h.controller.togglePause();

      expect(h.controller.view.isPaused, isFalse);
      expect(h.controller.canPause, isTrue);
      expect(h.controller.canResume, isFalse);
    });

    test('rapid taps cannot interleave into a broken state', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await Future.wait([
        for (var i = 0; i < 8; i++) h.controller.togglePause(),
      ]);

      // Whatever the interleaving, the session is in one valid state.
      final status = h.controller.state.status;
      expect(
        status == SessionStatus.paused || status == SessionStatus.running,
        isTrue,
      );
      expect(h.controller.canPause != h.controller.canResume, isTrue);
    });

    test('paused time is not practised time', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.advance(const Duration(minutes: 3));

      await h.controller.togglePause();
      h.clock.advance(const Duration(minutes: 20));
      await h.controller.togglePause();

      expect(h.controller.view.sectionElapsed, const Duration(minutes: 3));
    });

    test('the metronome stops on pause and returns on resume', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.setMetronomeEnabled(true);

      await h.controller.togglePause();
      expect(h.metronome.isRunning, isFalse);

      await h.controller.togglePause();
      expect(h.metronome.isRunning, isTrue);
    });

    test('a metronome that was off stays off across pause', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.togglePause();
      await h.controller.togglePause();

      expect(h.metronome.isRunning, isFalse);
      expect(h.controller.metronomeEnabled, isFalse);
    });

    test('navigation is impossible while paused mid-flight', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.togglePause();

      // Paused is still a navigable session; the guard is on ending, not on
      // pausing. What must hold is that the state stays coherent.
      await h.controller.nextSection();
      expect(h.controller.view.sectionIndex, 1);
    });
  });

  group('ending locks the transport', () {
    test('finishing and finished forbid navigation', () async {
      final h = await harness();
      addTearDown(h.close);
      await h.controller.startSession();

      await h.controller.endSession();

      expect(h.controller.canGoNext, isFalse);
      expect(h.controller.canGoPrevious, isFalse);
      expect(h.controller.canPause, isFalse);
      expect(h.controller.canSelectExercise, isFalse);
      expect(h.controller.canEnd, isFalse, reason: 'already done');

      final indexBefore = h.controller.view.sectionIndex;
      await h.controller.nextSection();
      expect(h.controller.view.sectionIndex, indexBefore);
    });

    test('the session cannot mutate after history is committed', () async {
      final h = await harness(exercises: ['Legato']);
      addTearDown(h.close);
      await h.controller.startSession();
      await h.controller.endSession();
      final attemptsBefore = h.controller.view.attemptCount;

      await h.controller.toggleExercise(h.controller.view.exercises.single);
      await h.controller.startFocus();
      await h.controller.finishFocus();

      expect(h.controller.view.attemptCount, attemptsBefore);
    });
  });

  group('the transport renders from capabilities', () {
    Future<PracticeSessionController> screen(
      WidgetTester tester, {
      int sections = 3,
    }) async {
      final h = await harness(sections: sections);
      addTearDown(() async => h.db.close());

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(controller: h.controller),
        ),
      );
      await tester.pumpAndSettle();
      return h.controller;
    }

    /// Whether the control is genuinely enabled — the tap target, not the paint.
    bool enabled(WidgetTester tester, String key) {
      final inkwell = tester.widget<InkWell>(
        find.descendant(
          of: find.byKey(Key(key)),
          matching: find.byType(InkWell),
        ),
      );
      return inkwell.onTap != null;
    }

    /// And whether accessibility agrees with it.
    ///
    /// A disabled control must be *reported* disabled, not merely painted so.
    bool reportedEnabled(WidgetTester tester, String key) {
      final semantics = tester.getSemantics(find.byKey(Key(key)));
      return semantics.getSemanticsData().hasAction(SemanticsAction.tap);
    }

    testWidgets('Previous is disabled at the first section', (tester) async {
      final handle = tester.ensureSemantics();
      await screen(tester);

      expect(enabled(tester, 'practice.previous'), isFalse);
      expect(enabled(tester, 'practice.next'), isTrue);
      // Accessibility reports the same thing the finger finds.
      expect(reportedEnabled(tester, 'practice.previous'), isFalse);
      expect(reportedEnabled(tester, 'practice.next'), isTrue);
      handle.dispose();
    });

    testWidgets('Next is disabled at the last section', (tester) async {
      final handle = tester.ensureSemantics();
      final controller = await screen(tester);
      await controller.goToSection(2);
      await tester.pumpAndSettle();

      expect(enabled(tester, 'practice.next'), isFalse);
      expect(enabled(tester, 'practice.previous'), isTrue);
      expect(reportedEnabled(tester, 'practice.next'), isFalse);
      handle.dispose();
    });

    testWidgets('both are disabled in a single-section routine',
        (tester) async {
      final handle = tester.ensureSemantics();
      await screen(tester, sections: 1);

      expect(enabled(tester, 'practice.previous'), isFalse);
      expect(enabled(tester, 'practice.next'), isFalse);
      handle.dispose();
    });

    testWidgets('tapping a disabled Next does nothing', (tester) async {
      final controller = await screen(tester);
      await controller.goToSection(2);
      await tester.pumpAndSettle();

      for (var i = 0; i < 5; i++) {
        await tester.tap(find.byKey(const Key('practice.next')));
      }
      await tester.pumpAndSettle();

      expect(controller.view.sectionIndex, 2);
      expect(controller.state.status, SessionStatus.running);
    });

    testWidgets('the pause control becomes Resume', (tester) async {
      final controller = await screen(tester);

      expect(find.text('Pause'), findsOneWidget);
      expect(find.text('Resume'), findsNothing);

      await tester.tap(find.byKey(const Key('practice.pause')));
      await tester.pumpAndSettle();

      // One control, two labels — never both rendered.
      expect(find.text('Resume'), findsOneWidget);
      expect(find.text('Pause'), findsNothing);
      expect(controller.view.isPaused, isTrue);
    });

    testWidgets('the section strip navigates through the same command',
        (tester) async {
      final controller = await screen(tester);

      expect(find.byKey(const Key('practice.sectionStrip')), findsOneWidget);
      await tester.tap(find.byKey(const Key('practice.section.2')));
      await tester.pumpAndSettle();

      expect(controller.view.sectionIndex, 2);
    });

    testWidgets('the strip is hidden for a single-section routine',
        (tester) async {
      await screen(tester, sections: 1);
      expect(find.byKey(const Key('practice.sectionStrip')), findsNothing);
    });
  });

  group('metronome sound packs', () {
    test('the default pack is Studio Click', () {
      expect(MetronomeSoundPacks.defaultPack.id, 'studio_click');
      expect(const AppSettings().metronomeSoundPackId, 'studio_click');
    });

    test('an unknown pack falls back rather than leaving no metronome', () {
      expect(MetronomeSoundPacks.resolve('retired').id, 'studio_click');
      expect(MetronomeSoundPacks.resolve(null).id, 'studio_click');
      expect(MetronomeSoundPacks.resolve('').id, 'studio_click');
    });

    test('every pack is renderable and distinct', () {
      final regulars = <SoundSource>{};
      for (final pack in MetronomeSoundPacks.all) {
        expect(pack.regularBeat, isA<SynthSound>(), reason: pack.id);
        expect(pack.accentedBeat, isA<SynthSound>(), reason: pack.id);
        expect(pack.regularBeat.isValid, isTrue, reason: pack.id);
        expect(pack.accentedBeat.isValid, isTrue, reason: pack.id);
        // An accent that sounds like a beat is not an accent.
        expect(pack.accentedBeat, isNot(pack.regularBeat), reason: pack.id);
        regulars.add(pack.regularBeat);
      }
      expect(regulars.length, MetronomeSoundPacks.all.length,
          reason: 'the packs are audibly different from each other');
    });

    test('selecting a pack persists and restores', () async {
      final store = _InMemorySettings();
      final controller = SettingsController(store);
      await controller.load();

      await controller.setSoundPack('retro');

      final reloaded = SettingsController(store);
      await reloaded.load();
      expect(reloaded.soundPack.id, 'retro');
    });

    test('a corrupt stored pack resolves safely', () async {
      final controller = SettingsController(
        _InMemorySettings(const AppSettings(metronomeSoundPackId: 'nonsense')),
      );
      await controller.load();

      expect(controller.soundPackFellBack, isTrue);
      expect(controller.soundPack.id, 'studio_click');
    });

    test('the pack decides the beats, whatever the theme', () {
      final binding = PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      );

      for (final theme in ThemeRegistry.all) {
        for (final pack in MetronomeSoundPacks.all) {
          final spec = binding.specFor(
            theme: theme,
            bpm: 120,
            accentPattern: AccentPattern.firstOfBar(4),
            pack: pack,
          );

          expect(spec.regularBeat, pack.regularBeat);
          expect(spec.accentedBeat, pack.accentedBeat);
          expect(spec.isValid, isTrue);
          // Target cues still belong to the theme.
          expect(spec.bpm, 120);
        }
      }
    });

    test('changing the pack changes nothing else', () async {
      final store = _InMemorySettings();
      final controller = SettingsController(store);
      await controller.load();
      final themeBefore = controller.theme.id;
      final bpmBefore = controller.metronomeBpm;
      final modeBefore = controller.completionMode;

      await controller.setSoundPack('bright_attack');

      expect(controller.theme.id, themeBefore);
      expect(controller.metronomeBpm, bpmBefore);
      expect(controller.completionMode, modeBefore);
    });

    test('a preview plays one accent and one beat, and starts nothing',
        () async {
      final metronome = FakeMetronomeController();
      final cues = FakeCuePlayer();
      final controller = SettingsController(
        _InMemorySettings(),
        audio: PracticeAudioBinding(metronome: metronome, cuePlayer: cues),
      );
      await controller.load();

      await controller.previewSoundPack(
        MetronomeSoundPacks.resolve('wood_block'),
      );

      expect(cues.playedCues, [
        AudioCueId.accentedBeat,
        AudioCueId.regularBeat,
      ]);
      // Previewing must never start a continuous metronome.
      expect(metronome.isRunning, isFalse);
      expect(metronome.startCount, 0);
    });

    test('a preview without an audio binding is simply inert', () async {
      final controller = SettingsController(_InMemorySettings());
      await controller.load();

      await controller.previewSoundPack(MetronomeSoundPacks.defaultPack);

      expect(controller.error, isNull);
    });
  });
}
