/// Why an audio operation failed.
///
/// Platform errors are converted into these, so callers never catch a
/// `PlatformException` and never learn which platform they are on.
enum AudioFailure {
  /// The output device could not be opened or configured.
  engineUnavailable,

  /// A specification or sound was rejected as invalid.
  invalidConfiguration,

  /// The operation is not valid in the engine's current state.
  invalidState,

  /// Anything else the platform reported.
  unknown,
}

/// A failure in the audio implementation.
class AudioException implements Exception {
  const AudioException(this.failure, this.message, {this.code});

  final AudioFailure failure;
  final String message;

  /// The platform's own error code, kept for diagnostics only. Callers should
  /// branch on [failure] rather than on this.
  final String? code;

  /// Maps a platform error code onto a semantic failure.
  static AudioFailure failureFromCode(String? code) => switch (code) {
        'engine_unavailable' => AudioFailure.engineUnavailable,
        'invalid_configuration' => AudioFailure.invalidConfiguration,
        'invalid_state' => AudioFailure.invalidState,
        _ => AudioFailure.unknown,
      };

  @override
  String toString() => 'AudioException(${failure.name}: $message)';
}
