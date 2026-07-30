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
    this.difficulty,
    this.videoUrl,
    this.videoLabel,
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

  /// How hard the user finds this, 1 (easiest) to 5 (hardest). Optional.
  ///
  /// **Descriptive only.** Difficulty never alters progression, tempo, or any
  /// recommendation — it is a note to the user, not an input to the machine.
  final int? difficulty;

  /// An optional reference to watch, e.g. a lesson video.
  ///
  /// Stored as text and opened externally. Nothing is downloaded, embedded or
  /// cached, and an unopenable link is a shrug rather than a crash.
  final String? videoUrl;
  final String? videoLabel;

  /// Whether [difficulty] is absent or in range. Out of range is rejected at
  /// the repository boundary rather than silently clamped.
  static bool isValidDifficulty(int? value) =>
      value == null || (value >= 1 && value <= 5);

  /// Whether [videoUrl] is absent or something safe to hand to the platform.
  ///
  /// Deliberately strict about the scheme: only http(s) is ever opened, so a
  /// stored `javascript:` or `file:` reference can never be launched.
  static bool isValidVideoUrl(String? value) {
    if (value == null || value.trim().isEmpty) return true;
    final parsed = Uri.tryParse(value.trim());
    if (parsed == null || !parsed.hasAuthority) return false;
    return parsed.scheme == 'https' || parsed.scheme == 'http';
  }

  final Lifecycle lifecycle;
}
