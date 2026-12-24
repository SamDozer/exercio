import 'package:meta/meta.dart';

/// Which optional practice fields the user wants to see.
///
/// **Visibility only.** Turning a field off stops the app showing or asking for
/// it; it never deletes anything. Turn it back on and every value recorded
/// while it was hidden is still there. That rule is what makes these safe to
/// toggle freely.
@immutable
class PracticeFields {
  const PracticeFields({
    this.targetBpm = true,
    this.currentBpm = true,
    this.progressGraph = true,
    this.streak = true,
    this.difficulty = true,
    this.tags = true,
    this.videoReference = false,
    this.techniquesTrained = true,
    this.fatigueRating = false,
    this.qualityScore = true,
    this.outcomeRating = true,
    this.breakReminder = true,
  });

  /// The shipped defaults: useful without being cluttered.
  static const defaults = PracticeFields();

  // Tempo
  final bool targetBpm;
  final bool currentBpm;
  final bool progressGraph;
  final bool streak;

  // Exercise info
  final bool difficulty;
  final bool tags;
  final bool videoReference;
  final bool techniquesTrained;

  // After practice
  final bool fatigueRating;
  final bool qualityScore;

  /// Clean / Shaky / Failed.
  ///
  /// May be turned off like anything else. Attempts then stay unrated, and
  /// tempo progression — which counts clean attempts — simply stops advancing.
  /// The user is told that in settings rather than prevented.
  final bool outcomeRating;

  /// Whether a break is suggested after a long stretch of playing.
  final bool breakReminder;

  /// Whether anything at all is asked after an attempt.
  ///
  /// With every rating off, finishing an attempt simply records it and moves
  /// on — no prompt at all, and attempts stay unrated.
  bool get showsAnyRating => outcomeRating || qualityScore || fatigueRating;

  PracticeFields copyWith({
    bool? targetBpm,
    bool? currentBpm,
    bool? progressGraph,
    bool? streak,
    bool? difficulty,
    bool? tags,
    bool? videoReference,
    bool? techniquesTrained,
    bool? fatigueRating,
    bool? qualityScore,
    bool? outcomeRating,
    bool? breakReminder,
  }) {
    return PracticeFields(
      targetBpm: targetBpm ?? this.targetBpm,
      currentBpm: currentBpm ?? this.currentBpm,
      progressGraph: progressGraph ?? this.progressGraph,
      streak: streak ?? this.streak,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags,
      videoReference: videoReference ?? this.videoReference,
      techniquesTrained: techniquesTrained ?? this.techniquesTrained,
      fatigueRating: fatigueRating ?? this.fatigueRating,
      qualityScore: qualityScore ?? this.qualityScore,
      outcomeRating: outcomeRating ?? this.outcomeRating,
      breakReminder: breakReminder ?? this.breakReminder,
    );
  }

  /// Stored as one compact string of flags, so adding a field later is a
  /// default rather than a migration.
  String toStorage() => [
        if (targetBpm) 'targetBpm',
        if (currentBpm) 'currentBpm',
        if (progressGraph) 'progressGraph',
        if (streak) 'streak',
        if (difficulty) 'difficulty',
        if (tags) 'tags',
        if (videoReference) 'videoReference',
        if (techniquesTrained) 'techniquesTrained',
        if (fatigueRating) 'fatigueRating',
        if (qualityScore) 'qualityScore',
        if (outcomeRating) 'outcomeRating',
        // Written when off: settings saved before this existed have no flag
        // for it, and must read as on.
        if (!breakReminder) 'breakReminderOff',
      ].join(',');

  /// Reads the stored flags.
  ///
  /// A null or empty value means "never saved", which takes the defaults — not
  /// "everything off", which would hide the whole app on first launch.
  static PracticeFields fromStorage(String? stored) {
    if (stored == null) return defaults;
    final trimmed = stored.trim();
    if (trimmed.isEmpty) {
      return const PracticeFields(
          targetBpm: false,
          currentBpm: false,
          progressGraph: false,
          streak: false,
          difficulty: false,
          tags: false,
          videoReference: false,
          techniquesTrained: false,
          fatigueRating: false,
          qualityScore: false,
          outcomeRating: false,
      );
    }

    final on = trimmed.split(',').map((f) => f.trim()).toSet();
    return PracticeFields(
      targetBpm: on.contains('targetBpm'),
      currentBpm: on.contains('currentBpm'),
      progressGraph: on.contains('progressGraph'),
      streak: on.contains('streak'),
      difficulty: on.contains('difficulty'),
      tags: on.contains('tags'),
      videoReference: on.contains('videoReference'),
      techniquesTrained: on.contains('techniquesTrained'),
      fatigueRating: on.contains('fatigueRating'),
      qualityScore: on.contains('qualityScore'),
      outcomeRating: on.contains('outcomeRating'),
      breakReminder: !on.contains('breakReminderOff'),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is PracticeFields && other.toStorage() == toStorage();

  @override
  int get hashCode => toStorage().hashCode;
}
