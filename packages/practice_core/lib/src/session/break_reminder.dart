/// Knows when the hands have earned a rest. Only ever a suggestion.
///
/// Fed the same two clocks the session shows, and it changes neither.
class BreakReminder {
  BreakReminder(this.after);

  /// Playing time without a real pause before a break is due.
  final Duration after;

  /// A pause this long counts as a break.
  static const Duration restLength = Duration(minutes: 5);

  /// For most players, and for one whose hands need care.
  static const Duration usual = Duration(minutes: 45);
  static const Duration gentle = Duration(minutes: 25);

  Duration? _lastNow;
  Duration _lastActive = Duration.zero;
  Duration _played = Duration.zero;
  Duration _rested = Duration.zero;

  bool get isDue => _played >= after;

  /// [now] is the monotonic clock, [active] the session's playing time at it.
  ///
  /// The first call only sets the starting point. A gap between calls, such as
  /// a phone asleep in a pause, counts as whatever the two clocks say it was.
  void observe({required Duration now, required Duration active}) {
    final lastNow = _lastNow;
    final played = active - _lastActive;
    _lastNow = now;
    _lastActive = active;
    if (lastNow == null) return;

    _rested += now - lastNow - played;
    if (_rested >= restLength) _played = Duration.zero;
    if (played > Duration.zero) {
      _played += played;
      _rested = Duration.zero;
    }
  }
}
