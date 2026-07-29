import 'package:flutter/services.dart';
import 'package:practice_core/practice_core.dart';

/// The device's monotonic clock, backed by `SystemClock.elapsedRealtimeNanos`.
///
/// That source is `CLOCK_BOOTTIME`: it **includes time the device spent
/// suspended**. Dart's `Stopwatch` is `CLOCK_MONOTONIC`, which stops during
/// suspend and would silently under-report a session left running with the
/// screen off — exactly the case a practice timer must get right.
///
/// Reads are correlated rather than awaited per frame: one platform call
/// establishes an offset, and the local stopwatch interpolates between
/// re-synchronisations. Every dispatch that persists a duration re-syncs, so
/// stored figures always come from the authoritative source.
class PlatformMonotonicClock implements MonotonicClock {
  PlatformMonotonicClock([this._channel = _defaultChannel]);

  static const MethodChannel _defaultChannel =
      MethodChannel('io.github.samdozer.guitarpractice/clock');

  final MethodChannel _channel;

  final Stopwatch _interpolator = Stopwatch();
  Duration? _platformAtSync;
  bool _platformAvailable = true;

  @override
  Future<Duration> elapsed() async {
    final platform = await _readPlatform();
    if (platform != null) {
      _platformAtSync = platform;
      _interpolator
        ..reset()
        ..start();
      return platform;
    }

    // No platform clock (a non-Android host, or the channel is unavailable).
    // Interpolating from the last known value is the best remaining option and
    // is still monotonic.
    if (!_interpolator.isRunning) _interpolator.start();
    return (_platformAtSync ?? Duration.zero) + _interpolator.elapsed;
  }

  Future<Duration?> _readPlatform() async {
    if (!_platformAvailable) return null;
    try {
      final nanos = await _channel.invokeMethod<int>('elapsedRealtimeNanos');
      if (nanos == null) return null;
      return Duration(microseconds: nanos ~/ 1000);
    } on Object {
      // Remember the failure so every subsequent read does not pay for it.
      _platformAvailable = false;
      return null;
    }
  }
}

/// Wall-clock time, for timestamps and dates only. Never for elapsed.
class SystemWallClock implements WallClock {
  const SystemWallClock();

  @override
  DateTime nowUtc() => DateTime.now().toUtc();

  @override
  int get timezoneOffsetMinutes => DateTime.now().timeZoneOffset.inMinutes;
}
