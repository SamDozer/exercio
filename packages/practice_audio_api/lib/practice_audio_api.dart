/// Contracts for metronome playback and semantic practice cues.
///
/// Implementations live in platform packages such as `practice_audio_android`.
/// `practice_core` must never depend on this package — it emits semantic cues
/// which the app maps onto these contracts.
library;

export 'src/audio_cue_id.dart';
export 'src/sound_source.dart';

/// Identifies this package.
const String practiceAudioApiPackageName = 'practice_audio_api';
