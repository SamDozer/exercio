import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import 'tempo_progression_policy.dart';

/// A reusable practice exercise, shared across every session template.
///
/// There is deliberately NO current-BPM field: current tempo is derived from
/// attempt history so two routines cannot corrupt each other's progress.
@immutable
class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.lifecycle,
    this.description,
    this.instructions,
    this.defaultBpm,
    this.targetBpm,
    this.defaultFocusDuration,
    this.defaultProgression,
    this.defaultTuningLabel,
  });

  final String id;
  final String name;
  final String? description;
  final String? instructions;
  final int? defaultBpm;
  final int? targetBpm;
  final Duration? defaultFocusDuration;
  final TempoProgressionPolicy? defaultProgression;

  /// Free-text tuning label, e.g. 'Standard', 'Drop D', 'D A D G A D'.
  ///
  /// Descriptive only. The application never parses, validates, normalises, or
  /// detects tuning — see Method §3.1.
  final String? defaultTuningLabel;

  final Lifecycle lifecycle;
}
