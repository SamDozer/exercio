import 'package:meta/meta.dart';

import 'focus_reducer.dart';
import 'focus_state.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';
import 'section_progress.dart';
import 'session_effect.dart';
import 'session_event.dart';
import 'session_state.dart';

@immutable
class SessionTransition {
  const SessionTransition(this.next, [this.effects = const []]);
  final SessionState next;
  final List<SessionEffect> effects;
}

/// The composed session reducer.
///
/// Section-level events drive the section machine; focus-level events drive the
/// focus machine; a tick drives both and concatenates their effects. Pure and
/// synchronous: no clock is called, no id is generated, no I/O happens.
SessionTransition reduce(
  SessionState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  return switch (event) {
    StartSession() => _start(state, event, monotonicNow),
    PauseSession() => _pause(state, monotonicNow),
    ResumeSession() => _resume(state, monotonicNow),
    // All three funnel into one command with one set of bounds checks.
    GoToSection() => _goToSection(state, monotonicNow, event.index, event.atUtc),
    AdvanceSection() => _goToSection(
        state,
        monotonicNow,
        state.currentIndex + 1,
        event.atUtc,
      ),
    PreviousSection() => _goToSection(
        state,
        monotonicNow,
        state.currentIndex - 1,
        event.atUtc,
      ),
    EndSession() => _end(state, event, monotonicNow),
    Tick() => _tick(state, monotonicNow),
    FinishFocus() => _finishFocus(state, event, monotonicNow),
    _ => _delegateToFocus(state, event, monotonicNow),
  };
}

/// The deadline identity for a section target.
///
/// Public because the app layer must be able to recognise a cue that a
/// background alarm already sounded, and suppress the audible duplicate
/// without suppressing the state transition.
String sectionDeadlineId(String sectionTemplateId) =>
    'section:$sectionTemplateId';

String _sectionDeadlineId(SectionProgress section) =>
    sectionDeadlineId(section.sectionTemplateId);

/// The scheduling effect for a section, or null when there is nothing to
/// schedule.
///
/// A revisited section whose target already sounded gets no new deadline: the
/// cue is once per section, and re-arming it would sound a second time.
SessionEffect? _scheduleSection(
  SectionProgress section,
  Duration monotonicNow,
) {
  if (section.targetCueEmitted) return null;

  final remaining = section.plannedDuration - section.activeAt(monotonicNow);
  return SchedulePracticeDeadline(
    PracticeDeadline(
      id: _sectionDeadlineId(section),
      type: PracticeDeadlineType.sectionTarget,
      atMonotonic:
          monotonicNow + (remaining.isNegative ? Duration.zero : remaining),
    ),
  );
}

SessionTransition _start(
  SessionState state,
  StartSession event,
  Duration monotonicNow,
) {
  if (state.status != SessionStatus.idle) return SessionTransition(state);

  final entered = state.currentSection.entered(monotonicNow);
  final next = state
      .withSection(state.currentIndex, entered)
      .copyWith(status: SessionStatus.running, startedAtUtc: event.startedAtUtc);

  final scheduled = _scheduleSection(entered, monotonicNow);
  return SessionTransition(next, [if (scheduled != null) scheduled]);
}

SessionTransition _pause(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.running &&
      state.status != SessionStatus.awaitingAdvance) {
    return SessionTransition(state);
  }

  final focus = focusReduce(state.focus, const PauseSession(), monotonicNow);
  final next = state
      .withSection(state.currentIndex, state.currentSection.paused(monotonicNow))
      .copyWith(status: SessionStatus.paused, focus: focus.next);

  return SessionTransition(next, [
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
    ...focus.effects,
  ]);
}

SessionTransition _resume(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.paused) return SessionTransition(state);

  final resumed = state.currentSection.resumed(monotonicNow);
  final focus = focusReduce(state.focus, const ResumeSession(), monotonicNow);

  // Derived, not stored: where we return to depends only on the clock.
  final status = resumed.hasReachedTargetAt(monotonicNow)
      ? SessionStatus.awaitingAdvance
      : SessionStatus.running;

  final next = state
      .withSection(state.currentIndex, resumed)
      .copyWith(status: status, focus: focus.next);

  final effects = <SessionEffect>[...focus.effects];
  if (status == SessionStatus.running) {
    // Rescheduled from the REMAINING active time, so a long pause does not
    // shorten the section.
    final scheduled = _scheduleSection(resumed, monotonicNow);
    if (scheduled != null) effects.add(scheduled);
  }
  return SessionTransition(next, effects);
}

