import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _start = DateTime.utc(2026, 7, 27, 20);

SessionState _seventyFiveMinuteSession() => SessionState.notStarted(
      templateId: 'tpl-1',
      templateName: 'Normal Practice',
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
        SectionProgress.notStarted(
          sectionTemplateId: 'sec-3',
          name: 'Improvisation',
          plannedDuration: const Duration(minutes: 35),
          position: 2,
        ),
      ],
    );

void main() {
  test('a realistic 75-minute session runs end to end in milliseconds', () {
    var state = _seventyFiveMinuteSession();
    final recorded = <CompletedAttempt>[];
    final cues = <PracticeCue>[];

    void dispatch(SessionEvent event, Duration at) {
      final transition = reduce(state, event, at);
      state = transition.next;
      for (final effect in transition.effects) {
        if (effect is RecordAttempt) recorded.add(effect.attempt);
        if (effect is PlayCue) cues.add(effect.cue);
      }
    }

    expect(state.plannedDuration, const Duration(minutes: 75));

    // Warm-up: simple mode, no exercises at all.
    dispatch(StartSession(startedAtUtc: _start), Duration.zero);
    dispatch(const Tick(), const Duration(minutes: 10));
    expect(state.status, SessionStatus.awaitingAdvance);
    expect(cues, [PracticeCue.sectionTargetReached]);

    dispatch(
      AdvanceSection(atUtc: _start.add(const Duration(minutes: 11))),
      const Duration(minutes: 11),
    );
    expect(state.currentSection.name, 'Technique');

    // Technique: two focused attempts on the same exercise.
    dispatch(
      const SelectExercise(
        slotId: 'slot-1',
        exerciseId: 'ex-1',
        exerciseName: 'Alternate Picking',
        stagedBpm: 120,
        targetDuration: Duration(minutes: 10),
        tuningLabel: 'Standard',
      ),
      const Duration(minutes: 11),
    );
    expect(recorded, isEmpty, reason: 'selection records nothing');

    dispatch(
      StartFocus(
        startedAtUtc: _start.add(const Duration(minutes: 11)),
        attemptId: 'attempt-1',
      ),
      const Duration(minutes: 11),
    );
    dispatch(const Tick(), const Duration(minutes: 21));
    expect(cues, contains(PracticeCue.exerciseTargetReached));
    expect(state.focus.status, FocusStatus.running,
        reason: 'the target cues but never stops the attempt');

    // Overrun by two minutes, then finish deliberately.
    dispatch(
      FinishFocus(endedAtUtc: _start.add(const Duration(minutes: 23))),
      const Duration(minutes: 23),
    );
    expect(recorded, hasLength(1));
    expect(recorded.single.activeDuration, const Duration(minutes: 12));
    expect(recorded.single.overrunAgainstTarget, const Duration(minutes: 2));
    expect(recorded.single.tuningSnapshot, 'Standard');
    expect(state.focus.status, FocusStatus.selected,
        reason: 'the exercise stays selected');

    // A second attempt on the same exercise starts fresh at 00:00.
    dispatch(
      StartFocus(
        startedAtUtc: _start.add(const Duration(minutes: 23)),
        attemptId: 'attempt-2',
      ),
      const Duration(minutes: 23),
    );
    dispatch(
      FinishFocus(endedAtUtc: _start.add(const Duration(minutes: 28))),
      const Duration(minutes: 28),
    );
    expect(recorded, hasLength(2));
    expect(recorded.last.activeDuration, const Duration(minutes: 5),
        reason: 'a new attempt, not a resumed one');

    // A ten-minute pause in the middle of the section.
    dispatch(const PauseSession(), const Duration(minutes: 28));
    dispatch(const ResumeSession(), const Duration(minutes: 38));

    // Technique entered at 11 with 10 minutes paused, so its 30-minute target
    // is reached at monotonic 51, not 41. Paused time never counts.
    dispatch(const Tick(), const Duration(minutes: 45));
    expect(state.status, SessionStatus.running,
        reason: 'active is 24 minutes here, still short of 30');

    dispatch(const Tick(), const Duration(minutes: 51));
    expect(state.status, SessionStatus.awaitingAdvance);

    dispatch(
      AdvanceSection(atUtc: _start.add(const Duration(minutes: 52))),
      const Duration(minutes: 52),
    );
    expect(state.currentSection.name, 'Improvisation');
    expect(state.focus.status, FocusStatus.idle,
        reason: 'focus is scoped to a section');

    dispatch(
      EndSession(endedAtUtc: _start.add(const Duration(minutes: 80))),
      const Duration(minutes: 80),
    );

    expect(state.status, SessionStatus.finished);
    expect(recorded, hasLength(2));

    // Technique: entered at 11, left at 52, of which 10 were paused.
    final technique = state.sections[1];
    expect(technique.accumulatedActive, const Duration(minutes: 31));

    // Improvisation: entered at 52, ended at 80, never reached its 35-minute
    // target, so it never cued.
    expect(state.sections[2].accumulatedActive, const Duration(minutes: 28));
    expect(
      cues.where((c) => c == PracticeCue.sectionTargetReached).length,
      2,
      reason: 'warm-up and technique cued; improvisation did not',
    );
  });

  test('a session with no exercises at all is fully valid', () {
    var state = SessionState.notStarted(
      templateId: 'tpl-2',
      templateName: 'Short Practice',
      sections: [
        SectionProgress.notStarted(
          sectionTemplateId: 'sec-1',
          name: 'Technique',
          plannedDuration: const Duration(minutes: 20),
          position: 0,
        ),
      ],
    );
    final recorded = <CompletedAttempt>[];

    void dispatch(SessionEvent event, Duration at) {
      final transition = reduce(state, event, at);
      state = transition.next;
      recorded.addAll(
        transition.effects.whereType<RecordAttempt>().map((e) => e.attempt),
      );
    }

    dispatch(StartSession(startedAtUtc: _start), Duration.zero);
    dispatch(const Tick(), const Duration(minutes: 20));
    expect(state.status, SessionStatus.awaitingAdvance);

    dispatch(
      EndSession(endedAtUtc: _start.add(const Duration(minutes: 22))),
      const Duration(minutes: 22),
    );

    expect(state.status, SessionStatus.finished);
    expect(state.sections.single.accumulatedActive,
        const Duration(minutes: 22));
    expect(recorded, isEmpty);
  });
}
