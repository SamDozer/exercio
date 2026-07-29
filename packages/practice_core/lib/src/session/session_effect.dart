import 'package:meta/meta.dart';

import 'completed_attempt.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';

/// Something the app must do as a result of a state transition.
///
/// The reducer never performs these. It describes them, and the app layer
/// interprets them — which is how `practice_core` stays free of audio,
/// persistence, and platform dependencies.
@immutable
sealed class SessionEffect {
  const SessionEffect();
}

final class PlayCue extends SessionEffect {
  const PlayCue(this.cue);
  final PracticeCue cue;

  @override
  bool operator ==(Object other) => other is PlayCue && other.cue == cue;

  @override
  int get hashCode => cue.hashCode;

  @override
  String toString() => 'PlayCue(${cue.name})';
}

final class SchedulePracticeDeadline extends SessionEffect {
  const SchedulePracticeDeadline(this.deadline);
  final PracticeDeadline deadline;

  @override
  bool operator ==(Object other) =>
      other is SchedulePracticeDeadline && other.deadline == deadline;

  @override
  int get hashCode => deadline.hashCode;

  @override
  String toString() => 'SchedulePracticeDeadline($deadline)';
}

final class CancelPracticeDeadline extends SessionEffect {
  const CancelPracticeDeadline(this.deadlineId);
  final String deadlineId;

  @override
  bool operator ==(Object other) =>
      other is CancelPracticeDeadline && other.deadlineId == deadlineId;

  @override
  int get hashCode => deadlineId.hashCode;

  @override
  String toString() => 'CancelPracticeDeadline($deadlineId)';
}

final class RecordAttempt extends SessionEffect {
  const RecordAttempt(this.attempt);
  final CompletedAttempt attempt;

  @override
  String toString() =>
      'RecordAttempt(${attempt.exerciseNameSnapshot}, '
      '${attempt.activeDuration.inSeconds}s)';
}
