import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import '../history/completed_session.dart';
import '../history/exercise_attempt.dart';
import '../history/section_run.dart';
import '../history/session_run.dart';
import '../notes/attempt_assessment.dart';
import '../notes/practice_detail.dart';
import '../progression/attempt_outcome.dart';
import 'focus_state.dart';
import 'section_progress.dart';
import 'session_state.dart';

/// One section of a session in progress.
@immutable
class ActiveSection {
  const ActiveSection({
    required this.sectionRunId,
    required this.sectionTemplateId,
    required this.name,
    required this.position,
    required this.plannedDuration,
    required this.activeDuration,
    required this.pausedDuration,
    required this.targetCueEmitted,
  });

  factory ActiveSection.fromJson(Map<String, Object?> json) => ActiveSection(
        sectionRunId: _read(json, 'runId'),
        sectionTemplateId: _read(json, 'templateId'),
        name: _read(json, 'name'),
        position: _read(json, 'position'),
        plannedDuration: _duration(json, 'plannedUs'),
        activeDuration: _duration(json, 'activeUs'),
        pausedDuration: _duration(json, 'pausedUs'),
        targetCueEmitted: _read(json, 'cued'),
      );

  final String sectionRunId;
  final String sectionTemplateId;
  final String name;
  final int position;
  final Duration plannedDuration;
  final Duration activeDuration;
  final Duration pausedDuration;
  final bool targetCueEmitted;

  Map<String, Object?> toJson() => {
        'runId': sectionRunId,
        'templateId': sectionTemplateId,
        'name': name,
        'position': position,
        'plannedUs': plannedDuration.inMicroseconds,
        'activeUs': activeDuration.inMicroseconds,
        'pausedUs': pausedDuration.inMicroseconds,
        'cued': targetCueEmitted,
      };
}

/// The exercise that was running when the session was saved.
@immutable
class ActiveFocus {
  const ActiveFocus({
    required this.attemptId,
    required this.exerciseName,
    required this.startedAtUtc,
    required this.activeDuration,
    required this.pausedDuration,
    required this.targetCueEmitted,
    this.exerciseId,
    this.slotId,
    this.targetDuration,
    this.targetBpm,
    this.stagedBpm,
    this.bpmUsed,
    this.tuningLabel,
    this.detail,
  });

  factory ActiveFocus.fromJson(Map<String, Object?> json) => ActiveFocus(
        attemptId: _read(json, 'attemptId'),
        exerciseId: _read(json, 'exerciseId'),
        slotId: _read(json, 'slotId'),
        exerciseName: _read(json, 'name'),
        startedAtUtc: _time(json, 'startedAtUs'),
        activeDuration: _duration(json, 'activeUs'),
        pausedDuration: _duration(json, 'pausedUs'),
        targetCueEmitted: _read(json, 'cued'),
        targetDuration: _optionalDuration(json, 'targetUs'),
        targetBpm: _read(json, 'targetBpm'),
        stagedBpm: _read(json, 'stagedBpm'),
        bpmUsed: _read(json, 'bpmUsed'),
        tuningLabel: _read(json, 'tuning'),
        detail: _read(json, 'detail'),
      );

  final String attemptId;
  final String? exerciseId;
  final String? slotId;
  final String exerciseName;
  final DateTime startedAtUtc;
  final Duration activeDuration;
  final Duration pausedDuration;
  final bool targetCueEmitted;
  final Duration? targetDuration;
  final int? targetBpm;
  final int? stagedBpm;

  /// The tempo history will record, which is the metronome's when it led.
  final int? bpmUsed;
  final String? tuningLabel;
  final String? detail;

  Map<String, Object?> toJson() => {
        'attemptId': attemptId,
        'exerciseId': exerciseId,
        'slotId': slotId,
        'name': exerciseName,
        'startedAtUs': startedAtUtc.microsecondsSinceEpoch,
        'activeUs': activeDuration.inMicroseconds,
        'pausedUs': pausedDuration.inMicroseconds,
        'cued': targetCueEmitted,
        'targetUs': targetDuration?.inMicroseconds,
        'targetBpm': targetBpm,
        'stagedBpm': stagedBpm,
        'bpmUsed': bpmUsed,
        'tuning': tuningLabel,
        'detail': detail,
      };
}

