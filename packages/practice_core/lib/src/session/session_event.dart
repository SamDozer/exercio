import 'package:meta/meta.dart';

import '../progression/progression_state.dart';

/// Everything that can happen to a practice session.
///
/// Wall-clock instants arrive here as payloads, so no reducer ever calls a
/// clock.
@immutable
sealed class SessionEvent {
  const SessionEvent();
}

// --- session level -------------------------------------------------------

final class StartSession extends SessionEvent {
  const StartSession({required this.startedAtUtc});
  final DateTime startedAtUtc;
}

final class PauseSession extends SessionEvent {
  const PauseSession();
}

final class ResumeSession extends SessionEvent {
  const ResumeSession();
}

final class AdvanceSection extends SessionEvent {
  const AdvanceSection({required this.atUtc});

  /// Used only if a running attempt must be auto-finished. Wall-clock instants
  /// arrive as payloads so no reducer ever calls a clock.
  final DateTime atUtc;
}

final class PreviousSection extends SessionEvent {
  const PreviousSection({required this.atUtc});

  /// Used only if a running attempt must be auto-finished.
  final DateTime atUtc;
}

final class EndSession extends SessionEvent {
  const EndSession({required this.endedAtUtc});
  final DateTime endedAtUtc;
}

/// Recomputes derivations and emits any cue whose moment has arrived.
/// Idempotent: the same monotonic value yields the same state and no repeated
/// effects.
final class Tick extends SessionEvent {
  const Tick();
}

// --- focus level ---------------------------------------------------------

/// Selects an exercise. Deliberately inert: starts no timer, touches no audio,
/// changes no BPM, records nothing.
final class SelectExercise extends SessionEvent {
  const SelectExercise({
    required this.slotId,
    required this.exerciseId,
    required this.exerciseName,
    this.stagedBpm,
    this.targetBpm,
    this.targetDuration,
    this.tuningLabel,
    this.progression,
  });

  final String slotId;
  final String exerciseId;
  final String exerciseName;

  /// Preselected tempo for the next attempt, typically
  /// `ProgressionState.recommendedNextBpm`. Remains editable until Start Focus.
  final int? stagedBpm;

  final int? targetBpm;
  final Duration? targetDuration;
  final String? tuningLabel;

  /// Derived progression status, for display only.
  final ProgressionState? progression;
}

final class ClearSelection extends SessionEvent {
  const ClearSelection();
}

final class SetDetailDraft extends SessionEvent {
  const SetDetailDraft(this.text);
  final String? text;
}

/// Overrides the preselected tempo before starting. Still inert.
final class SetStagedBpm extends SessionEvent {
  const SetStagedBpm(this.bpm);
  final int? bpm;
}

/// The ONLY trigger for audio side effects.
/// The one navigation command.
///
/// Next, Previous and any future direct section tap all become this, so there
/// is a single set of bounds checks and a single set of transition rules
/// rather than one algorithm per button.
final class GoToSection extends SessionEvent {
  const GoToSection({required this.index, required this.atUtc});

  /// Rejected unless `0 <= index < sections.length`. Out of range is a no-op,
  /// never a clamp: clamping made Previous at the first section navigate to
  /// itself and silently end the running attempt.
  final int index;

  /// Timestamps an attempt that navigation auto-finishes.
  final DateTime atUtc;
}

final class StartFocus extends SessionEvent {
  const StartFocus({required this.startedAtUtc, required this.attemptId});

  final DateTime startedAtUtc;

  /// Identity for THIS attempt.
  ///
  /// Supplied by the caller because the reducer generates no ids. It makes the
  /// focus deadline unique per attempt: a slot is practised many times, so a
  /// slot-derived deadline id would let a background cue from one attempt
  /// suppress the next attempt's cue.
  final String attemptId;
}

/// Records the attempt and returns to `selected`, keeping the exercise chosen
/// so the next Start Focus begins a fresh attempt at 00:00.
final class FinishFocus extends SessionEvent {
  const FinishFocus({required this.endedAtUtc});
  final DateTime endedAtUtc;
}
