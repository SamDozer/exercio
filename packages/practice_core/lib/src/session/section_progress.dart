import 'package:meta/meta.dart';

/// Timing state for one section of a running session.
///
/// Sections ACCUMULATE across revisits: leaving and returning continues the
/// total rather than restarting it. Exercise attempts behave differently — see
/// `FocusState`.
///
/// Active time is always DERIVED from a supplied monotonic value, never
/// accumulated tick by tick, so a dropped frame or a suspended isolate costs
/// nothing.
@immutable
class SectionProgress {
  const SectionProgress({
    required this.sectionTemplateId,
    required this.name,
    required this.plannedDuration,
    required this.position,
    required this.accumulatedActive,
    required this.currentVisitPaused,
    required this.targetCueEmitted,
    this.currentVisitStartedAt,
    this.pauseStartedAt,
  });

  factory SectionProgress.notStarted({
    required String sectionTemplateId,
    required String name,
    required Duration plannedDuration,
    required int position,
  }) {
    return SectionProgress(
      sectionTemplateId: sectionTemplateId,
      name: name,
      plannedDuration: plannedDuration,
      position: position,
      accumulatedActive: Duration.zero,
      currentVisitPaused: Duration.zero,
      targetCueEmitted: false,
    );
  }

  final String sectionTemplateId;
  final String name;
  final Duration plannedDuration;
  final int position;

  /// Folded from completed visits only.
  final Duration accumulatedActive;

  /// Monotonic instant this visit began. Null unless this is the active section.
  final Duration? currentVisitStartedAt;

  /// Paused time accrued within the current visit.
  final Duration currentVisitPaused;

  /// Monotonic instant the current pause began. Non-null only while paused.
  final Duration? pauseStartedAt;

  /// Once per section for the lifetime of the run. Never reset.
  final bool targetCueEmitted;

  bool get isCurrentVisit => currentVisitStartedAt != null;
  bool get isPaused => pauseStartedAt != null;

  Duration currentVisitActive(Duration now) {
    final started = currentVisitStartedAt;
    if (started == null) return Duration.zero;
    // While paused, the clock effectively stopped when the pause began.
    final effectiveNow = pauseStartedAt ?? now;
    final active = effectiveNow - started - currentVisitPaused;
    return active.isNegative ? Duration.zero : active;
  }

  Duration activeAt(Duration now) => accumulatedActive + currentVisitActive(now);

  Duration overrunAt(Duration now) {
    final over = activeAt(now) - plannedDuration;
    return over.isNegative ? Duration.zero : over;
  }

  bool hasReachedTargetAt(Duration now) => activeAt(now) >= plannedDuration;

  /// Total paused time recorded so far in the current visit.
  Duration pausedAt(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return currentVisitPaused;
    final open = now - pauseStart;
    return currentVisitPaused + (open.isNegative ? Duration.zero : open);
  }

  /// Begins a visit at [now].
  SectionProgress entered(Duration now) => _copy(
        currentVisitStartedAt: now,
        currentVisitPaused: Duration.zero,
        clearPauseStartedAt: true,
      );

  SectionProgress paused(Duration now) => _copy(pauseStartedAt: now);

  SectionProgress resumed(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return this;
    final span = now - pauseStart;
    return _copy(
      currentVisitPaused:
          currentVisitPaused + (span.isNegative ? Duration.zero : span),
      clearPauseStartedAt: true,
    );
  }

  /// Ends the current visit, folding its active time into the total.
  ///
  /// Called ONLY on advance, previous, and end — never on tick.
  SectionProgress folded(Duration now) => _copy(
        accumulatedActive: accumulatedActive + currentVisitActive(now),
        currentVisitPaused: Duration.zero,
        clearCurrentVisitStartedAt: true,
        clearPauseStartedAt: true,
      );

  SectionProgress withTargetCueEmitted() => _copy(targetCueEmitted: true);

  SectionProgress _copy({
    Duration? accumulatedActive,
    Duration? currentVisitStartedAt,
    Duration? currentVisitPaused,
    Duration? pauseStartedAt,
    bool? targetCueEmitted,
    bool clearCurrentVisitStartedAt = false,
    bool clearPauseStartedAt = false,
  }) {
    return SectionProgress(
      sectionTemplateId: sectionTemplateId,
      name: name,
      plannedDuration: plannedDuration,
      position: position,
      accumulatedActive: accumulatedActive ?? this.accumulatedActive,
      currentVisitStartedAt: clearCurrentVisitStartedAt
          ? null
          : (currentVisitStartedAt ?? this.currentVisitStartedAt),
      currentVisitPaused: currentVisitPaused ?? this.currentVisitPaused,
      pauseStartedAt:
          clearPauseStartedAt ? null : (pauseStartedAt ?? this.pauseStartedAt),
      targetCueEmitted: targetCueEmitted ?? this.targetCueEmitted,
    );
  }
}
