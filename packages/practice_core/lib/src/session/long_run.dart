import '../history/completed_session.dart';
import '../history/exercise_attempt.dart';
import '../history/section_run.dart';
import '../history/session_run.dart';

/// Whether a section ran so far over its plan that it was probably forgotten.
///
/// Both conditions matter. Twice the plan alone would question 25 minutes on a
/// ten-minute section, and an hour over alone would question a long session
/// that simply went well.
bool ranLong({required Duration active, required Duration planned}) =>
    planned > Duration.zero &&
    active >= planned * 2 &&
    active - planned >= const Duration(hours: 1);

extension LongRun on CompletedSession {
  List<SectionRun> get longSections => [
        for (final section in sectionRuns)
          if (ranLong(
            active: section.activeDuration,
            planned: section.plannedDuration,
          ))
            section,
      ];

  /// The same session with each forgotten section cut to its planned time.
  ///
  /// The end moves back with it, so a session left running overnight stays on
  /// the evening it was played.
  CompletedSession trimmedToPlan() {
    final long = {for (final section in longSections) section.id};
    if (long.isEmpty) return this;

    final sections = [
      for (final section in sectionRuns)
        long.contains(section.id)
            ? SectionRun(
                id: section.id,
                sessionRunId: section.sessionRunId,
                sectionTemplateId: section.sectionTemplateId,
                sectionNameSnapshot: section.sectionNameSnapshot,
                position: section.position,
                plannedDuration: section.plannedDuration,
                activeDuration: section.plannedDuration,
                pausedDuration: section.pausedDuration,
                status: section.status,
              )
            : section,
    ];

    var kept = attempts;
    for (final section in sections) {
      if (long.contains(section.id)) kept = _fitInside(section, kept);
    }

    final active = sections.fold(
      Duration.zero,
      (total, section) => total + section.activeDuration,
    );
    final endedAtUtc = run.startedAtUtc.add(active + run.pausedDuration);
    final local =
        endedAtUtc.add(Duration(minutes: run.timezoneOffsetMinutes));

    return CompletedSession(
      run: SessionRun(
        id: run.id,
        templateId: run.templateId,
        templateNameSnapshot: run.templateNameSnapshot,
        startedAtUtc: run.startedAtUtc,
        endedAtUtc: endedAtUtc,
        practiceLocalDate: DateTime.utc(local.year, local.month, local.day),
        timezoneOffsetMinutes: run.timezoneOffsetMinutes,
        plannedDuration: run.plannedDuration,
        activeDuration: active,
        pausedDuration: run.pausedDuration,
        completionStatus: run.completionStatus,
      ),
      sectionRuns: sections,
      attempts: kept,
      assessments: assessments,
      details: details,
    );
  }
}

/// Shortens the section's longest exercise until they all fit inside it.
///
/// The longest one is the one that was left running.
List<ExerciseAttempt> _fitInside(
  SectionRun section,
  List<ExerciseAttempt> attempts,
) {
  final inside = [
    for (final attempt in attempts)
      if (attempt.sectionRunId == section.id) attempt,
  ];
  if (inside.isEmpty) return attempts;

  final total = inside.fold(
    Duration.zero,
    (sum, attempt) => sum + attempt.activeDuration,
  );
  final excess = total - section.activeDuration;
  if (excess <= Duration.zero) return attempts;

  final longest = inside.reduce(
    (a, b) => b.activeDuration > a.activeDuration ? b : a,
  );
  final shortened = longest.activeDuration - excess;
  final active = shortened.isNegative ? Duration.zero : shortened;

  return [
    for (final attempt in attempts)
      if (identical(attempt, longest))
        ExerciseAttempt(
          id: attempt.id,
          sessionRunId: attempt.sessionRunId,
          sectionRunId: attempt.sectionRunId,
          exerciseId: attempt.exerciseId,
          exerciseSlotId: attempt.exerciseSlotId,
          exerciseNameSnapshot: attempt.exerciseNameSnapshot,
          targetDuration: attempt.targetDuration,
          activeDuration: active,
          pausedDuration: attempt.pausedDuration,
          bpmUsed: attempt.bpmUsed,
          targetBpm: attempt.targetBpm,
          tuningSnapshot: attempt.tuningSnapshot,
          startedAtUtc: attempt.startedAtUtc,
          endedAtUtc:
              attempt.startedAtUtc.add(active + attempt.pausedDuration),
        )
      else
        attempt,
  ];
}
