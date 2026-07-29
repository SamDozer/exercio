/// Where a sound comes from.
///
/// Pure semantic configuration. It deliberately carries **no** Android
/// implementation detail: no PCM format, sample rate, buffer size, channel
/// count, thread priority, `AudioAttributes`, or service concern. Those belong
/// to the implementation layer, which consumes these values.
///
/// A theme supplies one per [AudioCueId], which is how a theme decides how
/// practice sounds without any widget or domain type knowing about audio.
sealed class SoundSource {
  const SoundSource();

  /// Whether this describes a playable sound.
  ///
  /// A malformed source must never make the metronome unusable, so callers
  /// check this and fall back rather than attempting playback.
  bool get isValid;

  /// Deterministic representation for the Dart → MethodChannel → Kotlin
  /// boundary.
  ///
  /// Uses only types Flutter's `StandardMessageCodec` transmits natively:
  /// `String`, `int`, `double`, `bool`, `List`, `Map`. The `type` key is the
  /// discriminator the Kotlin side switches on.
  Map<String, Object?> toWire();

  /// Rebuilds a source from its wire form.
  ///
  /// Returns null for anything unrecognised or malformed rather than throwing:
  /// a bad payload should degrade to the fallback sound, not crash playback.
  static SoundSource? fromWire(Map<String, Object?>? wire) {
    if (wire == null) return null;
    return switch (wire['type']) {
      'asset' => AssetSound._fromWire(wire),
      'synth' => SynthSound._fromWire(wire),
      _ => null,
    };
  }
}

/// A bundled audio file.
final class AssetSound extends SoundSource {
  const AssetSound(this.assetPath);

  static AssetSound? _fromWire(Map<String, Object?> wire) {
    final path = wire['assetPath'];
    if (path is! String || path.trim().isEmpty) return null;
    return AssetSound(path);
  }

  final String assetPath;

  @override
  bool get isValid => assetPath.trim().isNotEmpty;

  @override
  Map<String, Object?> toWire() => {
        'type': 'asset',
        'assetPath': assetPath,
      };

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
/// Expressive enough to describe an interface sound without shipping audio
/// files. The engine renders it; the theme merely names it.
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

  static SynthSound? _fromWire(Map<String, Object?> wire) {
    final frequency = (wire['frequencyHz'] as num?)?.toDouble();
    final duration = (wire['durationMs'] as num?)?.toInt();
    if (frequency == null || duration == null) return null;

    final characterName = wire['character'];
    final character = SynthCharacter.values.where(
      (value) => value.name == characterName,
    );

    final sound = SynthSound(
      frequencyHz: frequency,
      durationMs: duration,
      secondFrequencyHz: (wire['secondFrequencyHz'] as num?)?.toDouble(),
      gapMs: (wire['gapMs'] as num?)?.toInt() ?? 0,
      gain: (wire['gain'] as num?)?.toDouble() ?? 0.8,
      decay: (wire['decay'] as num?)?.toDouble() ?? 45.0,
      character: character.isEmpty
          ? SynthCharacter.percussive
          : character.first,
    );
    return sound.isValid ? sound : null;
  }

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
  bool get isValid =>
      frequencyHz > 0 &&
      frequencyHz < 20000 &&
      durationMs > 0 &&
      gain > 0 &&
      gapMs >= 0 &&
      (secondFrequencyHz == null ||
          (secondFrequencyHz! > 0 && secondFrequencyHz! < 20000));

  @override
  Map<String, Object?> toWire() => {
        'type': 'synth',
        'frequencyHz': frequencyHz,
        'durationMs': durationMs,
        'secondFrequencyHz': secondFrequencyHz,
        'gapMs': gapMs,
        'gain': gain,
        'decay': decay,
        'character': character.name,
      };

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
///
/// Semantic, not technical: the engine decides how to realise each one.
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
