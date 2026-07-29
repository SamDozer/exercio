import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import 'tempo_progression_policy.dart';

/// Placement of a shared exercise inside one section template.
///
/// Per-context configuration lives here, so the same exercise can carry
/// different tempo goals in different templates without being duplicated.
@immutable
class ExerciseSlot {
  const ExerciseSlot({
    required this.id,
    required this.sectionTemplateId,
    required this.exerciseId,
    required this.position,
    required this.lifecycle,
    this.bpmOverride,
    this.targetBpmOverride,
    this.focusTargetDuration,
    this.progressionOverride,
    this.tuningOverride,
  });

  final String id;
  final String sectionTemplateId;
  final String exerciseId;
  final int position;

  final int? bpmOverride;
  final int? targetBpmOverride;

  /// Optional focus target for one attempt. Never drives the section timer.
  final Duration? focusTargetDuration;

  /// Replaces the exercise default entirely when present — never merged.
  final TempoProgressionPolicy? progressionOverride;

  final String? tuningOverride;

  final Lifecycle lifecycle;
}
