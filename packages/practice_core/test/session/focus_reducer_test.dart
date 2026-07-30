import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 27, 10);

const _select = SelectExercise(
  slotId: 'slot-1',
  exerciseId: 'ex-1',
  exerciseName: 'Alternate Picking',
  stagedBpm: 120,
  targetBpm: 160,
  targetDuration: Duration(minutes: 10),
  tuningLabel: 'Drop D',
);

FocusState _selected() =>
    focusReduce(const FocusState.idle(), _select, Duration.zero).next;

FocusState _running(Duration at) =>
    focusReduce(_selected(), StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), at).next;

void main() {
  group('selection is inert', () {
    test('moves to selected and stages the configuration', () {
      final transition =
          focusReduce(const FocusState.idle(), _select, Duration.zero);

      expect(transition.next.status, FocusStatus.selected);
      expect(transition.next.selectedSlotId, 'slot-1');
      expect(transition.next.stagedBpm, 120);
      expect(transition.next.targetDuration, const Duration(minutes: 10));
      expect(transition.next.tuningLabel, 'Drop D');
    });

    test('emits no effects at all, so browsing never touches audio', () {
      final transition =
          focusReduce(const FocusState.idle(), _select, Duration.zero);

      expect(transition.effects, isEmpty);
    });

    test('starts no timer', () {
      expect(_selected().startedAtMonotonic, isNull);
    });

    test('the staged tempo can be overridden before starting', () {
      final transition =
          focusReduce(_selected(), const SetStagedBpm(96), Duration.zero);

      expect(transition.next.stagedBpm, 96);
      expect(transition.effects, isEmpty);
    });

    test('the staged tempo cannot be changed during an active attempt', () {
      final running = _running(Duration.zero);
      final transition =
          focusReduce(running, const SetStagedBpm(200), const Duration(minutes: 2));

      expect(transition.next.stagedBpm, 120, reason: 'unchanged mid-attempt');
    });

    test('clearing returns to idle', () {
      final transition =
          focusReduce(_selected(), const ClearSelection(), Duration.zero);

      expect(transition.next.status, FocusStatus.idle);
      expect(transition.next.selectedSlotId, isNull);
    });

    test('a practice detail draft can be captured without starting', () {
      final transition = focusReduce(
        _selected(),
        const SetDetailDraft('Minor legato over 4 strings'),
        Duration.zero,
      );

      expect(transition.next.practiceDetailDraft, 'Minor legato over 4 strings');
      expect(transition.next.status, FocusStatus.selected);
    });
  });

  group('starting focus', () {
    test('begins at 00:00 and schedules the target deadline', () {
      final transition = focusReduce(
        _selected(),
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'),
        const Duration(minutes: 3),
      );

      expect(transition.next.status, FocusStatus.running);
      expect(transition.next.activeAt(const Duration(minutes: 3)),
          Duration.zero);
      expect(
        transition.effects,
        contains(const SchedulePracticeDeadline(PracticeDeadline(
          id: 'focus:attempt-1',
          type: PracticeDeadlineType.exerciseTarget,
          atMonotonic: Duration(minutes: 13),
        ))),
      );
    });

    test('is rejected while an attempt is already running', () {
      final running = _running(Duration.zero);
      final transition = focusReduce(
        running,
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'),
        const Duration(minutes: 2),
      );

      expect(transition.next, same(running));
      expect(transition.effects, isEmpty);
    });

    test('schedules nothing when the exercise has no target', () {
      final noTarget = focusReduce(
        const FocusState.idle(),
        const SelectExercise(
          slotId: 'slot-2',
          exerciseId: 'ex-2',
          exerciseName: 'Free improvisation',
        ),
        Duration.zero,
      ).next;

      final transition = focusReduce(
        noTarget,
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'),
        Duration.zero,
      );

      expect(transition.effects, isEmpty);
    });
  });

  group('deadline identity', () {
    test('two attempts on the same slot get different deadline ids', () {
      final first = focusReduce(
        _selected(),
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-A'),
        Duration.zero,
      );
      final finished = focusReduce(
        first.next,
        FinishFocus(endedAtUtc: _utc),
        const Duration(minutes: 3),
      ).next;
      final second = focusReduce(
        finished,
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-B'),
        const Duration(minutes: 3),
      );

      // Derived from the attempt, never the slot. A background cue delivered
      // during attempt A must not be able to silence attempt B.
      expect(first.next.deadlineId, 'focus:attempt-A');
      expect(second.next.deadlineId, 'focus:attempt-B');
      expect(
        second.effects.whereType<SchedulePracticeDeadline>().single.deadline.id,
        'focus:attempt-B',
      );
    });

    test('finishing clears the attempt identity', () {
      final running = focusReduce(
        _selected(),
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-A'),
        Duration.zero,
      ).next;

      final selected = focusReduce(
        running,
        FinishFocus(endedAtUtc: _utc),
        const Duration(minutes: 3),
      ).next;

      // Still selected, but no attempt — so no deadline belongs to it.
      expect(selected.status, FocusStatus.selected);
      expect(selected.attemptId, isNull);
      expect(selected.deadlineId, isNull);
    });
  });

  group('reaching the target', () {
    test('cues once and keeps running into overrun', () {
      final transition = focusReduce(
        _running(Duration.zero),
        const Tick(),
        const Duration(minutes: 10),
      );

      expect(transition.effects,
          contains(const PlayCue(PracticeCue.exerciseTargetReached)));
      expect(transition.next.status, FocusStatus.running,
          reason: 'the target never stops the attempt');
      expect(transition.next.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 12));
    });

    test('does not cue twice', () {
      final afterCue = focusReduce(
        _running(Duration.zero),
        const Tick(),
        const Duration(minutes: 10),
      ).next;

      final again =
          focusReduce(afterCue, const Tick(), const Duration(minutes: 11));

      expect(again.effects, isEmpty);
    });

    test('tick is idempotent for the same instant', () {
      final once = focusReduce(
        _running(Duration.zero),
        const Tick(),
        const Duration(minutes: 4),
      );
      final twice =
          focusReduce(once.next, const Tick(), const Duration(minutes: 4));

      expect(twice.effects, isEmpty);
      expect(twice.next.activeAt(const Duration(minutes: 4)),
          once.next.activeAt(const Duration(minutes: 4)));
    });
  });

  group('finishing focus', () {
    test('records the attempt and returns to selected, not idle', () {
      final transition = focusReduce(
        _running(Duration.zero),
        FinishFocus(endedAtUtc: _utc.add(const Duration(minutes: 7))),
        const Duration(minutes: 7),
      );

      expect(transition.next.status, FocusStatus.selected);
      expect(transition.next.selectedSlotId, 'slot-1');

      final recorded =
          transition.effects.whereType<RecordAttempt>().single.attempt;
      expect(recorded.activeDuration, const Duration(minutes: 7));
      expect(recorded.bpmUsed, 120);
      expect(recorded.targetDuration, const Duration(minutes: 10));
      expect(recorded.exerciseNameSnapshot, 'Alternate Picking');
      expect(recorded.tuningSnapshot, 'Drop D');
    });

    test('cancels the pending deadline', () {
      final transition = focusReduce(
        _running(Duration.zero),
        FinishFocus(endedAtUtc: _utc.add(const Duration(minutes: 7))),
        const Duration(minutes: 7),
      );

      expect(transition.effects,
          contains(const CancelPracticeDeadline('focus:attempt-1')));
    });

    test('the next start is a fresh attempt from 00:00, never a resume', () {
      final finished = focusReduce(
        _running(Duration.zero),
        FinishFocus(endedAtUtc: _utc.add(const Duration(minutes: 7))),
        const Duration(minutes: 7),
      ).next;

      final restarted = focusReduce(
        finished,
        StartFocus(
          startedAtUtc: _utc.add(const Duration(minutes: 20)),
          attemptId: 'attempt-2',
        ),
        const Duration(minutes: 20),
      ).next;

      expect(restarted.activeAt(const Duration(minutes: 20)), Duration.zero);
      expect(restarted.targetCueEmitted, isFalse,
          reason: 'a new attempt gets its own cue');
    });
  });

  group('pausing', () {
    test('excludes paused time from the attempt', () {
      final paused = focusReduce(
        _running(Duration.zero),
        const PauseSession(),
        const Duration(minutes: 3),
      ).next;
      final resumed = focusReduce(
        paused,
        const ResumeSession(),
        const Duration(minutes: 9),
      ).next;

      expect(resumed.activeAt(const Duration(minutes: 10)),
          const Duration(minutes: 4));
    });

    test('disarms the background deadline, which counts elapsed not active',
        () {
      final transition = focusReduce(
        _running(Duration.zero),
        const PauseSession(),
        const Duration(minutes: 3),
      );

      // Left armed, an alarm would sound partway through a paused attempt.
      expect(
        transition.effects,
        contains(const CancelPracticeDeadline('focus:attempt-1')),
      );
    });

    test('rearms only the time still owed on resume', () {
      final paused = focusReduce(
        _running(Duration.zero),
        const PauseSession(),
        const Duration(minutes: 3),
      ).next;

      final resumed = focusReduce(
        paused,
        const ResumeSession(),
        const Duration(minutes: 20),
      );

      // Three of ten minutes were practised, so seven are owed from now —
      // pausing must never shorten the attempt.
      expect(
        resumed.effects,
        contains(const SchedulePracticeDeadline(PracticeDeadline(
          id: 'focus:attempt-1',
          type: PracticeDeadlineType.exerciseTarget,
          atMonotonic: Duration(minutes: 27),
        ))),
      );
    });

    test('does not rearm an attempt whose target already sounded', () {
      final cued = focusReduce(
        _running(Duration.zero),
        const Tick(),
        const Duration(minutes: 10),
      ).next;
      final paused =
          focusReduce(cued, const PauseSession(), const Duration(minutes: 11))
              .next;

      final resumed =
          focusReduce(paused, const ResumeSession(), const Duration(minutes: 20));

      expect(resumed.effects.whereType<SchedulePracticeDeadline>(), isEmpty);
    });

    test('an attempt with no target arms nothing across pause and resume', () {
      // An exercise with no focus target at all.
      final selected = focusReduce(
        const FocusState.idle(),
        const SelectExercise(
          slotId: 'slot-1',
          exerciseId: 'ex-1',
          exerciseName: 'Free playing',
        ),
        Duration.zero,
      ).next;
      final noTarget =
          focusReduce(selected, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero)
              .next;

      final paused =
          focusReduce(noTarget, const PauseSession(), const Duration(minutes: 3));
      final resumed = focusReduce(
        paused.next,
        const ResumeSession(),
        const Duration(minutes: 5),
      );

      expect(paused.effects, isEmpty);
      expect(resumed.effects, isEmpty);
    });

    test('freezes the attempt clock while paused', () {
      final paused = focusReduce(
        _running(Duration.zero),
        const PauseSession(),
        const Duration(minutes: 3),
      ).next;

      expect(paused.status, FocusStatus.paused);
      expect(paused.activeAt(const Duration(minutes: 30)),
          const Duration(minutes: 3));
    });
  });
}
