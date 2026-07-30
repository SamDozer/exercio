/// The tempo range the metronome accepts.
///
/// Lives here because the metronome's tempo is a persisted user setting and a
/// session value, both of which `practice_core` owns. `practice_audio_api`
/// declares the same range for the engine's own validation; `practice_core`
/// must never depend on the audio package, so the two are kept in step by a
/// test in the app, which depends on both.
abstract final class MetronomeBpm {
  static const int min = 20;
  static const int max = 400;

  /// A tempo almost everyone can practise something at.
  static const int defaultBpm = 120;

  /// Brings any value into range.
  ///
  /// Used on every edit and on every read of a stored value, so the metronome
  /// always has a valid BPM and no caller ever has to check for null.
  static int clamp(int bpm) => bpm < min
      ? min
      : bpm > max
          ? max
          : bpm;

  static bool isValid(int bpm) => bpm >= min && bpm <= max;
}
