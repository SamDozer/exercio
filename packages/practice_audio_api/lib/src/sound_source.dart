/// Where a sound comes from.
///
/// Pure data. No playback logic lives here, and none may be added: the audio
/// implementation consumes these values, it is not described by them. A theme
/// supplies one of these per [AudioCueId], which is how the theme decides how
/// practice sounds without any widget or domain type knowing about audio.
sealed class SoundSource {
  const SoundSource();
}

/// A bundled audio file.
final class AssetSound extends SoundSource {
  const AssetSound(this.assetPath);

  final String assetPath;

  @override
  bool operator ==(Object other) =>
      other is AssetSound && other.assetPath == assetPath;

  @override
  int get hashCode => assetPath.hashCode;

  @override
  String toString() => 'AssetSound($assetPath)';
}

/// A tone synthesised at playback time.
///
/// Deliberately expressive enough to describe an interface sound without
/// shipping audio files. The engine renders it; the theme merely names it.
final class SynthSound extends SoundSource {
  const SynthSound({
    required this.frequencyHz,
    required this.durationMs,
    this.secondFrequencyHz,
    this.gapMs = 0,
    this.gain = 0.8,
    this.decay = 45.0,
    this.character = SynthCharacter.percussive,
  });

  /// Starting frequency.
  final double frequencyHz;

  /// Total sounding time of a single tone segment.
  final int durationMs;

  /// When set, the sound is two-part: a second segment at this frequency.
  /// Rising, falling, or repeated pitches all fall out of this one field.
  final double? secondFrequencyHz;

  /// Silence between the two segments. Zero makes them continuous.
  final int gapMs;

  final double gain;

  /// Exponential decay rate. Higher is sharper and more percussive.
  final double decay;

  final SynthCharacter character;

  bool get isTwoPart => secondFrequencyHz != null;

  @override
  bool operator ==(Object other) =>
      other is SynthSound &&
      other.frequencyHz == frequencyHz &&
      other.durationMs == durationMs &&
      other.secondFrequencyHz == secondFrequencyHz &&
      other.gapMs == gapMs &&
      other.gain == gain &&
      other.decay == decay &&
      other.character == character;

  @override
  int get hashCode => Object.hash(
        frequencyHz,
        durationMs,
        secondFrequencyHz,
        gapMs,
        gain,
        decay,
        character,
      );

  @override
  String toString() => 'SynthSound(${frequencyHz}Hz, ${durationMs}ms, '
      '${character.name}${isTwoPart ? ' -> ${secondFrequencyHz}Hz' : ''})';
}

/// Broad timbre families the engine can render.
enum SynthCharacter {
  /// Short, sharp, click-like.
  percussive,

  /// Softer attack, longer body.
  soft,

  /// Bright, hard-edged, electronic.
  electric,

  /// Bright with metallic overtones.
  metallic,

  /// Warm and woody.
  warm,

  /// Square-ish retro digital.
  digital,
}
