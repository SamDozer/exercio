import 'package:meta/meta.dart';

import 'session_run.dart';

/// A session row for the history list.
///
/// Counts are computed by the query rather than by loading rows, so rendering
/// a list of sessions never pulls every attempt in the database into memory.
@immutable
class SessionRunSummary {
  const SessionRunSummary({
    required this.run,
    required this.sectionCount,
    required this.attemptCount,
  });

  final SessionRun run;
  final int sectionCount;
  final int attemptCount;

  String get id => run.id;
  String get routineName => run.templateNameSnapshot;
  DateTime get practiceLocalDate => run.practiceLocalDate;
  Duration get activeDuration => run.activeDuration;
  Duration get pausedDuration => run.pausedDuration;

  /// A section-only session is a first-class result, not an incomplete one.
  bool get isSectionOnly => attemptCount == 0;
}

/// Headline totals for the history screen.
///
/// Deliberately small: totals, not analytics.
@immutable
class PracticeTotals {
  const PracticeTotals({
    required this.sessionCount,
    required this.attemptCount,
    required this.activeDuration,
  });

  static const empty = PracticeTotals(
    sessionCount: 0,
    attemptCount: 0,
    activeDuration: Duration.zero,
  );

  final int sessionCount;
  final int attemptCount;
  final Duration activeDuration;

  bool get isEmpty => sessionCount == 0;
}