/// A session in progress, complete enough to continue it or to record it.
///
/// Times are durations, never clock readings: the practice clock restarts at
/// zero when the phone does.
///
/// Ending a session normally and recording an interrupted one both go through
/// [toCompletedSession], so the two cannot come to differ.
@immutable
class ActiveSession {
  const ActiveSession({
    required this.sessionRunId,
    required this.templateId,
    required this.routineName,
    required this.startedAtUtc,
    required this.savedAtUtc,
    required this.timezoneOffsetMinutes,
    required this.completionMode,
    required this.currentIndex,
    required this.autoAdvancePending,
    required this.metronomeBpm,
    required this.sections,
    this.attempts = const [],
    this.outcomes = const {},
    this.qualityScores = const {},
    this.fatigueRatings = const {},
    this.details = const {},
    this.focus,
  });

  /// Throws a [FormatException] for anything [toJson] could not have written.
  factory ActiveSession.fromJson(Map<String, Object?> json) {
    final modeName = _read<String>(json, 'mode');
    final focus = _read<Map<String, Object?>?>(json, 'focus');
    final session = ActiveSession(
      sessionRunId: _read(json, 'runId'),
      templateId: _read(json, 'templateId'),
      routineName: _read(json, 'routine'),
      startedAtUtc: _time(json, 'startedAtUs'),
      savedAtUtc: _time(json, 'savedAtUs'),
      timezoneOffsetMinutes: _read(json, 'offsetMinutes'),
      completionMode: SectionCompletionMode.values.firstWhere(
        (mode) => mode.name == modeName,
        orElse: () => SectionCompletionMode.manual,
      ),
      currentIndex: _read(json, 'index'),
      autoAdvancePending: _read(json, 'advancePending'),
      metronomeBpm: _read(json, 'bpm'),
      sections: [
        for (final item in _objects(json, 'sections'))
          ActiveSection.fromJson(item),
      ],
      attempts: [
        for (final item in _objects(json, 'attempts')) _attemptFromJson(item),
      ],
      outcomes: {
        for (final entry in _map<String>(json, 'outcomes').entries)
          entry.key: AttemptOutcome.values.firstWhere(
            (outcome) => outcome.name == entry.value,
            orElse: () => AttemptOutcome.unrated,
          ),
      },
      qualityScores: _map<int>(json, 'quality'),
      fatigueRatings: _map<int>(json, 'fatigue'),
      details: _map<String>(json, 'details'),
      focus: focus == null ? null : ActiveFocus.fromJson(focus),
    );
    if (session.currentIndex < 0 ||
        session.currentIndex >= session.sections.length) {
      throw const FormatException('No current section');
    }
    return session;
  }

  /// Raised when the JSON changes in a way an older reader can't handle.
  static const int formatVersion = 1;

  final String sessionRunId;
  final String templateId;
  final String routineName;
  final DateTime startedAtUtc;
  final DateTime savedAtUtc;
  final int timezoneOffsetMinutes;
  final SectionCompletionMode completionMode;
  final int currentIndex;
  final bool autoAdvancePending;
  final int metronomeBpm;
  final List<ActiveSection> sections;

  /// Finished exercises. Ratings and details are keyed by attempt id.
  final List<ExerciseAttempt> attempts;
  final Map<String, AttemptOutcome> outcomes;
  final Map<String, int> qualityScores;
  final Map<String, int> fatigueRatings;
  final Map<String, String> details;

  final ActiveFocus? focus;

  Duration get activeDuration => sections.fold(
        Duration.zero,
        (total, section) => total + section.activeDuration,
      );

  Duration get pausedDuration => sections.fold(
        Duration.zero,
        (total, section) => total + section.pausedDuration,
      );

  int get exerciseCount => attempts.length + (focus == null ? 0 : 1);

  /// False for a session opened and closed again, which isn't worth a question.
  bool get worthKeeping =>
      attempts.isNotEmpty || activeDuration >= const Duration(minutes: 1);

  Map<String, Object?> toJson() => {
        'runId': sessionRunId,
        'templateId': templateId,
        'routine': routineName,
        'startedAtUs': startedAtUtc.microsecondsSinceEpoch,
        'savedAtUs': savedAtUtc.microsecondsSinceEpoch,
        'offsetMinutes': timezoneOffsetMinutes,
        'mode': completionMode.name,
        'index': currentIndex,
        'advancePending': autoAdvancePending,
        'bpm': metronomeBpm,
        'sections': [for (final section in sections) section.toJson()],
        'attempts': [for (final attempt in attempts) _attemptToJson(attempt)],
        'outcomes': {
          for (final entry in outcomes.entries) entry.key: entry.value.name,
        },
        'quality': qualityScores,
        'fatigue': fatigueRatings,
        'details': details,
        'focus': focus?.toJson(),
      };

