import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:practice_core/practice_core.dart';

import '../theme/audio_resolver.dart';
import '../theme/practice_theme.dart';

/// Maps semantic practice cues onto playable audio, using the active theme.
///
/// This is the single point where the two worlds meet:
///
/// ```
/// PracticeCue                    (practice_core — what happened)
///   -> AudioCueId                (this mapping)
///   -> PracticeTheme.audio       (active theme's identity)
///   -> role-level fallback       (AudioResolver)
///   -> practice_audio_api        (contracts)
///   -> practice_audio_android    (AudioTrack)
/// ```
///
/// **No theme id ever crosses into the audio layer.** The engine receives
/// resolved sound configuration and nothing else, which is why Kotlin contains
/// no theme names and no theme-specific branches.
class PracticeAudioBinding {
  const PracticeAudioBinding({
    required MetronomeController metronome,
    required PracticeCuePlayer cuePlayer,
  })  : _metronome = metronome,
        _cuePlayer = cuePlayer;

  final MetronomeController _metronome;
  final PracticeCuePlayer _cuePlayer;

  /// The audio identity for a semantic practice cue.
  ///
  /// `exerciseTargetReached` means the active focus attempt reached its
  /// `focusTargetDuration` — not that a target BPM was reached. A future
  /// BPM cue would be a separate role rather than a second meaning here.
  static AudioCueId audioCueFor(PracticeCue cue) => switch (cue) {
        PracticeCue.sectionTargetReached => AudioCueId.sectionTargetCue,
        PracticeCue.exerciseTargetReached => AudioCueId.exerciseTargetCue,
      };

  /// Plays the cue using the active theme's sound for that role.
  ///
  /// Never disturbs the metronome: the engine mixes the cue into the same
  /// output path rather than restarting or resynchronising anything.
  Future<void> playCue(PracticeCue cue, PracticeTheme theme) {
    final audioCue = audioCueFor(cue);
    return _cuePlayer.play(audioCue, AudioResolver.resolve(theme, audioCue));
  }

  /// Builds a metronome specification from the active theme's beat sounds.
  ///
  /// The accent pattern is supplied by the caller, never derived from a bar
  /// length inside the engine.
  MetronomeSpec specFor({
    required PracticeTheme theme,
    required int bpm,
    required AccentPattern accentPattern,
  }) {
    return MetronomeSpec(
      bpm: bpm,
      accentPattern: accentPattern,
      regularBeat: AudioResolver.resolve(theme, AudioCueId.regularBeat),
      accentedBeat: AudioResolver.resolve(theme, AudioCueId.accentedBeat),
    );
  }

  Future<void> startMetronome({
    required PracticeTheme theme,
    required int bpm,
    required AccentPattern accentPattern,
  }) =>
      _metronome.start(
        specFor(theme: theme, bpm: bpm, accentPattern: accentPattern),
      );

  Future<void> stopMetronome() => _metronome.stop();

  Future<void> setBpm(int bpm) => _metronome.setBpm(bpm);

  Future<void> setAccentPattern(AccentPattern pattern) =>
      _metronome.setAccentPattern(pattern);

  Future<MetronomeStatus> metronomeStatus() => _metronome.status();

  /// Prepares the active theme's cue sounds so the first cue is not late.
  ///
  /// Called on theme change; cheap enough to call more often.
  Future<void> preloadCues(PracticeTheme theme) => _cuePlayer.preload({
        AudioCueId.exerciseTargetCue:
            AudioResolver.resolve(theme, AudioCueId.exerciseTargetCue),
        AudioCueId.sectionTargetCue:
            AudioResolver.resolve(theme, AudioCueId.sectionTargetCue),
      });
}
