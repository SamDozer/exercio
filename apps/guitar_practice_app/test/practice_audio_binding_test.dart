import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/metronome_sound_pack.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/theme/practice_theme.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:guitar_practice_app/theme/themes/studio_dark.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';

void main() {
  late FakeMetronomeController metronome;
  late FakeCuePlayer cues;
  late PracticeAudioBinding binding;

  setUp(() {
    metronome = FakeMetronomeController();
    cues = FakeCuePlayer();
    binding = PracticeAudioBinding(metronome: metronome, cuePlayer: cues);
  });

  group('semantic cue mapping', () {
    test('section target maps to the section cue', () {
      expect(
        PracticeAudioBinding.audioCueFor(PracticeCue.sectionTargetReached),
        AudioCueId.sectionTargetCue,
      );
    });

    test('exercise target maps to the exercise cue', () {
      expect(
        PracticeAudioBinding.audioCueFor(PracticeCue.exerciseTargetReached),
        AudioCueId.exerciseTargetCue,
      );
    });

    test('the two cues never collapse onto one sound', () {
      expect(
        PracticeAudioBinding.audioCueFor(PracticeCue.sectionTargetReached),
        isNot(PracticeAudioBinding.audioCueFor(
          PracticeCue.exerciseTargetReached,
        )),
      );
    });
  });

  group('theme sound resolution', () {
    for (final theme in ThemeRegistry.all) {
      test('${theme.displayName} supplies its own cue sounds', () async {
        cues.clear();
        await binding.playCue(PracticeCue.sectionTargetReached, theme);

        expect(cues.played.single.cue, AudioCueId.sectionTargetCue);
        expect(cues.played.single.sound, theme.audio.sectionTargetCue);
      });

      test('${theme.displayName} does not dictate the beat sounds', () {
        // Beats come from the chosen sound pack, not the visual theme: how the
        // app looks and how the click sounds are independent choices.
        for (final pack in MetronomeSoundPacks.all) {
          final spec = binding.specFor(
            theme: theme,
            bpm: 120,
            accentPattern: AccentPattern.firstOfBar(4),
            pack: pack,
          );

          expect(spec.regularBeat, pack.regularBeat,
              reason: '${theme.displayName} + ${pack.displayName}');
          expect(spec.accentedBeat, pack.accentedBeat,
              reason: '${theme.displayName} + ${pack.displayName}');
        }
      });
    }

    test('switching theme changes the sound without touching the API', () async {
      await binding.playCue(
        PracticeCue.exerciseTargetReached,
        ThemeRegistry.resolve('studio_dark'),
      );
      await binding.playCue(
        PracticeCue.exerciseTargetReached,
        ThemeRegistry.resolve('practice_cartridge'),
      );

      expect(cues.played, hasLength(2));
      expect(
        cues.played[0].sound,
        isNot(equals(cues.played[1].sound)),
        reason: 'the theme decides the sound, not the audio layer',
      );
    });
  });

  group('role-level fallback reaches the engine', () {
    PracticeTheme brokenExerciseCue() {
      final base = ThemeRegistry.resolve('memento_chrome');
      return PracticeTheme(
        brightness: base.brightness,
        branding: base.branding,
        visual: base.visual,
        audio: AudioProfile(
          regularBeat: base.audio.regularBeat,
          accentedBeat: base.audio.accentedBeat,
          exerciseTargetCue: const SynthSound(frequencyHz: 0, durationMs: 0),
          sectionTargetCue: base.audio.sectionTargetCue,
        ),
      );
    }

    test('a broken cue plays Studio Dark rather than failing', () async {
      await binding.playCue(
        PracticeCue.exerciseTargetReached,
        brokenExerciseCue(),
      );

      expect(
        cues.played.single.sound,
        buildStudioDark().audio.exerciseTargetCue,
      );
    });

    test('the other roles keep the theme identity', () async {
      final theme = brokenExerciseCue();
      await binding.playCue(PracticeCue.sectionTargetReached, theme);

      expect(
        cues.played.single.sound,
        ThemeRegistry.resolve('memento_chrome').audio.sectionTargetCue,
      );
    });

    test('a broken sound never reaches the engine', () async {
      await binding.playCue(
        PracticeCue.exerciseTargetReached,
        brokenExerciseCue(),
      );
      expect(cues.played.single.sound.isValid, isTrue);
    });
  });

  group('metronome control', () {
    test('start builds a spec from theme sounds and the given pattern',
        () async {
      await binding.startMetronome(
        theme: ThemeRegistry.resolve('alien_velocity'),
        bpm: 132,
        accentPattern: const AccentPattern([
          BeatAccent.accent,
          BeatAccent.regular,
          BeatAccent.accent,
          BeatAccent.regular,
          BeatAccent.regular,
        ]),
      );

      expect(metronome.spec!.bpm, 132);
      expect(metronome.spec!.accentPattern.toWire(), [1, 0, 1, 0, 0]);
      expect(metronome.startCount, 1);
    });

    test('a cue while the metronome runs does not disturb it', () async {
      await binding.startMetronome(
        theme: ThemeRegistry.resolve('studio_dark'),
        bpm: 120,
        accentPattern: AccentPattern.firstOfBar(4),
      );
      final before = metronome.calls.length;

      await binding.playCue(
        PracticeCue.sectionTargetReached,
        ThemeRegistry.resolve('studio_dark'),
      );

      expect(
        metronome.calls.length,
        before,
        reason: 'a cue must issue no metronome command at all',
      );
      expect(metronome.isRunning, isTrue);
      expect(metronome.startCount, 1);
    });

    test('a BPM change does not restart the engine', () async {
      await binding.startMetronome(
        theme: ThemeRegistry.resolve('studio_dark'),
        bpm: 120,
        accentPattern: AccentPattern.firstOfBar(4),
      );
      await binding.setBpm(160);

      expect(metronome.startCount, 1);
      expect((await binding.metronomeStatus()).bpm, 160);
    });

    test('preload prepares both cue roles', () async {
      await binding.preloadCues(ThemeRegistry.resolve('prism_echo'));

      expect(cues.preloads.single.keys, containsAll([
        AudioCueId.exerciseTargetCue,
        AudioCueId.sectionTargetCue,
      ]));
    });
  });

  group('no theme identity leaks into the audio layer', () {
    test('Kotlin sources mention no theme id', () {
      final kotlinDir = Directory(
        '../../packages/practice_audio_android/android/src/main/kotlin',
      );
      if (!kotlinDir.existsSync()) return;

      final sources = kotlinDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.kt'));

      expect(sources, isNotEmpty, reason: 'expected Kotlin sources to scan');

      for (final file in sources) {
        final text = file.readAsStringSync();
        for (final id in ThemeRegistry.ids) {
          expect(
            text.contains(id),
            isFalse,
            reason: '${file.path} references the theme id $id',
          );
        }
        for (final name in ThemeRegistry.all.map((t) => t.displayName)) {
          expect(
            text.contains(name),
            isFalse,
            reason: '${file.path} references the theme name $name',
          );
        }
      }
    });

    test('the audio API mentions no theme concept', () {
      final apiDir = Directory('../../packages/practice_audio_api/lib');
      final sources = apiDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'));

      for (final file in sources) {
        final text = file.readAsStringSync();
        expect(text.contains('PracticeTheme'), isFalse);
        expect(text.contains('themeId'), isFalse);
      }
    });
  });
}
