/// Contracts for metronome playback and semantic practice cues.
///
/// Implementations live in platform packages such as `practice_audio_android`.
/// `practice_core` must never depend on this package — it emits semantic cues
/// which the app maps onto these contracts.
///
/// No Flutter or platform type appears anywhere in this library, so the engine
/// behind it is replaceable without touching a caller.
library;

export 'src/accent_pattern.dart';
export 'src/audio_cue_id.dart';
export 'src/audio_exception.dart';
export 'src/metronome_controller.dart';
export 'src/metronome_spec.dart';
export 'src/metronome_status.dart';
export 'src/practice_cue_player.dart';
export 'src/sound_source.dart';

/// Identifies this package.
const String practiceAudioApiPackageName = 'practice_audio_api';
