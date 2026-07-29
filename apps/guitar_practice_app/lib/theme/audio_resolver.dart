import 'package:practice_audio_api/practice_audio_api.dart';

import 'practice_theme.dart';
import 'themes/studio_dark.dart';

/// Resolves a theme's sound for one semantic role, with a safe fallback.
///
/// A malformed or missing audio source must never make the metronome unusable.
/// Fallback is applied **per role**, independently: one invalid sound in
/// Memento Chrome swaps only that sound for Studio Dark's equivalent. The
/// active visual theme is never replaced, and the other three roles keep the
/// theme's own identity.
abstract final class AudioResolver {
  /// Studio Dark is the fallback source because it is the safe default theme:
  /// neutral, functional sounds that suit any context.
  static final AudioProfile _fallbackProfile = buildStudioDark().audio;

  /// Whether a source can actually be played by the current renderer.
  ///
  /// Validity is not enough. [AssetSound] is well-formed but **no renderer
  /// implements sample playback yet**, so treating it as usable would produce
  /// silence with no fallback — worse than failing, because the user simply
  /// hears nothing. Until asset playback exists it is unsupported, and the
  /// per-role fallback substitutes a renderable sound.
  ///
  /// This lives here, in the composition root, because it is where platform
  /// capability meets theme data. Neither the API nor the themes need to know.
  static bool isPlayable(SoundSource source) =>
      source.isValid && source is! AssetSound;

  /// The sound to play for [cue] under [theme].
  ///
  /// Never throws and never returns an unplayable source.
  static SoundSource resolve(PracticeTheme theme, AudioCueId cue) {
    final candidate = theme.audio.byCueId[cue];
    if (candidate != null && isPlayable(candidate)) return candidate;
    return _fallbackFor(cue);
  }

  /// Whether [cue] under [theme] would fall back rather than use the theme's
  /// own sound. Useful for diagnostics and tests.
  static bool usesFallback(PracticeTheme theme, AudioCueId cue) {
    final candidate = theme.audio.byCueId[cue];
    return candidate == null || !isPlayable(candidate);
  }

  /// The complete role → sound mapping the app hands to the audio engine,
  /// with every invalid role already substituted.
  static Map<AudioCueId, SoundSource> resolveAll(PracticeTheme theme) => {
        for (final cue in AudioCueId.values) cue: resolve(theme, cue),
      };

  /// The wire payload for the whole profile, ready for the platform channel.
  static Map<String, Object?> toWire(PracticeTheme theme) => {
        for (final entry in resolveAll(theme).entries)
          entry.key.name: entry.value.toWire(),
      };

  static SoundSource _fallbackFor(AudioCueId cue) =>
      _fallbackProfile.byCueId[cue]!;
}
