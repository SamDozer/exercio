import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import '../progression/attempt_outcome.dart';

/// 'How did it go?' — the user's judgement of one attempt.
///
/// At most one active assessment per attempt. Its absence is exactly equivalent
/// to [AttemptOutcome.unrated], so un-rating soft-deletes the assessment.
@immutable
class AttemptAssessment {
  const AttemptAssessment({
    required this.id,
    required this.exerciseAttemptId,
    required this.outcome,
    required this.lifecycle,
    this.fatigueRating,
    this.qualityScore,
  });

  final String id;
  final String exerciseAttemptId;
  final AttemptOutcome outcome;

  /// How tired the player was for THIS attempt, 1 (fresh) to 5 (exhausted).
  ///
  /// Belongs to the attempt, never to the exercise: the same exercise is easy
  /// when fresh and brutal at the end of an hour.
  final int? fatigueRating;

  /// Cleanliness and control for THIS attempt, 1 (very rough) to 5 (controlled).
  ///
  /// Deliberately separate from [outcome]. A Clean attempt at a crawl and a
  /// Clean attempt at tempo are not the same thing, and quality 5 does not mean
  /// Clean — the two answer different questions.
  final int? qualityScore;

  static bool isValidRating(int? value) =>
      value == null || (value >= 1 && value <= 5);

  final Lifecycle lifecycle;
}
