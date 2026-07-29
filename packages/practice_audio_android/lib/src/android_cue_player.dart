import 'package:practice_audio_api/practice_audio_api.dart';

import 'audio_channel.dart';

/// Android [PracticeCuePlayer].
///
/// Cues are mixed into the metronome's own output path by the engine, which is
/// what keeps a cue from disturbing beat timing. Nothing here stops, restarts,
/// flushes, or resynchronises the metronome — there is deliberately no way to
/// ask it to.
class AndroidCuePlayer implements PracticeCuePlayer {
  const AndroidCuePlayer([this._channel = const AudioChannel()]);

  final AudioChannel _channel;

  @override
  Future<void> play(AudioCueId cue, SoundSource sound) async {
    if (!sound.isValid) {
      throw AudioException(
        AudioFailure.invalidConfiguration,
        'Invalid sound for ${cue.name}: $sound',
      );
    }
    await _channel.invoke<void>('playCue', {
      'cue': cue.name,
      'sound': sound.toWire(),
    });
  }

  @override
  Future<void> preload(Map<AudioCueId, SoundSource> sounds) async {
    final valid = <String, Object?>{};
    for (final entry in sounds.entries) {
      if (entry.value.isValid) valid[entry.key.name] = entry.value.toWire();
    }
    if (valid.isEmpty) return;
    await _channel.invoke<void>('preloadCues', {'sounds': valid});
  }
}
