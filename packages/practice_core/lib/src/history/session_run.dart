import 'package:meta/meta.dart';

enum SessionCompletionStatus { completed, partial, abandoned }

/// One practice session as actually performed. Immutable, append-only.
///
/// Carries NO note: user-authored text lives in `SessionNote`.
@immutable
class SessionRun {
  const SessionRun({
    required this.id,
    required this.templateNameSnapshot,
    required this.startedAtUtc,
    required this.endedAtUtc,
    required this.practiceLocalDate,
    required this.timezoneOffsetMinutes,
    required this.plannedDuration,
    required this.activeDuration,
    required this.pausedDuration,
    required this.completionStatus,
    this.templateId,
  });

  final String id;
  final String? templateId;
  final String templateNameSnapshot;

  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// The calendar day the practice belongs to, in the user's local terms.
  /// Indexed: 'which days did I practise' is a query, not a scan.
  final DateTime practiceLocalDate;

  final int timezoneOffsetMinutes;

  final Duration plannedDuration;

  /// Authoritative, from the monotonic clock. Excludes paused time.
  final Duration activeDuration;

  final Duration pausedDuration;
  final SessionCompletionStatus completionStatus;

  /// Calendar span. Informational only — never reconciled with [activeDuration],
  /// so a clock change or DST shift cannot corrupt practice totals.
  Duration get wallDuration => endedAtUtc.difference(startedAtUtc);
}
