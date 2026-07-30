import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

/// Everything the practice screen shows about the selected exercise that is
/// not part of the session itself.
///
/// All of it is derived or stored metadata; none of it is session state. It is
/// loaded once per selection rather than per tick, so a 1 Hz refresh never
/// touches the database.
@immutable
class ExerciseInsight {
  const ExerciseInsight({
    required this.summary,
    this.difficulty,
    this.tags = const [],
    this.techniques = const [],
    this.videoUrl,
    this.videoLabel,
  });

  static const empty =
      ExerciseInsight(summary: ExerciseProgressSummary.empty);

  final ExerciseProgressSummary summary;
  final int? difficulty;
  final List<String> tags;
  final List<String> techniques;
  final String? videoUrl;
  final String? videoLabel;
}

/// Loads the insight for one placement.
///
/// A function rather than an interface so the practice controller depends on
/// nothing new, and tests can supply a literal.
typedef ExerciseInsightLoader = Future<ExerciseInsight> Function({
  required String exerciseId,
  required String exerciseSlotId,
  TempoProgressionPolicy? policy,
});
