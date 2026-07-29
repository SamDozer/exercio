import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/audio_resolver.dart';
import 'package:guitar_practice_app/theme/practice_theme.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:guitar_practice_app/theme/themes/studio_dark.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

/// A theme carrying a deliberately broken sound in one role.
PracticeTheme _themeWithBrokenRole(AudioCueId broken) {
  final base = ThemeRegistry.resolve('memento_chrome');
  const invalid = SynthSound(frequencyHz: 0, durationMs: 0);

  return PracticeTheme(
    brightness: base.brightness,
    branding: base.branding,
    visual: base.visual,
    audio: AudioProfile(
      regularBeat: broken == AudioCueId.regularBeat
          ? invalid
          : base.audio.regularBeat,
      accentedBeat: broken == AudioCueId.accentedBeat
          ? invalid
          : base.audio.accentedBeat,
      exerciseTargetCue: broken == AudioCueId.exerciseTargetCue
          ? invalid
          : base.audio.exerciseTargetCue,
      sectionTargetCue: broken == AudioCueId.sectionTargetCue
          ? invalid
          : base.audio.sectionTargetCue,
    ),
  );
}

void main() {
  _assetFallbackTests();

  group('semantic roles', () {
    test('every theme defines all four', () {
      for (final theme in ThemeRegistry.all) {
        expect(theme.audio.byCueId, hasLength(4));
        for (final cue in AudioCueId.values) {
          expect(theme.audio.sourceFor(cue), isNotNull);
        }
      }
    });

    test('exercise and section cues stay distinct in every theme', () {
      for (final theme in ThemeRegistry.all) {
        expect(
          theme.audio.exerciseTargetCue,
          isNot(equals(theme.audio.sectionTargetCue)),
          reason: '${theme.id} would make the two cues indistinguishable',
        );
      }
    });

    test('every configured sound is valid to begin with', () {
      for (final theme in ThemeRegistry.all) {
        for (final cue in AudioCueId.values) {
          expect(
            theme.audio.sourceFor(cue).isValid,
            isTrue,
            reason: '${theme.id} ships an invalid $cue',
          );
          expect(AudioResolver.usesFallback(theme, cue), isFalse);
        }
      }
    });
  });

  group('validity', () {
    test('rejects a zero or negative frequency', () {
      expect(const SynthSound(frequencyHz: 0, durationMs: 20).isValid, isFalse);
      expect(
        const SynthSound(frequencyHz: -100, durationMs: 20).isValid,
        isFalse,
      );
    });

    test('rejects a zero duration', () {
      expect(const SynthSound(frequencyHz: 880, durationMs: 0).isValid, isFalse);
    });

    test('rejects silence', () {
      expect(
        const SynthSound(frequencyHz: 880, durationMs: 20, gain: 0).isValid,
        isFalse,
      );
    });

    test('rejects an inaudible frequency', () {
      expect(
        const SynthSound(frequencyHz: 48000, durationMs: 20).isValid,
        isFalse,
      );
    });

    test('rejects an empty asset path', () {
      expect(const AssetSound('').isValid, isFalse);
      expect(const AssetSound('   ').isValid, isFalse);
      expect(const AssetSound('a/b.wav').isValid, isTrue);
    });
  });

  group('role-level fallback', () {
    final studioDark = buildStudioDark().audio;

    for (final broken in AudioCueId.values) {
      test('a broken ${broken.name} falls back to Studio Dark', () {
        final theme = _themeWithBrokenRole(broken);

        expect(AudioResolver.usesFallback(theme, broken), isTrue);
        expect(
          AudioResolver.resolve(theme, broken),
          studioDark.sourceFor(broken),
        );
      });

      test('a broken ${broken.name} leaves the other roles untouched', () {
        final theme = _themeWithBrokenRole(broken);
        final original = ThemeRegistry.resolve('memento_chrome').audio;

        for (final cue in AudioCueId.values) {
          if (cue == broken) continue;
          expect(
            AudioResolver.resolve(theme, cue),
            original.sourceFor(cue),
            reason: 'fallback must apply per role, not wholesale',
          );
          expect(AudioResolver.usesFallback(theme, cue), isFalse);
        }
      });
    }

    test('a broken sound never replaces the visual theme', () {
      final theme = _themeWithBrokenRole(AudioCueId.regularBeat);

      expect(theme.branding.themeId, 'memento_chrome');
      expect(theme.visual.colors.canvas,
          ThemeRegistry.resolve('memento_chrome').visual.colors.canvas);
    });

    test('resolveAll always yields four valid sounds', () {
      for (final broken in AudioCueId.values) {
        final resolved = AudioResolver.resolveAll(_themeWithBrokenRole(broken));
        expect(resolved, hasLength(4));
        expect(resolved.values.every((s) => s.isValid), isTrue);
      }
    });

    test('resolution never throws, whatever the configuration', () {
      for (final broken in AudioCueId.values) {
        expect(
          () => AudioResolver.resolveAll(_themeWithBrokenRole(broken)),
          returnsNormally,
        );
      }
    });
  });

  group('wire contract', () {
    test('a synth sound round trips exactly', () {
      const original = SynthSound(
        frequencyHz: 660,
        durationMs: 90,
        secondFrequencyHz: 990,
        gapMs: 40,
        gain: 0.75,
        decay: 12,
        character: SynthCharacter.metallic,
      );

      final restored = SoundSource.fromWire(original.toWire());

      expect(restored, original);
    });

    test('an asset sound round trips exactly', () {
      const original = AssetSound('assets/themes/studio_dark/audio/click.wav');
      expect(SoundSource.fromWire(original.toWire()), original);
    });

    test('every shipped sound round trips', () {
      for (final theme in ThemeRegistry.all) {
        for (final cue in AudioCueId.values) {
          final source = theme.audio.sourceFor(cue);
          expect(
            SoundSource.fromWire(source.toWire()),
            source,
            reason: '${theme.id}/$cue does not survive the channel',
          );
        }
      }
    });

    test('the wire form uses only codec-native types', () {
      // StandardMessageCodec transmits String, num, bool, List and Map. Any
      // other type would fail at the platform boundary rather than in a test.
      for (final theme in ThemeRegistry.all) {
        for (final value in AudioResolver.toWire(theme).values) {
          expect(value, isA<Map<String, Object?>>());
          for (final field in (value! as Map<String, Object?>).values) {
            expect(
              field == null ||
                  field is String ||
                  field is num ||
                  field is bool,
              isTrue,
              reason: '$field is not transmissible over a MethodChannel',
            );
          }
        }
      }
    });

    test('malformed wire payloads decode to null rather than throwing', () {
      expect(SoundSource.fromWire(null), isNull);
      expect(SoundSource.fromWire({}), isNull);
      expect(SoundSource.fromWire({'type': 'nonsense'}), isNull);
      expect(SoundSource.fromWire({'type': 'synth'}), isNull);
      expect(SoundSource.fromWire({'type': 'asset'}), isNull);
      expect(
        SoundSource.fromWire({'type': 'synth', 'frequencyHz': 0, 'durationMs': 0}),
        isNull,
      );
    });

    test('an unknown character decodes to a safe default', () {
      final restored = SoundSource.fromWire({
        'type': 'synth',
        'frequencyHz': 880.0,
        'durationMs': 20,
        'character': 'not_a_character',
      });

      expect(restored, isA<SynthSound>());
      expect((restored! as SynthSound).character, SynthCharacter.percussive);
    });
  });

  group('the audio profile carries no implementation detail', () {
    test('no wire field names an Android concept', () {
      const forbidden = [
        'sampleRate',
        'bufferSize',
        'channels',
        'pcm',
        'audioTrack',
        'threadPriority',
        'audioAttributes',
        'foregroundService',
      ];

      for (final theme in ThemeRegistry.all) {
        for (final cue in AudioCueId.values) {
          final keys = theme.audio.sourceFor(cue).toWire().keys;
          for (final key in keys) {
            expect(
              forbidden.contains(key),
              isFalse,
              reason: '$key is an implementation detail, not configuration',
            );
          }
        }
      }
    });
  });
}

