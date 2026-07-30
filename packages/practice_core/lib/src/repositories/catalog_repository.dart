import '../content/practice_tag.dart';
import '../progression/attempt_outcome.dart';

/// One point on an exercise's progress graph.
///
/// Derived from attempt history on demand. Nothing here is ever stored: editing
/// an old rating changes the graph, which is only true if the graph is computed
/// from the ratings rather than saved alongside them.
class ProgressPoint {
  const ProgressPoint({
    required this.at,
    required this.bpm,
    required this.outcome,
  });

  final DateTime at;
  final int bpm;
  final AttemptOutcome outcome;
}

/// Everything an exercise card shows that is computed rather than stored.
///
/// Fetched in one call per context, so drawing a card never fans out into a
/// query per figure.
class ExerciseProgressSummary {
  const ExerciseProgressSummary({
    required this.points,
    required this.cleanStreak,
    this.currentBpm,
    this.targetBpm,
  });

  static const empty = ExerciseProgressSummary(points: [], cleanStreak: 0);

  /// Oldest first, only attempts that recorded a tempo.
  final List<ProgressPoint> points;

  /// Consecutive clean attempts at the current tempo, using the same walk the
  /// progression evaluator uses. Never stored.
  final int cleanStreak;

  /// The tempo to work at now: the progression recommendation when a policy
  /// exists, otherwise the most recent tempo actually used.
  final int? currentBpm;

  /// Where the progression is heading, when one is configured.
  final int? targetBpm;

  bool get hasGraph => points.length >= 2;
  bool get isEmpty => points.isEmpty && cleanStreak == 0 && currentBpm == null;
}

/// Tags and catalog associations for exercises.
///
/// Separate from [ContentRepository] because these are relationships around
/// content rather than the content itself, and because the practice screen
/// wants them summarised rather than row by row.
abstract interface class CatalogRepository {
  /// Every tag ever created, ordered by display name.
  Future<List<PracticeTag>> listTags();

  /// Finds or creates a tag for [displayName], matching case-insensitively.
  ///
  /// Returns the existing tag when one matches, so "Metal" and "metal" never
  /// become two.
  Future<PracticeTag> ensureTag(String displayName);

  Future<List<PracticeTag>> tagsFor(String exerciseId);

  /// Replaces an exercise's tags wholesale.
  Future<void> setTagsFor(String exerciseId, List<String> displayNames);

  /// The catalog topic ids an exercise is linked to.
  Future<List<String>> topicsFor(String exerciseId);

  Future<void> setTopicsFor(String exerciseId, List<String> topicIds);

  /// Exercises already linked to [topicId], so choosing a topic twice reuses
  /// the exercise rather than creating endless duplicates.
  Future<List<String>> exerciseIdsForTopic(String topicId);

  /// Exercise ids carrying any of [displayNames], for tag search.
  Future<List<String>> exerciseIdsForTags(List<String> displayNames);
}
