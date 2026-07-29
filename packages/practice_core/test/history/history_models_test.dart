import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

void main() {
  group('ExerciseAttempt', () {
    test('derives overrun from the target duration', () {
      final attempt = ExerciseAttempt(
        id: 'att-1',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseId: 'ex-1',
        exerciseSlotId: 'slot-1',
        exerciseNameSnapshot: 'Alternate Picking',
        targetDuration: const Duration(minutes: 10),
        activeDuration: const Duration(minutes: 12),
        pausedDuration: Duration.zero,
        bpmUsed: 120,
        targetBpm: 160,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 12)),
      );

      expect(attempt.overrun, const Duration(minutes: 2));
    });

    test('has no overrun when it has no target', () {
      final attempt = ExerciseAttempt(
        id: 'att-2',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Free improvisation',
        activeDuration: const Duration(minutes: 7),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 7)),
      );

      expect(attempt.overrun, isNull);
    });

    test('reports zero overrun when finished under target', () {
      final attempt = ExerciseAttempt(
        id: 'att-3',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Legato',
        targetDuration: const Duration(minutes: 10),
        activeDuration: const Duration(minutes: 4),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 4)),
      );

      expect(attempt.overrun, Duration.zero);
    });

    test('keeps a name snapshot so deleted content stays readable', () {
      final attempt = ExerciseAttempt(
        id: 'att-4',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Deleted Exercise',
        activeDuration: const Duration(minutes: 3),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 3)),
      );

      expect(attempt.exerciseId, isNull);
      expect(attempt.exerciseNameSnapshot, 'Deleted Exercise');
    });

    test('snapshots the tuning label in force at the time', () {
      final attempt = ExerciseAttempt(
        id: 'att-5',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Open tuning riff',
        activeDuration: const Duration(minutes: 6),
        pausedDuration: Duration.zero,
        tuningSnapshot: 'D A D G A D',
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 6)),
      );

      expect(attempt.tuningSnapshot, 'D A D G A D');
    });
  });

  group('SectionRun', () {
    test('derives overrun from the planned duration', () {
      const run = SectionRun(
        id: 'sec-run-1',
        sessionRunId: 'run-1',
        sectionNameSnapshot: 'Technique',
        position: 0,
        plannedDuration: Duration(minutes: 30),
        activeDuration: Duration(minutes: 34),
        pausedDuration: Duration(minutes: 2),
        status: SectionRunStatus.completed,
      );

      expect(run.overrun, const Duration(minutes: 4));
    });
  });

  group('SessionRun', () {
    test('carries the local practice date and offset separately from UTC', () {
      final run = SessionRun(
        id: 'run-1',
        templateId: 'tpl-1',
        templateNameSnapshot: 'Normal Practice',
        startedAtUtc: DateTime.utc(2026, 7, 27, 21, 30),
        endedAtUtc: DateTime.utc(2026, 7, 27, 22, 45),
        practiceLocalDate: DateTime.utc(2026, 7, 28),
        timezoneOffsetMinutes: 180,
        plannedDuration: const Duration(minutes: 75),
        activeDuration: const Duration(minutes: 70),
        pausedDuration: const Duration(minutes: 5),
        completionStatus: SessionCompletionStatus.completed,
      );

      expect(run.practiceLocalDate, DateTime.utc(2026, 7, 28));
      expect(run.timezoneOffsetMinutes, 180);
      expect(run.wallDuration, const Duration(minutes: 75));
    });
  });

  group('user-authored entities', () {
    test('carry lifecycle metadata so they can be edited and deleted', () {
      final detail = PracticeDetail(
        id: 'pd-1',
        exerciseAttemptId: 'att-1',
        text: 'Minor legato over 4 strings',
        lifecycle: lifecycleFixture(),
      );

      expect(detail.lifecycle.revision, 1);
      expect(detail.lifecycle.isDeleted, isFalse);
    });

    test('an assessment records a judgement separate from the machine fact', () {
      final assessment = AttemptAssessment(
        id: 'aa-1',
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.shaky,
        lifecycle: lifecycleFixture(),
      );

      expect(assessment.outcome, AttemptOutcome.shaky);
    });

    test('an observation may point at a specific attempt', () {
      final observation = Observation(
        id: 'obs-1',
        sessionRunId: 'run-1',
        exerciseAttemptId: 'att-1',
        exerciseId: 'ex-1',
        exerciseNameSnapshot: 'Alternate Picking',
        text: 'Third finger loses strength around 125 BPM.',
        bpmAtTime: 125,
        practiceLocalDate: DateTime.utc(2026, 7, 27),
        lifecycle: lifecycleFixture(),
      );

      expect(observation.bpmAtTime, 125);
      expect(observation.exerciseAttemptId, 'att-1');
    });

    test('a session note hangs off the run without being part of it', () {
      final note = SessionNote(
        id: 'sn-1',
        sessionRunId: 'run-1',
        text: 'Felt sluggish tonight.',
        lifecycle: lifecycleFixture(),
      );

      expect(note.sessionRunId, 'run-1');
      expect(note.lifecycle.isDeleted, isFalse);
    });
  });
}