/// Advance and previous share everything except the index arithmetic.
/// Moves to [targetIndex]. The single navigation pathway.
///
/// Out of range is a **no-op**, never a clamp and never a session ending:
///
/// - `currentIndex + 1` past the last section used to set `status: finished`,
///   so tapping Next on the final section silently ended the session without
///   writing any history and froze the timer.
/// - `currentIndex - 1` at the first section used to clamp to 0 and "navigate"
///   to itself, folding the section and auto-finishing the running attempt.
///
/// Ending a session is an explicit act. Navigation never performs it.
SessionTransition _goToSection(
  SessionState state,
  Duration monotonicNow,
  int targetIndex,
  DateTime atUtc,
) {
  if (state.status == SessionStatus.idle ||
      state.status == SessionStatus.finished) {
    return SessionTransition(state);
  }
  if (targetIndex < 0 || targetIndex >= state.sections.length) {
    return SessionTransition(state);
  }
  if (targetIndex == state.currentIndex) {
    return SessionTransition(state);
  }

  final effects = <SessionEffect>[
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
  ];

  // Explicit navigation is sufficient intent: never block on Finish Focus.
  // Exactly once, because this is the only path that can auto-finish.
  if (state.focus.isActive) {
    effects.addAll(focusAutoFinishEffects(state.focus, atUtc, monotonicNow));
  }

  final folded = state.currentSection.folded(monotonicNow);
  var next = state.withSection(state.currentIndex, folded);

  // A revisit resumes accumulated time; it does not restart the section.
  final entered = next.sections[targetIndex].entered(monotonicNow);
  next = next.withSection(targetIndex, entered).copyWith(
        currentIndex: targetIndex,
        // A section whose target already passed is re-entered as overrunning,
        // not as fresh.
        status: entered.hasReachedTargetAt(monotonicNow)
            ? SessionStatus.awaitingAdvance
            : SessionStatus.running,
        // Focus is scoped to a section; a revisit starts with no selection.
        focus: const FocusState.idle(),
        autoAdvancePending: false,
      );

  final scheduled = _scheduleSection(entered, monotonicNow);
  if (scheduled != null) effects.add(scheduled);
  return SessionTransition(next, effects);
}

SessionTransition _end(
  SessionState state,
  EndSession event,
  Duration monotonicNow,
) {
  if (state.status == SessionStatus.idle ||
      state.status == SessionStatus.finished) {
    return SessionTransition(state);
  }

  final effects = <SessionEffect>[
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
  ];

  if (state.focus.isActive) {
    effects.addAll(
      focusAutoFinishEffects(state.focus, event.endedAtUtc, monotonicNow),
    );
  }

  final next = state
      .withSection(state.currentIndex, state.currentSection.folded(monotonicNow))
      .copyWith(
        status: SessionStatus.finished,
        focus: const FocusState.idle(),
        autoAdvancePending: false,
      );

  return SessionTransition(next, effects);
}

SessionTransition _tick(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.running &&
      state.status != SessionStatus.awaitingAdvance) {
    return SessionTransition(state);
  }

  final focus = focusReduce(state.focus, const Tick(), monotonicNow);
  var next = state.copyWith(focus: focus.next);
  final effects = <SessionEffect>[...focus.effects];

  final section = state.currentSection;
  final reached = section.hasReachedTargetAt(monotonicNow);

  if (!reached || section.targetCueEmitted) {
    return SessionTransition(next, effects);
  }

  next = next.withSection(state.currentIndex, section.withTargetCueEmitted());
  effects.add(const PlayCue(PracticeCue.sectionTargetReached));

  if (next.completionMode == SectionCompletionMode.manual) {
    return SessionTransition(
      next.copyWith(status: SessionStatus.awaitingAdvance),
      effects,
    );
  }

  // Auto-advance must never interrupt a running attempt.
  if (next.focus.isActive) {
    return SessionTransition(
      next.copyWith(
        status: SessionStatus.awaitingAdvance,
        autoAdvancePending: true,
      ),
      effects,
    );
  }

  // The last section has nowhere to advance to. The cue still sounds and the
  // timer keeps running; ending stays an explicit act.
  if (next.isLastSection) {
    return SessionTransition(
      next.copyWith(status: SessionStatus.awaitingAdvance),
      effects,
    );
  }

  // No attempt is running, so nothing needs auto-finishing and the instant is
  // never used.
  final advanced = _goToSection(
    next,
    monotonicNow,
    next.currentIndex + 1,
    next.startedAtUtc ?? DateTime.utc(1970),
  );
  return SessionTransition(advanced.next, [...effects, ...advanced.effects]);
}

SessionTransition _finishFocus(
  SessionState state,
  FinishFocus event,
  Duration monotonicNow,
) {
  final focus = focusReduce(state.focus, event, monotonicNow);
  var next = state.copyWith(focus: focus.next);
  final effects = <SessionEffect>[...focus.effects];

  if (!state.autoAdvancePending) return SessionTransition(next, effects);

  // The deferred advance happens now that the attempt is complete.
  next = next.copyWith(autoAdvancePending: false);
  final advanced = _goToSection(
    next,
    monotonicNow,
    next.currentIndex + 1,
    event.endedAtUtc,
  );
  return SessionTransition(advanced.next, [...effects, ...advanced.effects]);
}

SessionTransition _delegateToFocus(
  SessionState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  final focus = focusReduce(state.focus, event, monotonicNow);
  return SessionTransition(state.copyWith(focus: focus.next), focus.effects);
}
