import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_audio_android/practice_audio_android.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

const _regular = SynthSound(frequencyHz: 1000, durationMs: 18);
const _accent = SynthSound(frequencyHz: 1600, durationMs: 22);

MetronomeSpec _spec({int bpm = 120, AccentPattern? pattern}) => MetronomeSpec(
      bpm: bpm,
      accentPattern: pattern ?? AccentPattern.firstOfBar(4),
      regularBeat: _regular,
      accentedBeat: _accent,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('io.github.samdozer.practice_audio/engine');
  final calls = <MethodCall>[];
  Object? Function(MethodCall)? responder;

  setUp(() {
    calls.clear();
    responder = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return responder?.call(call);
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  group('metronome channel mapping', () {
    const controller = AndroidMetronomeController();

    test('start sends bpm, pattern and both beat sounds', () async {
      await controller.start(_spec(bpm: 132));

      expect(calls.single.method, 'start');
      final args = calls.single.arguments as Map<Object?, Object?>;
      expect(args['bpm'], 132);
      expect(args['accentPattern'], [1, 0, 0, 0]);
      expect(
        (args['regularBeat']! as Map)['frequencyHz'],
        1000.0,
      );
      expect((args['accentedBeat']! as Map)['frequencyHz'], 1600.0);
    });

    test('the notification words are asked for again on every start', () async {
      var language = 'English';
      final translated = AndroidMetronomeController(
        notificationWords: () => (
          title: language,
          playing: 'playing $language',
          stop: 'stop $language',
        ),
      );
      await translated.start(_spec());
      language = 'العربية';
      await translated.start(_spec());
      await controller.start(_spec());

      final sent = [
        for (final call in calls)
          (call.arguments as Map<Object?, Object?>)['notification'],
      ];
      expect(sent, [
        {
          'title': 'English',
          'playing': 'playing English',
          'stop': 'stop English',
        },
        {
          'title': 'العربية',
          'playing': 'playing العربية',
          'stop': 'stop العربية',
        },
        null,
      ]);
    });

    test('an arbitrary accent pattern crosses intact', () async {
      await controller.start(
        _spec(
          pattern: const AccentPattern([
            BeatAccent.accent,
            BeatAccent.regular,
            BeatAccent.accent,
            BeatAccent.regular,
            BeatAccent.regular,
          ]),
        ),
      );

      final args = calls.single.arguments as Map<Object?, Object?>;
      expect(args['accentPattern'], [1, 0, 1, 0, 0]);
    });

    test('an invalid spec never reaches the platform', () async {
      await expectLater(
        controller.start(_spec(pattern: const AccentPattern([]))),
        throwsA(isA<AudioException>().having(
          (e) => e.failure,
          'failure',
          AudioFailure.invalidConfiguration,
        )),
      );
      expect(calls, isEmpty, reason: 'validation happens before the channel');
    });

    test('stop sends stop', () async {
      await controller.stop();
      expect(calls.single.method, 'stop');
    });

    test('stop is safe to call repeatedly', () async {
      await controller.stop();
      await controller.stop();
      expect(calls.map((c) => c.method), ['stop', 'stop']);
    });

    test('setBpm sends only the tempo, not a fresh start', () async {
      await controller.setBpm(144);

      expect(calls.single.method, 'setBpm');
      expect((calls.single.arguments as Map)['bpm'], 144);
      expect(
        calls.where((c) => c.method == 'start'),
        isEmpty,
        reason: 'a tempo change must not create a second engine',
      );
    });

    test('an out-of-range BPM never reaches the platform', () async {
      await expectLater(controller.setBpm(2), throwsA(isA<AudioException>()));
      await expectLater(
          controller.setBpm(9999), throwsA(isA<AudioException>()));
      expect(calls, isEmpty);
    });

    test('setAccentPattern sends the pattern without restarting', () async {
      await controller.setAccentPattern(
        const AccentPattern([BeatAccent.accent, BeatAccent.regular]),
      );

      expect(calls.single.method, 'setAccentPattern');
      expect((calls.single.arguments as Map)['accentPattern'], [1, 0]);
    });

    test('an empty accent pattern never reaches the platform', () async {
      await expectLater(
        controller.setAccentPattern(const AccentPattern([])),
        throwsA(isA<AudioException>()),
      );
      expect(calls, isEmpty);
    });

    test('status maps the native payload into diagnostics', () async {
      responder = (_) => {
            'isRunning': true,
            'bpm': 120,
            'beatCount': 240,
            'sampleRate': 48000,
            'bufferFrames': 3840,
            'underrunCount': 3,
          };

      final status = await controller.status();

      expect(status.isRunning, isTrue);
      expect(status.beatCount, 240);
      expect(status.underrunCount, 3);
      expect(status.framesPerBeat, 24000);
    });

    test('a null status payload reads as stopped', () async {
      responder = (_) => null;
      expect(await controller.status(), const MetronomeStatus.stopped());
    });
  });

  group('cue channel mapping', () {
    const player = AndroidCuePlayer();

    for (final cue in AudioCueId.values) {
      test('plays ${cue.name}', () async {
        await player.play(cue, _regular);

        expect(calls.single.method, 'playCue');
        final args = calls.single.arguments as Map<Object?, Object?>;
        expect(args['cue'], cue.name);
        expect((args['sound']! as Map)['type'], 'synth');
      });
    }

    test('a cue never sends a metronome command', () async {
      await player.play(AudioCueId.sectionTargetCue, _regular);

      // Playing a cue must not stop, restart, flush or resynchronise the
      // metronome — there is deliberately no way to ask it to.
      expect(calls.map((c) => c.method), ['playCue']);
      expect(
        calls.where((c) => const {
              'start',
              'stop',
              'setBpm',
              'setAccentPattern',
            }.contains(c.method)),
        isEmpty,
      );
    });

    test('an invalid sound never reaches the platform', () async {
      await expectLater(
        player.play(
          AudioCueId.exerciseTargetCue,
          const SynthSound(frequencyHz: 0, durationMs: 0),
        ),
        throwsA(isA<AudioException>()),
      );
      expect(calls, isEmpty);
    });

    test('preload sends every valid sound', () async {
      await player.preload({
        AudioCueId.exerciseTargetCue: _regular,
        AudioCueId.sectionTargetCue: _accent,
      });

      final args = calls.single.arguments as Map<Object?, Object?>;
      final sounds = args['sounds']! as Map<Object?, Object?>;
      expect(
          sounds.keys, containsAll(['exerciseTargetCue', 'sectionTargetCue']));
    });

    test('preload skips invalid sounds rather than failing wholesale',
        () async {
      await player.preload({
        AudioCueId.exerciseTargetCue: _regular,
        AudioCueId.sectionTargetCue:
            const SynthSound(frequencyHz: 0, durationMs: 0),
      });

      final sounds =
          (calls.single.arguments as Map)['sounds']! as Map<Object?, Object?>;
      expect(sounds.keys, ['exerciseTargetCue']);
    });

    test('preloading nothing valid sends no call at all', () async {
      await player.preload({
        AudioCueId.sectionTargetCue:
            const SynthSound(frequencyHz: 0, durationMs: 0),
      });
      expect(calls, isEmpty);
    });
  });

  group('native error conversion', () {
    test('a platform exception becomes a semantic AudioException', () async {
      responder = (_) => throw PlatformException(
            code: 'engine_unavailable',
            message: 'AudioTrack could not be opened',
          );

      await expectLater(
        const AndroidMetronomeController().stop(),
        throwsA(
          isA<AudioException>()
              .having(
                  (e) => e.failure, 'failure', AudioFailure.engineUnavailable)
              .having((e) => e.code, 'code', 'engine_unavailable')
              .having(
                (e) => e.message,
                'message',
                'AudioTrack could not be opened',
              ),
        ),
      );
    });

    test('an invalid-configuration code maps through', () async {
      responder = (_) => throw PlatformException(
          code: 'invalid_configuration', message: 'bad');

      await expectLater(
        const AndroidMetronomeController().stop(),
        throwsA(isA<AudioException>().having(
          (e) => e.failure,
          'failure',
          AudioFailure.invalidConfiguration,
        )),
      );
    });

    test('an unrecognised code degrades to unknown, not a crash', () async {
      responder = (_) => throw PlatformException(code: 'kaboom');

      await expectLater(
        const AndroidMetronomeController().stop(),
        throwsA(isA<AudioException>()
            .having((e) => e.failure, 'failure', AudioFailure.unknown)),
      );
    });

    test('no PlatformException ever escapes the API', () async {
      responder = (_) => throw PlatformException(code: 'engine_unavailable');

      try {
        await const AndroidMetronomeController().status();
        fail('should have thrown');
      } on Object catch (error) {
        expect(error, isNot(isA<PlatformException>()));
        expect(error, isA<AudioException>());
      }
    });
  });

  group('unsupported asset sources', () {
    const asset = AssetSound('assets/themes/x/audio/cue.wav');

    test('a cue with an asset sound never reaches the platform', () async {
      await expectLater(
        const AndroidCuePlayer().play(AudioCueId.sectionTargetCue, asset),
        throwsA(isA<AudioException>().having(
          (e) => e.message,
          'message',
          contains('Asset playback is not implemented'),
        )),
      );
      expect(calls, isEmpty, reason: 'silence would be worse than an error');
    });

    test('supports() rejects an asset but accepts a synth', () {
      expect(AndroidCuePlayer.supports(asset), isFalse);
      expect(AndroidCuePlayer.supports(_regular), isTrue);
    });

    test('preload skips asset sounds', () async {
      await const AndroidCuePlayer().preload({
        AudioCueId.exerciseTargetCue: _regular,
        AudioCueId.sectionTargetCue: asset,
      });

      final sounds =
          (calls.single.arguments as Map)['sounds']! as Map<Object?, Object?>;
      expect(sounds.keys, ['exerciseTargetCue']);
    });

    test('an asset beat is rejected before starting the metronome', () async {
      await expectLater(
        const AndroidMetronomeController().start(
          MetronomeSpec(
            bpm: 120,
            accentPattern: AccentPattern.firstOfBar(4),
            regularBeat: asset,
            accentedBeat: _accent,
          ),
        ),
        throwsA(isA<AudioException>()),
      );
      expect(calls, isEmpty);
    });
  });
}
