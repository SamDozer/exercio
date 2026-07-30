import 'package:meta/meta.dart';

import '../progression/progression_state.dart';

enum FocusStatus { idle, selected, running, paused }

/// Exercise focus within the active section.
///
/// Unlike sections, attempts NEVER accumulate: every Start Focus begins a fresh
/// attempt at 00:00. Returning to an exercise later produces a new attempt, and
/// history keeps both as distinct facts.
@immutable
class FocusState {
  const FocusState({
    required this.status,
    required this.pausedTotal,
    required this.targetCueEmitted,
    this.selectedSlotId,
    this.selectedExerciseId,
    this.selectedExerciseName,
    this.practiceDetailDraft,
    this.stagedBpm,
    this.targetBpm,
    this.targetDuration,
    this.tuningLabel,
    this.progression,
    this.startedAtMonotonic,
    this.startedAtUtc,
    this.pauseStartedAt,
    this.attemptId,
  });

  const FocusState.idle()
      : status = FocusStatus.idle,
        pausedTotal = Duration.zero,
        targetCueEmitted = false,
        selectedSlotId = null,
        selectedExerciseId = null,
        selectedExerciseName = null,
        practiceDetailDraft = null,
        stagedBpm = null,
        targetBpm = null,
        targetDuration = null,
        tuningLabel = null,
        progression = null,
        startedAtMonotonic = null,
        startedAtUtc = null,
        pauseStartedAt = null,
        attemptId = null;

  final FocusStatus status;

  /// Set for the duration of one attempt, cleared when it finishes.
  final String? attemptId;

  final String? selectedSlotId;
  final String? selectedExerciseId;
  final String? selectedExerciseName;

  /// Optional free text, captured before starting. Never required.
  final String? practiceDetailDraft;

  /// Preselected from progression, freely editable before Start Focus. Never
  /// changes during an active attempt.
  final int? stagedBpm;

  final int? targetBpm;
  final Duration? targetDuration;

  /// Opaque tuning label for display, snapshotted into history on finish.
  final String? tuningLabel;

  /// Derived progression status, for display only.
  final ProgressionState? progression;

  final Duration? startedAtMonotonic;
  final DateTime? startedAtUtc;
  final Duration pausedTotal;
  final Duration? pauseStartedAt;

  /// Once per attempt. Reset by each new Start Focus.
  final bool targetCueEmitted;

  bool get isActive =>
      status == FocusStatus.running || status == FocusStatus.paused;

  /// The deadline identity for the ACTIVE attempt.
  ///
  /// Derived from the attempt, never from the slot: the same slot is practised
  /// repeatedly, and a slot-derived id would let a background cue delivered
  /// during one attempt silence the next attempt's target.
  String? get deadlineId => attemptId == null ? null : 'focus:$attemptId';

  Duration activeAt(Duration now) {
    final started = startedAtMonotonic;
    if (started == null) return Duration.zero;
    final effectiveNow = pauseStartedAt ?? now;
    final active = effectiveNow - started - pausedTotal;
    return active.isNegative ? Duration.zero : active;
  }

  Duration pausedAt(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return pausedTotal;
    final open = now - pauseStart;
    return pausedTotal + (open.isNegative ? Duration.zero : open);
  }

  bool hasReachedTargetAt(Duration now) {
    final target = targetDuration;
    if (target == null) return false;
    return activeAt(now) >= target;
  }

  FocusState copyWith({
    FocusStatus? status,
    String? selectedSlotId,
    String? selectedExerciseId,
    String? selectedExerciseName,
    String? practiceDetailDraft,
    int? stagedBpm,
    int? targetBpm,
    Duration? targetDuration,
    String? tuningLabel,
    ProgressionState? progression,
    Duration? startedAtMonotonic,
    DateTime? startedAtUtc,
    Duration? pausedTotal,
    Duration? pauseStartedAt,
    bool? targetCueEmitted,
    bool clearStartedAt = false,
    bool clearPauseStartedAt = false,
    bool clearDetailDraft = false,
    bool clearStagedBpm = false,
    String? attemptId,
    bool clearAttemptId = false,
  }) {
    return FocusState(
      status: status ?? this.status,
      attemptId: clearAttemptId ? null : (attemptId ?? this.attemptId),
      selectedSlotId: selectedSlotId ?? this.selectedSlotId,
      selectedExerciseId: selectedExerciseId ?? this.selectedExerciseId,
      selectedExerciseName: selectedExerciseName ?? this.selectedExerciseName,
      practiceDetailDraft: clearDetailDraft
          ? null
          : (practiceDetailDraft ?? this.practiceDetailDraft),
      stagedBpm: clearStagedBpm ? null : (stagedBpm ?? this.stagedBpm),
      targetBpm: targetBpm ?? this.targetBpm,
      targetDuration: targetDuration ?? this.targetDuration,
      tuningLabel: tuningLabel ?? this.tuningLabel,
      progression: progression ?? this.progression,
      startedAtMonotonic:
          clearStartedAt ? null : (startedAtMonotonic ?? this.startedAtMonotonic),
      startedAtUtc: clearStartedAt ? null : (startedAtUtc ?? this.startedAtUtc),
      pausedTotal: pausedTotal ?? this.pausedTotal,
      pauseStartedAt:
          clearPauseStartedAt ? null : (pauseStartedAt ?? this.pauseStartedAt),
      targetCueEmitted: targetCueEmitted ?? this.targetCueEmitted,
    );
  }
}
