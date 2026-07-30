import 'package:meta/meta.dart';

import 'completed_attempt.dart';
import 'focus_state.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';
import 'session_effect.dart';
import 'session_event.dart';

@immutable
class FocusTransition {
  const FocusTransition(this.next, [this.effects = const []]);
  final FocusState next;
  final List<SessionEffect> effects;
}

/// Reduces exercise focus within the active section.
///
/// Scoped deliberately: this never sees `SessionState`. The composition in
/// `session_reducer.dart` wires the two together.
FocusTransition focusReduce(
  FocusState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  return switch (event) {
    SelectExercise() => _select(state, event),
    ClearSelection() => const FocusTransition(FocusState.idle()),
    SetDetailDraft() => FocusTransition(
        state.copyWith(
          practiceDetailDraft: event.text,
          clearDetailDraft: event.text == null,
        ),
      ),
    SetStagedBpm() => _setStagedBpm(state, event),
    StartFocus() => _start(state, event, monotonicNow),
    FinishFocus() => _finish(state, event, monotonicNow),
    PauseSession() => _pause(state, monotonicNow),
    ResumeSession() => _resume(state, monotonicNow),
    Tick() => _tick(state, monotonicNow),
    _ => FocusTransition(state),
  };
}

/// Selection is inert: no timer, no audio, no BPM change, no record.
FocusTransition _select(FocusState state, SelectExercise event) {
  if (state.isActive) return FocusTransition(state);

  return FocusTransition(
    FocusState(
      status: FocusStatus.selected,
      selectedSlotId: event.slotId,
      selectedExerciseId: event.exerciseId,
      selectedExerciseName: event.exerciseName,
      stagedBpm: event.stagedBpm,
      targetBpm: event.targetBpm,
      targetDuration: event.targetDuration,
      tuningLabel: event.tuningLabel,
      progression: event.progression,
      pausedTotal: Duration.zero,
      targetCueEmitted: false,
    ),
  );
}

/// The staged tempo is editable only before an attempt starts. Tempo never
/// changes during an active attempt.
FocusTransition _setStagedBpm(FocusState state, SetStagedBpm event) {
  if (state.isActive) return FocusTransition(state);
  return FocusTransition(
    state.copyWith(stagedBpm: event.bpm, clearStagedBpm: event.bpm == null),
  );
}

FocusTransition _start(
  FocusState state,
  StartFocus event,
  Duration monotonicNow,
) {
  // One attempt at a time.
  if (state.status != FocusStatus.selected) return FocusTransition(state);

  final next = state.copyWith(
    status: FocusStatus.running,
    attemptId: event.attemptId,
    startedAtMonotonic: monotonicNow,
    startedAtUtc: event.startedAtUtc,
    pausedTotal: Duration.zero,
    targetCueEmitted: false,
    clearPauseStartedAt: true,
  );

  final target = state.targetDuration;
  // The id of the attempt just started, not of the selection.
  final deadlineId = next.deadlineId;
  if (target == null || deadlineId == null) return FocusTransition(next);

  return FocusTransition(next, [
    SchedulePracticeDeadline(
      PracticeDeadline(
        id: deadlineId,
        type: PracticeDeadlineType.exerciseTarget,
        atMonotonic: monotonicNow + target,
      ),
    ),
  ]);
}

FocusTransition _finish(
  FocusState state,
  FinishFocus event,
  Duration monotonicNow,
) {
  if (!state.isActive) return FocusTransition(state);
  return FocusTransition(
    _toSelected(state),
    _finishEffects(state, event.endedAtUtc, monotonicNow),
  );
}