  /// The session as it was, paused, with every start point rebuilt from [now].
  ///
  /// [now] can be smaller than the time already practised, because the phone
  /// may have restarted. The start points are then negative, which is correct.
  SessionState toSessionState(Duration now) {
    final running = focus;
    return SessionState(
      status: SessionStatus.paused,
      templateId: templateId,
      templateName: routineName,
      currentIndex: currentIndex,
      completionMode: completionMode,
      autoAdvancePending: autoAdvancePending,
      startedAtUtc: startedAtUtc,
      sections: List.unmodifiable([
        for (var i = 0; i < sections.length; i++)
          SectionProgress(
            sectionTemplateId: sections[i].sectionTemplateId,
            name: sections[i].name,
            plannedDuration: sections[i].plannedDuration,
            position: sections[i].position,
            accumulatedActive: sections[i].activeDuration,
            accumulatedPaused: sections[i].pausedDuration,
            currentVisitPaused: Duration.zero,
            targetCueEmitted: sections[i].targetCueEmitted,
            currentVisitStartedAt: i == currentIndex ? now : null,
            pauseStartedAt: i == currentIndex ? now : null,
          ),
      ]),
      focus: running == null
          ? const FocusState.idle()
          : FocusState(
              status: FocusStatus.paused,
              attemptId: running.attemptId,
              selectedSlotId: running.slotId,
              selectedExerciseId: running.exerciseId,
              selectedExerciseName: running.exerciseName,
              practiceDetailDraft: running.detail,
              stagedBpm: running.stagedBpm,
              targetBpm: running.targetBpm,
              targetDuration: running.targetDuration,
              tuningLabel: running.tuningLabel,
              startedAtUtc: running.startedAtUtc,
              startedAtMonotonic:
                  now - running.activeDuration - running.pausedDuration,
              pausedTotal: running.pausedDuration,
              pauseStartedAt: now,
              targetCueEmitted: running.targetCueEmitted,
            ),
    );
  }

  /// Everything this session writes to history, ended at [endedAtUtc].
  ///
  /// An exercise still running is recorded as finished at that moment.
  CompletedSession toCompletedSession({
    required DateTime endedAtUtc,
    required int timezoneOffsetMinutes,
    required String Function() newId,
  }) {
    final running = focus;
    final allAttempts = [
      ...attempts,
      if (running != null)
        ExerciseAttempt(
          id: running.attemptId,
          sessionRunId: sessionRunId,
          sectionRunId: sections[currentIndex].sectionRunId,
          exerciseId: running.exerciseId,
          exerciseSlotId: running.slotId,
          exerciseNameSnapshot: running.exerciseName,
          targetDuration: running.targetDuration,
          activeDuration: running.activeDuration,
          pausedDuration: running.pausedDuration,
          bpmUsed: running.bpmUsed,
          targetBpm: running.targetBpm,
          tuningSnapshot: running.tuningLabel,
          startedAtUtc: running.startedAtUtc,
          endedAtUtc: endedAtUtc,
        ),
    ];
    final runningDetail = running?.detail?.trim() ?? '';
    final allDetails = {
      ...details,
      if (running != null && runningDetail.isNotEmpty)
        running.attemptId: runningDetail,
    };

    final local = endedAtUtc.add(Duration(minutes: timezoneOffsetMinutes));
    final visited =
        sections.where((s) => s.activeDuration > Duration.zero).length;

    return CompletedSession(
      run: SessionRun(
        id: sessionRunId,
        templateId: templateId,
        templateNameSnapshot: routineName,
        startedAtUtc: startedAtUtc,
        endedAtUtc: endedAtUtc,
        practiceLocalDate: DateTime.utc(local.year, local.month, local.day),
        timezoneOffsetMinutes: timezoneOffsetMinutes,
        plannedDuration: sections.fold(
          Duration.zero,
          (total, section) => total + section.plannedDuration,
        ),
        activeDuration: activeDuration,
        pausedDuration: pausedDuration,
        completionStatus: switch (visited) {
          0 => SessionCompletionStatus.abandoned,
          _ when visited == sections.length =>
            SessionCompletionStatus.completed,
          _ => SessionCompletionStatus.partial,
        },
      ),
      sectionRuns: [
        for (final section in sections)
          SectionRun(
            id: section.sectionRunId,
            sessionRunId: sessionRunId,
            sectionTemplateId: section.sectionTemplateId,
            sectionNameSnapshot: section.name,
            position: section.position,
            plannedDuration: section.plannedDuration,
            activeDuration: section.activeDuration,
            pausedDuration: section.pausedDuration,
            status: _statusOf(section),
          ),
      ],
      attempts: allAttempts,
      assessments: [
        // Any one rating is worth keeping, whichever of the three it is.
        for (final id in {
          ...outcomes.keys,
          ...qualityScores.keys,
          ...fatigueRatings.keys,
        })
          AttemptAssessment(
            id: newId(),
            exerciseAttemptId: id,
            outcome: outcomes[id] ?? AttemptOutcome.unrated,
            qualityScore: qualityScores[id],
            fatigueRating: fatigueRatings[id],
            lifecycle: Lifecycle.initial(endedAtUtc),
          ),
      ],
      details: [
        for (final entry in allDetails.entries)
          PracticeDetail(
            id: newId(),
            exerciseAttemptId: entry.key,
            text: entry.value,
            lifecycle: Lifecycle.initial(endedAtUtc),
          ),
      ],
    );
  }

