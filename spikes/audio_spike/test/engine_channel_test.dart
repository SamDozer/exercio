import 'package:audio_spike/engine_channel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Diagnostics', () {
    test('parses a full payload from the native side', () {
      final d = Diagnostics.fromMap(const {
        'running': true,
        'sampleRate': 48000,
        'bufferFrames': 3840,
        'bpm': 120,
        'beatsPerBar': 4,
        'beatCount': 1200,
        'driftMs': 3.5,
        'underrunCount': 0,
        'framesPerBeat': 24000,
      });

      expect(d.running, isTrue);
      expect(d.sampleRate, 48000);
      expect(d.bpm, 120);
      expect(d.beatCount, 1200);
      expect(d.driftMs, 3.5);
      expect(d.framesPerBeat, 24000);
    });

    test('survives a partial payload rather than throwing mid-measurement', () {
      final d = Diagnostics.fromMap(const {'running': true});

      expect(d.running, isTrue);
      expect(d.sampleRate, 0);
      expect(d.driftMs, 0);
    });

    test('normalises drift to a per-minute rate', () {
      // 1200 beats at 120 BPM is ten minutes of playing.
      final d = Diagnostics.fromMap(const {
        'bpm': 120,
        'beatCount': 1201,
        'driftMs': 20.0,
      });

      expect(d.driftMsPerMinute, closeTo(2.0, 0.001));
    });

    test('reports zero drift rate before any beats have elapsed', () {
      final d = Diagnostics.fromMap(const {'bpm': 120, 'beatCount': 0});
      expect(d.driftMsPerMinute, 0);
    });
  });

  group('SpikeSound', () {
    test('wire names match the Kotlin AudioEngine.Sound constants exactly', () {
      expect(
        SpikeSound.values.map((s) => s.wireName).toList(),
        ['REGULAR_BEAT', 'ACCENTED_BEAT', 'EXERCISE_CUE', 'SECTION_CUE'],
      );
    });

    test('the four identities stay semantically distinct', () {
      expect(SpikeSound.values.toSet(), hasLength(4));
      expect(
        SpikeSound.values.map((s) => s.wireName).toSet(),
        hasLength(4),
      );
    });
  });
}
