import 'package:flutter/services.dart';

/// Keeps the display awake while practice is running.
///
/// A boundary rather than a scattering of platform calls: only the practice
/// screen acquires it, only it releases it, and tests substitute a fake. This
/// is **display behaviour only** — it never touches timers or audio, both of
/// which already survive the screen going off.
abstract interface class ScreenWakeService {
  /// Requests that the display stay on. Safe to call when already held.
  Future<void> acquire();

  /// Releases the request. Safe to call when nothing is held.
  Future<void> release();
}

/// Android implementation, backed by `FLAG_KEEP_SCREEN_ON` on the activity
/// window.
///
/// A window flag rather than a wake lock: it needs no permission, and Android
/// clears it automatically if the app is killed or backgrounded, so a crash
/// can never leave a user's screen pinned on.
class PlatformScreenWake implements ScreenWakeService {
  PlatformScreenWake([this._channel = _defaultChannel]);

  static const MethodChannel _defaultChannel =
      MethodChannel('io.github.samdozer.guitarpractice/screen');

  final MethodChannel _channel;
  bool _platformAvailable = true;

  @override
  Future<void> acquire() => _set(true);

  @override
  Future<void> release() => _set(false);

  Future<void> _set(bool keepAwake) async {
    if (!_platformAvailable) return;
    try {
      await _channel.invokeMethod<void>('keepAwake', keepAwake);
    } on Object {
      // A host without the channel simply does not keep the screen awake.
      // Practice must continue regardless: this is a comfort, not a timer.
      _platformAvailable = false;
    }
  }
}

/// Used where there is no display to keep awake.
class NoopScreenWake implements ScreenWakeService {
  const NoopScreenWake();

  @override
  Future<void> acquire() async {}

  @override
  Future<void> release() async {}
}
