/// What the engine reports about itself.
///
/// Platform-independent data only. No Android class is exposed here; the
/// implementation may use `AudioTrack` timestamps internally to compute these,
/// but the type never escapes.
///
/// **These are engine-side figures.** They describe what the engine wrote and
/// what the audio system reported, not what a microphone would measure at the
/// speaker. Speaker-level timing accuracy cannot be claimed from these alone.
class MetronomeStatus {
  const MetronomeStatus({
    required this.isRunning,
    required this.bpm,
    required this.beatCount,
    required this.sampleRate,
    required this.bufferFrames,
    required this.underrunCount,
  });

  const MetronomeStatus.stopped()
      : isRunning = false,
        bpm = 0,
        beatCount = 0,
        sampleRate = 0,
        bufferFrames = 0,
        underrunCount = 0;

  final bool isRunning;
  final int bpm;

  /// Beats scheduled since the engine started.
  final int beatCount;

  final int sampleRate;

  /// The output buffer size the engine settled on, in frames.
  final int bufferFrames;

  /// Buffer underruns reported by the audio system. Any non-zero value means
  /// the buffer is too small for the device under its current load.
  final int underrunCount;

  /// Frames between beats at the current tempo. Zero when stopped or unknown.
  int get framesPerBeat =>
      (bpm <= 0 || sampleRate <= 0) ? 0 : (sampleRate * 60 / bpm).round();

  factory MetronomeStatus.fromWire(Map<Object?, Object?>? wire) {
    if (wire == null) return const MetronomeStatus.stopped();
    int intOf(String key) => (wire[key] as num?)?.toInt() ?? 0;
    return MetronomeStatus(
      isRunning: wire['isRunning'] as bool? ?? false,
      bpm: intOf('bpm'),
      beatCount: intOf('beatCount'),
      sampleRate: intOf('sampleRate'),
      bufferFrames: intOf('bufferFrames'),
      underrunCount: intOf('underrunCount'),
    );
  }

  Map<String, Object?> toWire() => {
        'isRunning': isRunning,
        'bpm': bpm,
        'beatCount': beatCount,
        'sampleRate': sampleRate,
        'bufferFrames': bufferFrames,
        'underrunCount': underrunCount,
      };

  @override
  bool operator ==(Object other) =>
      other is MetronomeStatus &&
      other.isRunning == isRunning &&
      other.bpm == bpm &&
      other.beatCount == beatCount &&
      other.sampleRate == sampleRate &&
      other.bufferFrames == bufferFrames &&
      other.underrunCount == underrunCount;

  @override
  int get hashCode => Object.hash(
        isRunning,
        bpm,
        beatCount,
        sampleRate,
        bufferFrames,
        underrunCount,
      );

  @override
  String toString() => 'MetronomeStatus(${isRunning ? 'running' : 'stopped'}, '
      '$bpm BPM, beats=$beatCount, underruns=$underrunCount)';
}
