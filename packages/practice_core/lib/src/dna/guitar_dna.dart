import 'package:meta/meta.dart';

import 'player_answers.dart';
import 'practice_way.dart';

/// What the player wants to be said about them in three years.
enum Mission {
  techniqueUnreal,
  solosTellStories,
  ridiculousGroove,
  phrasingGoosebumps,
  fretboardInsideOut,
  improviseOverAnything,
  incredibleTone,
}

/// Where the player is now, described by what it feels like rather than by a
/// level.
///
/// Deliberately not beginner/intermediate/advanced: those labels tell a player
/// how to feel about themselves rather than what to practise.
enum ExperienceProfile {
  findingNotes,
  scaleKnowledgeDisconnected,
  technicalButUnmusical,
  repetitiveImproviser,
  plateaued,
}

/// The thing that annoys them most. One answer, strongly weighted.
enum Weakness {
  timing,
  speed,
  bends,
  vibrato,
  ear,
  theory,
  improvisation,
  memorizing,
  rhythm,
  chords,
}

/// The one thing they would fix overnight.
enum DreamSkill {
  lightningSpeed,
  perfectEar,
  knowTheFretboard,
  improvise,
  writeSongs,
  playByFeel,
  playClean,
  understandTheory,
}

/// Musical worlds that pull at them.
///
/// **Affinities, not classifications.** Nothing in the app ever tells a player
/// they "are" a metal guitarist.
enum MusicalStyle {
  progressive,
  fusion,
  jazz,
  rock,
  blues,
  metal,
  neoSoul,
  country,
  funk,
  classical,
  ambient,
}

/// One inspiration the player chose, and why.
///
/// [customName] carries a guitarist who is not in the built-in registry: the
/// recommendation system must never require a celebrity to be shipped with the
/// app. A custom choice uses the general trait set instead of an authored one.
@immutable
class InspirationSelection {
  const InspirationSelection({
    required this.inspirationId,
    this.customName,
    this.traitIds = const [],
  });

  /// Reading a stored row, where the name may or may not be there.
  const InspirationSelection.stored({
    required this.inspirationId,
    required String? customDisplayNameOrNull,
    this.traitIds = const [],
  }) : customName = customDisplayNameOrNull;

  /// A registry id, or [customInspirationId] for a typed name.
  final String inspirationId;

  /// The name the player typed, kept so a retired preset never loses it.
  final String? customName;

  final List<String> traitIds;

  /// True for anything the player typed in themselves.
  ///
  /// A prefix rather than an equality test: several typed guitarists must be
  /// able to coexist, so each carries its own suffixed id.
  bool get isCustom => inspirationId.startsWith(customInspirationId);

  static const String customInspirationId = 'inspiration:custom';
}

/// Everything the player told us, plus the snapshot it produced.
///
/// The **answers are authoritative**; [computedCategoryWeights] is a cached
/// result kept for reproducibility and for showing a profile whose presets have
/// since changed. Recomputing from the answers always wins.
@immutable
class GuitarDNAProfile {
  const GuitarDNAProfile({
    required this.id,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.mission,
    required this.sessionDurationMinutes,
    required this.daysPerWeek,
    required this.experience,
    required this.weakness,
    required this.dreamSkill,
    this.inspirations = const [],
    this.styles = const [],
    this.computedCategoryWeights = const {},
    this.generatedPathName,
    this.generatedSummary,
    this.guitar,
    this.playedWith,
    this.cleanSkills,
    this.problem,
    this.comingUp,
    this.currentSong,
    this.backAfterBreak = false,
    this.stretchesBother = false,
    this.practiceWay,
  });

  final String id;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  final Mission mission;
  final List<InspirationSelection> inspirations;
  final int sessionDurationMinutes;
  final int daysPerWeek;
  final ExperienceProfile experience;
  final Weakness weakness;
  final List<MusicalStyle> styles;
  final DreamSkill dreamSkill;

  /// A snapshot of the last computation, by catalog category id.
  final Map<String, double> computedCategoryWeights;

  /// A descriptive label, never a classification of the player.
  final String? generatedPathName;
  final String? generatedSummary;

  // Everything below is optional. Null means "not asked", and a profile with
  // none of it produces the routine it always did.

  final GuitarType? guitar;
  final PlayedWith? playedWith;

  /// Null means not asked. Empty means asked, and none of them yet.
  final List<CleanSkill>? cleanSkills;

  final PracticeProblem? problem;
  final ComingUp? comingUp;

  /// The song being learned, as the player typed it.
  final String? currentSong;

  final bool backAfterBreak;
  final bool stretchesBother;

  /// Null means a mixed routine.
  final PracticeWay? practiceWay;

  static const int maxSongLength = 80;

  SkillLevel? get skillLevel {
    final skills = cleanSkills;
    return skills == null ? null : SkillLevel.forCount(skills.toSet().length);
  }

  bool get handsNeedCare => backAfterBreak || stretchesBother;

  /// At most three inspirations: past that the averaging stops meaning much,
  /// and the choice stops being a choice.
  static const int maxInspirations = 3;

  GuitarDNAProfile copyWith({
    DateTime? updatedAtUtc,
    Mission? mission,
    List<InspirationSelection>? inspirations,
    int? sessionDurationMinutes,
    int? daysPerWeek,
    ExperienceProfile? experience,
    Weakness? weakness,
    List<MusicalStyle>? styles,
    DreamSkill? dreamSkill,
    Map<String, double>? computedCategoryWeights,
    String? generatedPathName,
    String? generatedSummary,
  }) {
    return GuitarDNAProfile(
      id: id,
      createdAtUtc: createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      mission: mission ?? this.mission,
      inspirations: inspirations ?? this.inspirations,
      sessionDurationMinutes:
          sessionDurationMinutes ?? this.sessionDurationMinutes,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      experience: experience ?? this.experience,
      weakness: weakness ?? this.weakness,
      styles: styles ?? this.styles,
      dreamSkill: dreamSkill ?? this.dreamSkill,
      computedCategoryWeights:
          computedCategoryWeights ?? this.computedCategoryWeights,
      generatedPathName: generatedPathName ?? this.generatedPathName,
      generatedSummary: generatedSummary ?? this.generatedSummary,
      guitar: guitar,
      playedWith: playedWith,
      cleanSkills: cleanSkills,
      problem: problem,
      comingUp: comingUp,
      currentSong: currentSong,
      backAfterBreak: backAfterBreak,
      stretchesBother: stretchesBother,
      practiceWay: practiceWay,
    );
  }
}
