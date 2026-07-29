import 'audio_cue_id.dart';
import 'sound_source.dart';

/// Plays one-shot practice cues.
///
/// A cue **must not** disturb the metronome: no stop, restart, flush,
/// resynchronise, or beat-phase change. Implementations mix the cue into the
/// same output path rather than opening a competing stream.
abstract interface class PracticeCuePlayer {
  /// Plays [cue] using [sound].
  ///
  /// The sound is supplied per call rather than stored, because the active
  /// theme decides it and the theme can change between calls.
  Future<void> play(AudioCueId cue, SoundSource sound);

  /// Prepares sounds ahead of time so the first cue is not late.
  ///
  /// Optional: an implementation may render on demand instead.
  Future<void> preload(Map<AudioCueId, SoundSource> sounds);
}