/// Stage 5 correction: an asset sound is well-formed but unrenderable, so it
/// must fall back rather than decode successfully and play silence.
void _assetFallbackTests() {
  PracticeTheme themeWithAssetCue() {
    final base = ThemeRegistry.resolve('prism_echo');
    return PracticeTheme(
      brightness: base.brightness,
      branding: base.branding,
      visual: base.visual,
      audio: AudioProfile(
        regularBeat: base.audio.regularBeat,
        accentedBeat: base.audio.accentedBeat,
        exerciseTargetCue: const AssetSound('assets/themes/x/audio/cue.wav'),
        sectionTargetCue: base.audio.sectionTargetCue,
      ),
    );
  }

  group('unsupported asset sources', () {
    test('a well-formed asset is still not playable', () {
      const asset = AssetSound('assets/themes/x/audio/cue.wav');

      expect(asset.isValid, isTrue, reason: 'the path is well-formed');
      expect(
        AudioResolver.isPlayable(asset),
        isFalse,
        reason: 'no renderer implements sample playback yet',
      );
    });

    test('an asset role falls back to Studio Dark instead of silence', () {
      final theme = themeWithAssetCue();

      expect(
        AudioResolver.usesFallback(theme, AudioCueId.exerciseTargetCue),
        isTrue,
      );
      expect(
        AudioResolver.resolve(theme, AudioCueId.exerciseTargetCue),
        buildStudioDark().audio.exerciseTargetCue,
      );
    });

    test('the resolved substitute is a renderable synth, not an asset', () {
      final resolved = AudioResolver.resolve(
        themeWithAssetCue(),
        AudioCueId.exerciseTargetCue,
      );

      expect(resolved, isA<SynthSound>());
      expect(AudioResolver.isPlayable(resolved), isTrue);
    });

    test('the other roles keep the theme identity', () {
      final theme = themeWithAssetCue();
      final original = ThemeRegistry.resolve('prism_echo').audio;

      for (final cue in AudioCueId.values) {
        if (cue == AudioCueId.exerciseTargetCue) continue;
        expect(AudioResolver.resolve(theme, cue), original.sourceFor(cue));
      }
    });

    test('resolveAll yields only playable sounds', () {
      final resolved = AudioResolver.resolveAll(themeWithAssetCue());

      expect(resolved, hasLength(4));
      expect(resolved.values.every(AudioResolver.isPlayable), isTrue);
      expect(resolved.values.whereType<AssetSound>(), isEmpty);
    });
  });
}