/// Shared by explicit Finish Focus and by the auto-finish the composition
/// performs on section navigation.
List<SessionEffect> _finishEffects(
  FocusState state,
  DateTime endedAtUtc,
  Duration monotonicNow,
) {
  final effects = <SessionEffect>[
    RecordAttempt(
      CompletedAttempt(
        exerciseId: state.selectedExerciseId,
        exerciseSlotId: state.selectedSlotId,
        exerciseNameSnapshot: state.selectedExerciseName ?? 'Unknown exercise',
        targetDuration: state.targetDuration,
        activeDuration: state.activeAt(monotonicNow),
        pausedDuration: state.pausedAt(monotonicNow),
        bpmUsed: state.stagedBpm,
        targetBpm: state.targetBpm,
        tuningSnapshot: state.tuningLabel,
        startedAtUtc: state.startedAtUtc ?? endedAtUtc,
        endedAtUtc: endedAtUtc,
        practiceDetailDraft: state.practiceDetailDraft,
      ),
    ),
  ];

  final deadlineId = state.deadlineId;
  if (deadlineId != null && state.targetDuration != null) {
    effects.add(CancelPracticeDeadline(deadlineId));
  }
  return effects;
}

/// Returns to `selected`, keeping the exercise chosen so the next Start Focus
/// creates a fresh attempt.
FocusState _toSelected(FocusState state) => FocusState(
      status: FocusStatus.selected,
      // The attempt is over: its identity must not leak into the next one.
      selectedSlotId: state.selectedSlotId,
      selectedExerciseId: state.selectedExerciseId,
      selectedExerciseName: state.selectedExerciseName,
      stagedBpm: state.stagedBpm,
      targetBpm: state.targetBpm,
      targetDuration: state.targetDuration,
      tuningLabel: state.tuningLabel,
      progression: state.progression,
      pausedTotal: Duration.zero,
      targetCueEmitted: false,
    );

FocusTransition _pause(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.running) return FocusTransition(state);

  final next =
      state.copyWith(status: FocusStatus.paused, pauseStartedAt: monotonicNow);

  // A background deadline counts elapsed time, not ACTIVE time. Left armed, it
  // would sound while the attempt is paused.
  final deadlineId = state.deadlineId;
  if (deadlineId == null || state.targetDuration == null) {
    return FocusTransition(next);
  }
  return FocusTransition(next, [CancelPracticeDeadline(deadlineId)]);
}

FocusTransition _resume(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.paused) return FocusTransition(state);
  final pauseStart = state.pauseStartedAt;
  if (pauseStart == null) return FocusTransition(state);

  final span = monotonicNow - pauseStart;
  final next = state.copyWith(
    status: FocusStatus.running,
    pausedTotal: state.pausedTotal + (span.isNegative ? Duration.zero : span),
    clearPauseStartedAt: true,
  );

  final target = state.targetDuration;
  final deadlineId = state.deadlineId;
  if (target == null || deadlineId == null || state.targetCueEmitted) {
    return FocusTransition(next);
  }

  // Rearmed for the time still owed, so pausing never shortens the attempt.
  final remaining = target - next.activeAt(monotonicNow);
  return FocusTransition(next, [
    SchedulePracticeDeadline(
      PracticeDeadline(
        id: deadlineId,
        type: PracticeDeadlineType.exerciseTarget,
        atMonotonic:
            monotonicNow + (remaining.isNegative ? Duration.zero : remaining),
      ),
    ),
  ]);
}

/// Reaching the target cues once and changes nothing else: no stop, no exercise
/// switch, no section advance.
FocusTransition _tick(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.running) return FocusTransition(state);
  if (state.targetCueEmitted) return FocusTransition(state);
  if (!state.hasReachedTargetAt(monotonicNow)) return FocusTransition(state);

  return FocusTransition(
    state.copyWith(targetCueEmitted: true),
    const [PlayCue(PracticeCue.exerciseTargetReached)],
  );
}

/// Exposed for the composition, which auto-finishes an attempt when the user
/// navigates away.
List<SessionEffect> focusAutoFinishEffects(
  FocusState state,
  DateTime endedAtUtc,
  Duration monotonicNow,
) =>
    _finishEffects(state, endedAtUtc, monotonicNow);

/// Exposed for the composition: the state an auto-finished attempt leaves
/// behind.
FocusState focusAfterFinish(FocusState state) => _toSelected(state);