  static SectionRunStatus _statusOf(ActiveSection section) {
    if (section.activeDuration == Duration.zero) {
      return SectionRunStatus.skipped;
    }
    return section.activeDuration >= section.plannedDuration
        ? SectionRunStatus.completed
        : SectionRunStatus.partial;
  }
}

Map<String, Object?> _attemptToJson(ExerciseAttempt attempt) => {
      'id': attempt.id,
      'runId': attempt.sessionRunId,
      'sectionRunId': attempt.sectionRunId,
      'exerciseId': attempt.exerciseId,
      'slotId': attempt.exerciseSlotId,
      'name': attempt.exerciseNameSnapshot,
      'targetUs': attempt.targetDuration?.inMicroseconds,
      'activeUs': attempt.activeDuration.inMicroseconds,
      'pausedUs': attempt.pausedDuration.inMicroseconds,
      'bpmUsed': attempt.bpmUsed,
      'targetBpm': attempt.targetBpm,
      'tuning': attempt.tuningSnapshot,
      'startedAtUs': attempt.startedAtUtc.microsecondsSinceEpoch,
      'endedAtUs': attempt.endedAtUtc.microsecondsSinceEpoch,
    };

ExerciseAttempt _attemptFromJson(Map<String, Object?> json) => ExerciseAttempt(
      id: _read(json, 'id'),
      sessionRunId: _read(json, 'runId'),
      sectionRunId: _read(json, 'sectionRunId'),
      exerciseId: _read(json, 'exerciseId'),
      exerciseSlotId: _read(json, 'slotId'),
      exerciseNameSnapshot: _read(json, 'name'),
      targetDuration: _optionalDuration(json, 'targetUs'),
      activeDuration: _duration(json, 'activeUs'),
      pausedDuration: _duration(json, 'pausedUs'),
      bpmUsed: _read(json, 'bpmUsed'),
      targetBpm: _read(json, 'targetBpm'),
      tuningSnapshot: _read(json, 'tuning'),
      startedAtUtc: _time(json, 'startedAtUs'),
      endedAtUtc: _time(json, 'endedAtUs'),
    );

T _read<T>(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value is T) return value;
  throw FormatException('Unexpected value for $key');
}

Duration _duration(Map<String, Object?> json, String key) =>
    Duration(microseconds: _read(json, key));

Duration? _optionalDuration(Map<String, Object?> json, String key) {
  final value = _read<int?>(json, key);
  return value == null ? null : Duration(microseconds: value);
}

DateTime _time(Map<String, Object?> json, String key) =>
    DateTime.fromMicrosecondsSinceEpoch(_read(json, key), isUtc: true);

Iterable<Map<String, Object?>> _objects(
  Map<String, Object?> json,
  String key,
) sync* {
  for (final item in _read<List<Object?>>(json, key)) {
    if (item is! Map<String, Object?>) {
      throw FormatException('Unexpected value in $key');
    }
    yield item;
  }
}

Map<String, T> _map<T>(Map<String, Object?> json, String key) {
  final source = _read<Map<String, Object?>>(json, key);
  return {for (final id in source.keys) id: _read<T>(source, id)};
}
