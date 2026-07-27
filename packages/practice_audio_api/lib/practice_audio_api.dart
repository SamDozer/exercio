/// Contracts for metronome playback and semantic practice cues.
///
/// Implementations live in platform packages such as `practice_audio_android`.
/// `practice_core` must never depend on this package — it emits semantic cues
/// which the app maps onto these contracts.
library;

/// Identifies this package. Placeholder until the contracts land in Stage 5.
const String practiceAudioApiPackageName = 'practice_audio_api';
