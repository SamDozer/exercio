/// Monotonic, non-decreasing elapsed time. The source of ALL duration
/// arithmetic, and never used for timestamps.
///
/// Asynchronous by nature: the Android implementation reads
/// `SystemClock.elapsedRealtimeNanos()` over a method channel, which includes
/// time the device spent suspended. Dart's `Stopwatch` does NOT, so it is not
/// an acceptable Android implementation.
///
/// The reducers never call this. The runtime layer resolves a value and passes
/// it in, keeping the reducers pure and synchronous.
abstract interface class MonotonicClock {
  Future<Duration> elapsed();
}

/// Calendar time. The source of ALL timestamps and dates, and never used for
/// elapsed arithmetic.
///
/// Wall-clock values reach the reducers through event payloads.
abstract interface class WallClock {
  DateTime nowUtc();
  int get timezoneOffsetMinutes;
}
