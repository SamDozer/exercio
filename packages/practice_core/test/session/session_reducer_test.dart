import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 27, 20);

SessionState _idle({
  SectionCompletionMode mode = SectionCompletionMode.manual,
}) {
  return SessionState.notStarted(
    templateId: 'tpl-1',
    templateName: 'Normal Practice',
    completionMode: mode,
    sections: [
      SectionProgress.notStarted(
        sectionTemplateId: 'sec-1',
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 10),
        position: 0,
      ),
      SectionProgress.notStarted(
        sectionTemplateId: 'sec-2',
        name: 'Technique',
        plannedDuration: const Duration(minutes: 30),
        position: 1,
      ),
    ],
  );
}

SessionState _running({
  SectionCompletionMode mode = SectionCompletionMode.manual,
}) =>
    reduce(_idle(mode: mode), StartSession(startedAtUtc: _utc), Duration.zero)
        .next;

const _selectLegato = SelectExercise(
  slotId: 'slot-1',
  exerciseId: 'ex-1',
  exerciseName: 'Legato',
  stagedBpm: 110,
  targetDuration: Duration(minutes: 10),
);

void main() {
  group('starting', () {
    test('enters the first section and schedules its deadline', () {
      final transition = reduce(
        _idle(),
        StartSession(startedAtUtc: _utc),
        Duration.zero,
      );

      expect(transition.next.status, SessionStatus.running);
      expect(transition.next.currentIndex, 0);
      expect(
        transition.effects,
        contains(const SchedulePracticeDeadline(PracticeDeadline(
          id: 'section:sec-1',
          type: PracticeDeadlineType.sectionTarget,
          atMonotonic: Duration(minutes: 10),
        ))),
      );
    });

    test('the planned total is derived from the sections', () {
      expect(_idle().plannedDuration, const Duration(minutes: 40));
    });
  });

  group('section target', () {
    test('cues once and enters awaitingAdvance under manual mode', () {
      final transition =
          reduce(_running(), const Tick(), const Duration(minutes: 10));

      expect(transition.next.status, SessionStatus.awaitingAdvance);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('keeps counting overrun while awaiting advance', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final later =
          reduce(awaiting, const Tick(), const Duration(minutes: 14)).next;

      expect(later.currentSection.overrunAt(const Duration(minutes: 14)),
          const Duration(minutes: 4));
      expect(later.status, SessionStatus.awaitingAdvance);
    });

    test('does not cue the same section twice', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final again = reduce(awaiting, const Tick(), const Duration(minutes: 11));

      expect(again.effects, isEmpty);
    });
  });

  group('advancing', () {
    test('folds the finished section and enters the next', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final advanced = reduce(
        awaiting,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 12),
      );

      expect(advanced.next.currentIndex, 1);
      expect(advanced.next.sections[0].accumulatedActive,
          const Duration(minutes: 12));
      expect(advanced.effects,
          contains(const CancelPracticeDeadline('section:sec-1')));
    });

    test('advancing past the last section does nothing at all', () {
      var state = _running();
      state = reduce(state, AdvanceSection(atUtc: _utc),
              const Duration(minutes: 10))
          .next;
      expect(state.isLastSection, isTrue);

      final beyond = reduce(
        state,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 40),
      );

      // It used to end the session here — silently, with no history written
      // and the timer frozen. Ending is an explicit act; Next is not it.
      expect(beyond.next.status, SessionStatus.running);
      expect(beyond.next.currentIndex, state.currentIndex);
      expect(beyond.effects, isEmpty);
      expect(beyond.next.canGoNext, isFalse);
    });

    test('going back from the first section does nothing at all', () {
      final state = _running();
      expect(state.currentIndex, 0);

      final before = reduce(
        state,
        PreviousSection(atUtc: _utc),
        const Duration(minutes: 4),
      );

      // It used to clamp to index 0 and "navigate" to itself, folding the
      // section and auto-finishing any running attempt.
      expect(before.next.currentIndex, 0);
      expect(before.effects, isEmpty);
      expect(before.next.canGoPrevious, isFalse);
    });

    test('an out-of-range jump is rejected rather than clamped', () {
      final state = _running();

      for (final index in [-1, -99, 2, 99]) {
        final result = reduce(
          state,
          GoToSection(index: index, atUtc: _utc),
          const Duration(minutes: 3),
        );
        expect(result.next.currentIndex, 0, reason: 'index $index');
        expect(result.effects, isEmpty, reason: 'index $index');
      }
    });

    test('every control funnels through the same command', () {
      final state = _running();

      final viaNext =
          reduce(state, AdvanceSection(atUtc: _utc), const Duration(minutes: 3));
      final viaJump = reduce(
        state,
        GoToSection(index: 1, atUtc: _utc),
        const Duration(minutes: 3),
      );

      // Next is goToSection(current + 1). One algorithm, not two.
      expect(viaJump.next.currentIndex, viaNext.next.currentIndex);
      expect(viaJump.effects.length, viaNext.effects.length);
    });

    test('navigating away auto-finishes the attempt exactly once', () {
      var state = _running();
      state = reduce(state, _selectLegato, const Duration(minutes: 1)).next;
      state = reduce(
        state,
        StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'),
        const Duration(minutes: 1),
      ).next;

      final moved = reduce(
        state,
        GoToSection(index: 1, atUtc: _utc),
        const Duration(minutes: 4),
      );

      expect(moved.effects.whereType<RecordAttempt>(), hasLength(1));
      expect(moved.next.focus.isActive, isFalse);
      expect(moved.next.focus.selectedSlotId, isNull,
          reason: 'focus is scoped to the section it belonged to');
      expect(moved.next.currentIndex, 1);
    });
  });

  group('revisiting a section', () {
    test('accumulates active time rather than restarting it', () {
      var state = _running();
      state = reduce(state, AdvanceSection(atUtc: _utc),
              const Duration(minutes: 8))
          .next;
      state = reduce(state, PreviousSection(atUtc: _utc),
              const Duration(minutes: 20))
          .next;

      expect(state.currentIndex, 0);
      expect(
        state.currentSection.activeAt(const Duration(minutes: 25)),
        const Duration(minutes: 13),
        reason: '8 from the first visit + 5 from the second',
      );
    });

    test('does not re-cue a section that already cued', () {
      var state = _running();
      state = reduce(state, const Tick(), const Duration(minutes: 10)).next;
      state = reduce(state, AdvanceSection(atUtc: _utc),
              const Duration(minutes: 11))
          .next;
      state = reduce(state, PreviousSection(atUtc: _utc),
              const Duration(minutes: 12))
          .next;

      final transition =
          reduce(state, const Tick(), const Duration(minutes: 13));

      expect(transition.effects, isEmpty);
    });
  });

  group('pausing', () {
    test('excludes paused time from section active time', () {
      var state = _running();
      state =
          reduce(state, const PauseSession(), const Duration(minutes: 3)).next;
      state =
          reduce(state, const ResumeSession(), const Duration(minutes: 9)).next;

      expect(state.currentSection.activeAt(const Duration(minutes: 10)),
          const Duration(minutes: 4));
    });

    test('resume derives awaitingAdvance when the target already passed', () {
      var state = _running();
      state =
          reduce(state, const PauseSession(), const Duration(minutes: 3)).next;
      state =
          reduce(state, const ResumeSession(), const Duration(minutes: 5)).next;
      state = reduce(state, const Tick(), const Duration(minutes: 20)).next;

      expect(state.status, SessionStatus.awaitingAdvance);
    });

    test('pauses the focus attempt too', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero).next;
      state =
          reduce(state, const PauseSession(), const Duration(minutes: 2)).next;

      expect(state.focus.status, FocusStatus.paused);
    });
  });

  group('auto-advance', () {
    test('advances immediately when no attempt is running', () {
      final transition = reduce(
        _running(mode: SectionCompletionMode.autoAdvance),
        const Tick(),
        const Duration(minutes: 10),
      );

      expect(transition.next.currentIndex, 1);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('defers while an attempt is running, never interrupting it', () {
      var state = _running(mode: SectionCompletionMode.autoAdvance);
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero).next;

      final transition =
          reduce(state, const Tick(), const Duration(minutes: 10));

      expect(transition.next.currentIndex, 0, reason: 'the section held');
      expect(transition.next.autoAdvancePending, isTrue);
      expect(transition.next.focus.status, FocusStatus.running);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('performs the deferred advance when the attempt finishes', () {
      var state = _running(mode: SectionCompletionMode.autoAdvance);
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero).next;
      state = reduce(state, const Tick(), const Duration(minutes: 10)).next;

      final transition = reduce(
        state,
        FinishFocus(endedAtUtc: _utc.add(const Duration(minutes: 12))),
        const Duration(minutes: 12),
      );

      expect(transition.next.currentIndex, 1);
      expect(transition.next.autoAdvancePending, isFalse);
      expect(transition.effects.whereType<RecordAttempt>(), hasLength(1));
    });
  });

  group('background deadlines', () {
    test('a section whose target already sounded is not rearmed on revisit',
        () {
      var state = _running();

      // Run past the target so the cue is spent.
      state = reduce(state, const Tick(), const Duration(minutes: 11)).next;
      expect(state.currentSection.targetCueEmitted, isTrue);

      state = reduce(
        state,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 11),
      ).next;

      final back = reduce(
        state,
        PreviousSection(atUtc: _utc),
        const Duration(minutes: 12),
      );

      // The cue is once per section; rearming would sound it a second time.
      expect(back.effects.whereType<SchedulePracticeDeadline>(), isEmpty);
      expect(back.next.currentSection.name, 'Warm-up');
    });

    test('a revisit before the target arms only the time still owed', () {
      var state = _running();

      state = reduce(
        state,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 4),
      ).next;

      final back = reduce(
        state,
        PreviousSection(atUtc: _utc),
        const Duration(minutes: 7),
      );

      // Four of ten minutes were practised, so six are owed from minute seven.
      expect(
        back.effects.whereType<SchedulePracticeDeadline>().single.deadline
            .atMonotonic,
        const Duration(minutes: 13),
      );
    });

    test('resuming rearms from remaining ACTIVE time, not elapsed time', () {
      var state = _running();
      state =
          reduce(state, const PauseSession(), const Duration(minutes: 4)).next;

      final resumed =
          reduce(state, const ResumeSession(), const Duration(minutes: 40));

      // A 36-minute pause must not consume any of the section.
      expect(
        resumed.effects.whereType<SchedulePracticeDeadline>().single.deadline
            .atMonotonic,
        const Duration(minutes: 46),
      );
    });
  });

  group('navigating while an attempt runs', () {
    test('auto-finishes and records the attempt, then advances', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero).next;

      final transition = reduce(
        state,
        AdvanceSection(atUtc: _utc.add(const Duration(minutes: 7))),
        const Duration(minutes: 7, seconds: 43),
      );

      final recorded =
          transition.effects.whereType<RecordAttempt>().single.attempt;
      expect(recorded.activeDuration, const Duration(minutes: 7, seconds: 43));
      expect(transition.next.currentIndex, 1);
    });

    test('ending the session auto-finishes the attempt too', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc, attemptId: 'attempt-1'), Duration.zero).next;

      final transition = reduce(
        state,
        EndSession(endedAtUtc: _utc.add(const Duration(minutes: 5))),
        const Duration(minutes: 5),
      );

      expect(transition.next.status, SessionStatus.finished);
      expect(transition.effects.whereType<RecordAttempt>(), hasLength(1));
    });

    test('a section revisit starts with no exercise selected', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, AdvanceSection(atUtc: _utc),
              const Duration(minutes: 5))
          .next;

      expect(state.focus.status, FocusStatus.idle);
    });
  });

  group('simple mode', () {
    test('a section with no exercises runs entirely on its own timer', () {
      final state =
          reduce(_running(), const Tick(), const Duration(minutes: 5)).next;

      expect(state.focus.status, FocusStatus.idle);
      expect(state.currentSection.activeAt(const Duration(minutes: 5)),
          const Duration(minutes: 5));
    });
  });
}
