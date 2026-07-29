/// Android implementation of the `practice_audio_api` contracts.
///
/// A sample-scheduled AudioTrack inside a `mediaPlayback` foreground service.
/// AudioTrack is the **provisional** engine: it is isolated behind
/// `practice_audio_api` precisely so it can be replaced after physical device
/// validation without touching any caller.
library;

export 'src/android_cue_player.dart';
export 'src/android_metronome_controller.dart';
export 'src/audio_channel.dart';

/// Identifies this package.
const String practiceAudioAndroidPackageName = 'practice_audio_android';
