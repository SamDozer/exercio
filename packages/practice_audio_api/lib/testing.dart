/// Test doubles for consumers of `practice_audio_api`.
///
/// Kept out of the main barrel so production code cannot import them by
/// accident. Everything here is in-memory: no audio hardware, no platform
/// channel, no Flutter binding.
library;

import 'practice_audio_api.dart';

export 'practice_audio_api.dart';

/// Records every call instead of making sound.
///
/// Models the real engine's contract closely enough to be worth testing
/// against: reconfiguring while running does not restart the beat phase, and
/// stop is idempotent.
class FakeMetronomeController implements MetronomeController {
  final List<String> calls = <String>[];

  MetronomeSpec? _spec;
  bool _running = false;
  int _beatCount = 0;
  int _startCount = 0;

  /// How many times a fresh engine was started. Reconfiguring a running engine
  /// must not increment this.
  int get startCount => _startCount;

  MetronomeSpec? get spec => _spec;
  bool get isRunning => _running;

  /// The tempo the engine is currently running at.
  int get bpm => _spec?.bpm ?? 0;

  /// How many tempo updates reached the engine.
  ///
  /// Lets a test prove a slider drag is coalesced rather than flooding the
  /// platform channel with one call per frame.
  int get setBpmCount => calls.where((c) => c.startsWith('setBpm(')).length;

  /// Simulates the engine advancing, so tests can inspect accent placement.
  void advanceBeats(int count) {
    if (!_running) return;
    _beatCount += count;
  }

  /// The accents the current pattern would produce for the next [count] beats.
  List<BeatAccent> projectAccents(int count) {
    final pattern = _spec?.accentPattern;
    if (pattern == null) return const [];
    return [for (var i = 0; i < count; i++) pattern.accentAt(i)];
  }

  @override
  Future<void> start(MetronomeSpec spec) async {
    calls.add('start(${spec.bpm})');
    if (!spec.isValid) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'Invalid metronome specification',
      );
    }
    if (!_running) {
      _startCount++;
      _beatCount = 0;
    }
    _spec = spec;
    _running = true;
  }

  @override
  Future<void> stop() async {
    calls.add('stop');
    _running = false;
    _spec = null;
    _beatCount = 0;
  }

  @override
  Future<void> setBpm(int bpm) async {
    calls.add('setBpm($bpm)');
    if (bpm < MetronomeSpec.minBpm || bpm > MetronomeSpec.maxBpm) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'BPM out of range',
      );
    }
    _spec = _spec?.copyWith(bpm: bpm);
  }

  @override
  Future<void> setAccentPattern(AccentPattern pattern) async {
    calls.add('setAccentPattern(${pattern.toWire()})');
    if (!pattern.isValid) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'Empty accent pattern',
      );
    }
    _spec = _spec?.copyWith(accentPattern: pattern);
  }

  @override
  Future<MetronomeStatus> status() async => MetronomeStatus(
        isRunning: _running,
        bpm: _spec?.bpm ?? 0,
        beatCount: _beatCount,
        sampleRate: _running ? 48000 : 0,
        bufferFrames: _running ? 3840 : 0,
        underrunCount: 0,
      );
}

/// Records cue playback instead of making sound.
class FakeCuePlayer implements PracticeCuePlayer {
  final List<({AudioCueId cue, SoundSource sound})> played = [];
  final List<Map<AudioCueId, SoundSource>> preloads = [];

  List<AudioCueId> get playedCues => played.map((e) => e.cue).toList();

  void clear() {
    played.clear();
    preloads.clear();
  }

  @override
  Future<void> play(AudioCueId cue, SoundSource sound) async {
    if (!sound.isValid) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'Invalid sound source',
      );
    }
    played.add((cue: cue, sound: sound));
  }

  @override
  Future<void> preload(Map<AudioCueId, SoundSource> sounds) async {
    preloads.add(Map.of(sounds));
  }
}
