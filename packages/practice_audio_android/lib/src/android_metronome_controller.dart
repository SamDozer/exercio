import 'package:practice_audio_api/practice_audio_api.dart';

import 'audio_channel.dart';

/// The words of the notification shown while the metronome plays.
typedef MetronomeNotificationWords = ({
  String title,
  String playing,
  String stop,
});

/// Android [MetronomeController], backed by a sample-scheduled AudioTrack
/// running inside a foreground service.
///
/// This class only marshals intent across the channel. All timing lives in
/// Kotlin, because a Dart timer cannot survive backgrounding and would drift
/// under load.
class AndroidMetronomeController implements MetronomeController {
  const AndroidMetronomeController({
    MetronomeNotificationWords Function()? notificationWords,
    AudioChannel channel = const AudioChannel(),
  })  : _words = notificationWords,
        _channel = channel;

  final AudioChannel _channel;

  /// Asked on every start, so a changed language is picked up. English when
  /// absent.
  final MetronomeNotificationWords Function()? _words;

  @override
  Future<void> start(MetronomeSpec spec) async {
    // Validate before crossing the boundary: a clear Dart-side error beats a
    // platform exception raised deep in the engine.
    if (!spec.isValid) {
      throw AudioException(
        AudioFailure.invalidConfiguration,
        'Invalid metronome specification: $spec',
      );
    }
    // Sample playback is unimplemented, so an asset beat would be silent.
    // Fail loudly rather than run a metronome nobody can hear.
    if (spec.regularBeat is AssetSound || spec.accentedBeat is AssetSound) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'Asset playback is not implemented; beats need a renderable sound',
      );
    }
    final words = _words?.call();
    await _channel.invoke<void>('start', {
      ...spec.toWire(),
      if (words != null)
        'notification': {
          'title': words.title,
          'playing': words.playing,
          'stop': words.stop,
        },
    });
  }

  @override
  Future<void> stop() => _channel.invoke<void>('stop');

  @override
  Future<void> setBpm(int bpm) async {
    if (bpm < MetronomeSpec.minBpm || bpm > MetronomeSpec.maxBpm) {
      throw AudioException(
        AudioFailure.invalidConfiguration,
        'BPM $bpm outside ${MetronomeSpec.minBpm}-${MetronomeSpec.maxBpm}',
      );
    }
    await _channel.invoke<void>('setBpm', {'bpm': bpm});
  }

  @override
  Future<void> setAccentPattern(AccentPattern pattern) async {
    if (!pattern.isValid) {
      throw const AudioException(
        AudioFailure.invalidConfiguration,
        'Accent pattern must contain at least one beat',
      );
    }
    await _channel.invoke<void>('setAccentPattern', {
      'accentPattern': pattern.toWire(),
    });
  }

  @override
  Future<MetronomeStatus> status() async =>
      MetronomeStatus.fromWire(await _channel.invokeMap('status'));
}
