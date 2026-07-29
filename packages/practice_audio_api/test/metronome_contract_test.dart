import 'package:practice_audio_api/testing.dart';
import 'package:test/test.dart';

const _regular = SynthSound(frequencyHz: 1000, durationMs: 18);
const _accent = SynthSound(frequencyHz: 1600, durationMs: 22);

MetronomeSpec spec({int bpm = 120, AccentPattern? pattern}) => MetronomeSpec(
      bpm: bpm,
      accentPattern: pattern ?? AccentPattern.firstOfBar(4),
      regularBeat: _regular,
      accentedBeat: _accent,
    );

void main() {
  group('MetronomeSpec', () {
    test('is valid with a sane configuration', () {
      expect(spec().isValid, isTrue);
    });

    test('rejects an out-of-range tempo', () {
      expect(spec(bpm: 5).isValid, isFalse);
      expect(spec(bpm: 900).isValid, isFalse);
    });

    test('rejects an empty accent pattern', () {
      expect(spec(pattern: const AccentPattern([])).isValid, isFalse);
    });

    test('rejects an invalid beat sound', () {
      const bad = MetronomeSpec(
        bpm: 120,
        accentPattern: AccentPattern([BeatAccent.accent]),
        regularBeat: SynthSound(frequencyHz: 0, durationMs: 0),
        accentedBeat: _accent,
      );
      expect(bad.isValid, isFalse);
    });

    test('wire form carries the pattern as ints', () {
      final wire = spec().toWire();
      expect(wire['bpm'], 120);
      expect(wire['accentPattern'], [1, 0, 0, 0]);
      expect(wire['regularBeat'], isA<Map<String, Object?>>());
    });
  });

  group('MetronomeStatus', () {
    test('round trips through the wire', () {
      const status = MetronomeStatus(
        isRunning: true,
        bpm: 132,
        beatCount: 480,
        sampleRate: 48000,
        bufferFrames: 3840,
        underrunCount: 2,
      );
      expect(MetronomeStatus.fromWire(status.toWire()), status);
    });

    test('a null payload reads as stopped rather than throwing', () {
      expect(MetronomeStatus.fromWire(null), const MetronomeStatus.stopped());
    });

    test('a partial payload fills sane defaults', () {
      final status = MetronomeStatus.fromWire({'isRunning': true, 'bpm': 100});
      expect(status.isRunning, isTrue);
      expect(status.bpm, 100);
      expect(status.underrunCount, 0);
    });

    test('derives frames per beat', () {
      const status = MetronomeStatus(
        isRunning: true,
        bpm: 120,
        beatCount: 0,
        sampleRate: 48000,
        bufferFrames: 0,
        underrunCount: 0,
      );
      expect(status.framesPerBeat, 24000);
    });

    test('reports zero frames per beat when stopped', () {
      expect(const MetronomeStatus.stopped().framesPerBeat, 0);
    });
  });

  group('FakeMetronomeController', () {
    late FakeMetronomeController controller;

    setUp(() => controller = FakeMetronomeController());

    test('starts and reports running', () async {
      await controller.start(spec());

      expect(controller.isRunning, isTrue);
      expect((await controller.status()).bpm, 120);
      expect(controller.startCount, 1);
    });

    test('reconfiguring does not create a second engine', () async {
      await controller.start(spec(bpm: 120));
      await controller.start(spec(bpm: 160));

      expect(
        controller.startCount,
        1,
        reason: 'a running engine is reconfigured, not restarted',
      );
      expect((await controller.status()).bpm, 160);
    });

    test('a BPM update does not create a second engine', () async {
      await controller.start(spec(bpm: 120));
      await controller.setBpm(144);

      expect(controller.startCount, 1);
      expect((await controller.status()).bpm, 144);
    });

    test('rejects an out-of-range BPM', () async {
      await controller.start(spec());
      expect(
        () => controller.setBpm(5),
        throwsA(isA<AudioException>().having(
          (e) => e.failure,
          'failure',
          AudioFailure.invalidConfiguration,
        )),
      );
    });

    test('rejects an invalid specification', () {
      expect(
        () => controller.start(spec(pattern: const AccentPattern([]))),
        throwsA(isA<AudioException>()),
      );
    });

    test('stop is idempotent', () async {
      await controller.start(spec());
      await controller.stop();
      await controller.stop();
      await controller.stop();

      expect(controller.isRunning, isFalse);
      expect((await controller.status()).isRunning, isFalse);
    });

    test('accent pattern can change without restarting', () async {
      await controller.start(spec());
      await controller.setAccentPattern(
        const AccentPattern([BeatAccent.accent, BeatAccent.regular]),
      );

      expect(controller.startCount, 1);
      expect(controller.spec!.accentPattern.length, 2);
    });

    test('projects the accents the pattern would produce', () async {
      await controller.start(
        spec(
          pattern: const AccentPattern([
            BeatAccent.accent,
            BeatAccent.regular,
            BeatAccent.accent,
            BeatAccent.regular,
            BeatAccent.regular,
          ]),
        ),
      );

      expect(controller.projectAccents(7), [
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.regular,
        BeatAccent.accent,
        BeatAccent.regular,
      ]);
    });

    test('stopping clears the specification', () async {
      await controller.start(spec());
      await controller.stop();
      expect(controller.spec, isNull);
    });
  });

  group('FakeCuePlayer', () {
    test('records each of the four roles', () async {
      final player = FakeCuePlayer();
      for (final cue in AudioCueId.values) {
        await player.play(cue, _regular);
      }
      expect(player.playedCues, AudioCueId.values);
    });

    test('rejects an invalid sound', () {
      final player = FakeCuePlayer();
      expect(
        () => player.play(
          AudioCueId.sectionTargetCue,
          const SynthSound(frequencyHz: 0, durationMs: 0),
        ),
        throwsA(isA<AudioException>()),
      );
    });

    test('records preloads', () async {
      final player = FakeCuePlayer();
      await player.preload({AudioCueId.exerciseTargetCue: _regular});
      expect(player.preloads.single, hasLength(1));
    });
  });

  group('AudioException', () {
    test('maps platform codes onto semantic failures', () {
      expect(
        AudioException.failureFromCode('engine_unavailable'),
        AudioFailure.engineUnavailable,
      );
      expect(
        AudioException.failureFromCode('invalid_configuration'),
        AudioFailure.invalidConfiguration,
      );
      expect(
        AudioException.failureFromCode('invalid_state'),
        AudioFailure.invalidState,
      );
      expect(AudioException.failureFromCode('who_knows'), AudioFailure.unknown);
      expect(AudioException.failureFromCode(null), AudioFailure.unknown);
    });
  });
}
