import 'accent_pattern.dart';
import 'sound_source.dart';

/// Everything the engine needs to run a metronome.
///
/// Carries no platform types: no sample rate, buffer size, channel count, or
/// stream configuration. Those are the implementation's business.
class MetronomeSpec {
  const MetronomeSpec({
    required this.bpm,
    required this.accentPattern,
    required this.regularBeat,
    required this.accentedBeat,
  });

  /// Beats per minute. The engine derives frame spacing from this.
  final int bpm;

  /// Which beats are accented. The engine plays what this says.
  final AccentPattern accentPattern;

  final SoundSource regularBeat;
  final SoundSource accentedBeat;

  static const int minBpm = 20;
  static const int maxBpm = 400;

  bool get isValid =>
      bpm >= minBpm &&
      bpm <= maxBpm &&
      accentPattern.isValid &&
      regularBeat.isValid &&
      accentedBeat.isValid;

  MetronomeSpec copyWith({
    int? bpm,
    AccentPattern? accentPattern,
    SoundSource? regularBeat,
    SoundSource? accentedBeat,
  }) {
    return MetronomeSpec(
      bpm: bpm ?? this.bpm,
      accentPattern: accentPattern ?? this.accentPattern,
      regularBeat: regularBeat ?? this.regularBeat,
      accentedBeat: accentedBeat ?? this.accentedBeat,
    );
  }

  Map<String, Object?> toWire() => {
        'bpm': bpm,
        'accentPattern': accentPattern.toWire(),
        'regularBeat': regularBeat.toWire(),
        'accentedBeat': accentedBeat.toWire(),
      };

  @override
  bool operator ==(Object other) =>
      other is MetronomeSpec &&
      other.bpm == bpm &&
      other.accentPattern == accentPattern &&
      other.regularBeat == regularBeat &&
      other.accentedBeat == accentedBeat;

  @override
  int get hashCode =>
      Object.hash(bpm, accentPattern, regularBeat, accentedBeat);

  @override
  String toString() => 'MetronomeSpec($bpm BPM, $accentPattern)';
}
