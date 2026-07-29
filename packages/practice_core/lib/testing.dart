/// Test doubles for consumers of `practice_core`.
///
/// Kept out of the main barrel so production code cannot import them by
/// accident.
library;

import 'src/common/clocks.dart';

export 'src/common/clocks.dart';

/// A manually advanced [MonotonicClock]. No test ever sleeps.
class FakeMonotonicClock implements MonotonicClock {
  Duration _elapsed = Duration.zero;

  @override
  Future<Duration> elapsed() async => _elapsed;

  /// Current value without awaiting, for arranging test state.
  Duration get current => _elapsed;

  /// Advances the clock. Rejects negative deltas: a monotonic clock that can go
  /// backwards is not monotonic, and a fake that allows it would let tests pass
  /// against impossible timelines.
  void advance(Duration delta) {
    if (delta.isNegative) {
      throw ArgumentError.value(
        delta,
        'delta',
        'A monotonic clock cannot go backwards',
      );
    }
    _elapsed += delta;
  }
}

/// A [WallClock] fixed at a chosen instant.
class FakeWallClock implements WallClock {
  FakeWallClock(this._now, {int timezoneOffsetMinutes = 0})
      : _offset = timezoneOffsetMinutes;

  DateTime _now;
  final int _offset;

  @override
  DateTime nowUtc() => _now;

  @override
  int get timezoneOffsetMinutes => _offset;

  set now(DateTime value) => _now = value;
}
