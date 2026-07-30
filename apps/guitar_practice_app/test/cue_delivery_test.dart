import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/theme/audio_resolver.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';

/// Records which cues were asked for, and with which resolved sound.
class _RecordingCuePlayer implements PracticeCuePlayer {
  final List<(AudioCueId, SoundSource)> played = [];
  final List<Map<AudioCueId, SoundSource>> preloads = [];

  @override
  Future<void> play(AudioCueId cue, SoundSource sound) async {
    played.add((cue, sound));
  }

  @override
  Future<void> preload(Map<AudioCueId, SoundSource> sounds) async {
    preloads.add(sounds);
  }
}

void main() {
  group('the target cue path', () {
    test('a cue is requested with the metronome silent', () async {
      final player = _RecordingCuePlayer();
      final binding = PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: player,
      );

      // The metronome is never started. Target cues must still be requested:
      // the whole point is that they work in silence.
      await binding.playCue(
        PracticeCue.sectionTargetReached,
        ThemeRegistry.defaultTheme,
      );
      await binding.playCue(
        PracticeCue.exerciseTargetReached,
        ThemeRegistry.defaultTheme,
      );

      expect(player.played.map((p) => p.$1), [
        AudioCueId.sectionTargetCue,
        AudioCueId.exerciseTargetCue,
      ]);
    });

    test('the two targets carry distinct sounds in every theme', () {
      for (final theme in ThemeRegistry.all) {
        final section =
            AudioResolver.resolve(theme, AudioCueId.sectionTargetCue);
        final exercise =
            AudioResolver.resolve(theme, AudioCueId.exerciseTargetCue);

        // If a theme gave both roles the same sound, a shared cache key would
        // be undetectable. Distinct sounds are what make the Kotlin cache-key
        // test meaningful.
        expect(
          section,
          isNot(exercise),
          reason: '${theme.displayName} must distinguish its two targets',
        );
      }
    });

    test('every theme resolves both targets to something playable', () {
      for (final theme in ThemeRegistry.all) {
        for (final cue in [
          AudioCueId.sectionTargetCue,
          AudioCueId.exerciseTargetCue,
          AudioCueId.regularBeat,
          AudioCueId.accentedBeat,
        ]) {
          final sound = AudioResolver.resolve(theme, cue);
          expect(sound, isA<SynthSound>(),
              reason: '${theme.displayName} ${cue.name}');
          expect(sound.isValid, isTrue);
          // AssetSound is unsupported by the renderer, so it must already have
          // been substituted before anything reaches the platform.
          expect(sound, isNot(isA<AssetSound>()));
        }
      }
    });

    test('a preload names both target roles', () async {
      final player = _RecordingCuePlayer();
      final binding = PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: player,
      );

      await binding.preloadCues(ThemeRegistry.defaultTheme);

      expect(player.preloads.single.keys, containsAll(<AudioCueId>[
        AudioCueId.sectionTargetCue,
        AudioCueId.exerciseTargetCue,
      ]));
    });
  });

  group('the metronome spec that reaches the engine', () {
    test('is valid at the default tempo for every theme', () {
      final binding = PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: _RecordingCuePlayer(),
      );

      for (final theme in ThemeRegistry.all) {
        final spec = binding.specFor(
          theme: theme,
          bpm: MetronomeBpm.defaultBpm,
          accentPattern: AccentPattern.firstOfBar(4),
        );

        // An invalid spec is rejected before the channel, which would surface
        // as a silent metronome. Prove it is valid for all six themes.
        expect(spec.isValid, isTrue, reason: theme.displayName);
        expect(spec.accentPattern.isValid, isTrue, reason: theme.displayName);
        expect(spec.regularBeat, isA<SynthSound>());
        expect(spec.accentedBeat, isA<SynthSound>());
      }
    });

    test('is valid across the whole supported tempo range', () {
      final binding = PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: _RecordingCuePlayer(),
      );

      for (final bpm in [
        MetronomeBpm.min,
        60,
        120,
        240,
        MetronomeBpm.max,
      ]) {
        final spec = binding.specFor(
          theme: ThemeRegistry.defaultTheme,
          bpm: bpm,
          accentPattern: AccentPattern.firstOfBar(4),
        );
        expect(spec.isValid, isTrue, reason: '$bpm BPM');
      }
    });

    test('the domain tempo range matches the engine that validates it', () {
      // practice_core owns the setting; practice_audio_api owns the engine's
      // validation. The two packages cannot depend on each other, so this test
      // — in the app, which depends on both — is what keeps them in step.
      expect(MetronomeBpm.min, MetronomeSpec.minBpm);
      expect(MetronomeBpm.max, MetronomeSpec.maxBpm);
      expect(MetronomeBpm.isValid(MetronomeBpm.defaultBpm), isTrue);
    });
  });
}
