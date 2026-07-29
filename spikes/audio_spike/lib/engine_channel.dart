import 'package:flutter/services.dart';

/// SPIKE ONLY. Thin wrapper over the MethodChannel to the native engine.
///
/// This is not the `practice_audio_api` contract and must not become it — S5
/// defines that properly. It exists so the harness UI stays readable.
class EngineChannel {
  static const MethodChannel _channel =
      MethodChannel('io.github.samdozer.audio_spike/engine');

  Future<void> start({required int bpm, required int beatsPerBar}) =>
      _channel.invokeMethod<void>('start', {
        'bpm': bpm,
        'beatsPerBar': beatsPerBar,
      });

  Future<void> stop() => _channel.invokeMethod<void>('stop');

  Future<void> setBpm(int bpm) =>
      _channel.invokeMethod<void>('setBpm', {'bpm': bpm});

  Future<void> setBeatsPerBar(int beatsPerBar) =>
      _channel.invokeMethod<void>('setBeatsPerBar', {
        'beatsPerBar': beatsPerBar,
      });

  Future<void> cue(SpikeSound sound) =>
      _channel.invokeMethod<void>('cue', {'sound': sound.wireName});

  Future<Diagnostics> diagnostics() async {
    final raw = await _channel.invokeMapMethod<String, Object?>('diagnostics');
    return Diagnostics.fromMap(raw ?? const {});
  }
}

/// Semantic sound identities.
///
/// [wireName] is stated explicitly rather than derived from the Dart name, so
/// renaming either side cannot silently break the channel.
enum SpikeSound {
  regularBeat('REGULAR_BEAT'),
  accentedBeat('ACCENTED_BEAT'),
  exerciseCue('EXERCISE_CUE'),
  sectionCue('SECTION_CUE');

  const SpikeSound(this.wireName);

  /// Must match the Kotlin `AudioEngine.Sound` constant exactly.
  final String wireName;
}

/// What the engine reports about itself. Everything measurable lives here.
class Diagnostics {
  const Diagnostics({
    required this.running,
    required this.sampleRate,
    required this.bufferFrames,
    required this.bpm,
    required this.beatsPerBar,
    required this.beatCount,
    required this.driftMs,
    required this.underrunCount,
    required this.framesPerBeat,
  });

  factory Diagnostics.fromMap(Map<String, Object?> map) => Diagnostics(
        running: map['running'] as bool? ?? false,
        sampleRate: (map['sampleRate'] as num?)?.toInt() ?? 0,
        bufferFrames: (map['bufferFrames'] as num?)?.toInt() ?? 0,
        bpm: (map['bpm'] as num?)?.toInt() ?? 0,
        beatsPerBar: (map['beatsPerBar'] as num?)?.toInt() ?? 0,
        beatCount: (map['beatCount'] as num?)?.toInt() ?? 0,
        driftMs: (map['driftMs'] as num?)?.toDouble() ?? 0,
        underrunCount: (map['underrunCount'] as num?)?.toInt() ?? 0,
        framesPerBeat: (map['framesPerBeat'] as num?)?.toInt() ?? 0,
      );

  static const empty = Diagnostics(
    running: false,
    sampleRate: 0,
    bufferFrames: 0,
    bpm: 0,
    beatsPerBar: 0,
    beatCount: 0,
    driftMs: 0,
    underrunCount: 0,
    framesPerBeat: 0,
  );

  final bool running;
  final int sampleRate;
  final int bufferFrames;
  final int bpm;
  final int beatsPerBar;
  final int beatCount;

  /// Divergence from the ideal beat grid since the first beat, in
  /// milliseconds. A constant output latency cancels out of this figure, so it
  /// measures drift rather than absolute latency.
  final double driftMs;

  final int underrunCount;
  final int framesPerBeat;

  /// Drift expressed per minute of playing, which is easier to reason about
  /// than a raw total during a ten-minute test.
  double get driftMsPerMinute {
    if (beatCount <= 1 || bpm <= 0) return 0;
    final minutesElapsed = (beatCount - 1) / bpm;
    if (minutesElapsed <= 0) return 0;
    return driftMs / minutesElapsed;
  }
}
