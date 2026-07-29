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
  });

  final String id;
  final String exerciseAttemptId;
  final AttemptOutcome outcome;
  final Lifecycle lifecycle;
}
