import 'package:meta/meta.dart';

import '../catalog/practice_catalog.dart';
import 'guitar_dna.dart';
import 'inspiration_registry.dart';
import 'recommendation_weights.dart';

/// Why a category scored the way it did, in the player's own words.
///
/// Never coefficients: "because you chose Tom Quayle, and said it was the
/// legato" is useful; "because 1.25 × 0.9" is not.
@immutable
class RecommendationReason {
  const RecommendationReason({required this.source, required this.detail});

  /// e.g. 'Dream skill', 'Inspiration', 'Weakness'.
  final String source;

  /// e.g. 'Lightning speed', 'Tom Quayle', 'Tom Quayle · Legato'.
  final String detail;

  @override
  String toString() => '$source: $detail';
}

/// One of the eight dimensions the radar shows.
///
/// The fifteen catalog categories are too many to read at a glance, so they
/// are aggregated for display only. Nothing is computed from these.
enum DnaDimension {
  technique,
  harmony,
  rhythm,
  improvisation,
  expression,
  creativity,
  fretboard,
  ear,
}

extension DnaDimensionLabel on DnaDimension {
  String get label => switch (this) {
        DnaDimension.technique => 'Technique',
        DnaDimension.harmony => 'Harmony',
        DnaDimension.rhythm => 'Rhythm',
        DnaDimension.improvisation => 'Improvisation',
        DnaDimension.expression => 'Expression',
        DnaDimension.creativity => 'Creativity',
        DnaDimension.fretboard => 'Fretboard',
        DnaDimension.ear => 'Ear',
      };
}

/// The computed shape of a profile.
@immutable
class DnaResult {
  const DnaResult({
    required this.categoryScores,
    required this.reasons,
    required this.dimensions,
    required this.pathName,
    required this.summary,
  });

  /// Category id → normalised 0.0..1.0.
  final Map<String, double> categoryScores;

  /// Category id → why it is there.
  final Map<String, List<RecommendationReason>> reasons;

  /// The eight display dimensions, each 0.0..1.0.
  final Map<DnaDimension, double> dimensions;

  /// A descriptive label, never a classification of the player.
  final String pathName;
  final String summary;

  /// Categories strongest first, then by id so ties are stable.
  List<String> get rankedCategories {
    final ids = categoryScores.keys.toList()
      ..sort((a, b) {
        final byScore = categoryScores[b]!.compareTo(categoryScores[a]!);
        return byScore != 0 ? byScore : a.compareTo(b);
      });
    return ids;
  }

  /// A plain-words band, for accessibility and for the result card.
  static String bandFor(double value) {
    if (value >= 0.66) return 'High';
    if (value >= 0.33) return 'Medium';
    return 'Low';
  }
}

/// Turns answers into weighted priorities. Pure, deterministic, offline.
///
/// The same answers always produce the same result: no randomness, no clock,
/// no network, no model. That is what makes it testable and debuggable.
abstract final class DnaEngine {
  /// Which catalog categories feed which display dimension.
  static const Map<DnaDimension, List<String>> _dimensionSources = {
    DnaDimension.technique: [Cat.technique, Cat.picking, Cat.legato, Cat.speed],
    DnaDimension.harmony: [Cat.theory, Cat.chords],
    DnaDimension.rhythm: [Cat.rhythm],
    DnaDimension.improvisation: [Cat.improvisation, Cat.vocabulary],
    DnaDimension.expression: [Cat.musicianship],
    DnaDimension.creativity: [Cat.creativity, Cat.repertoire],
    DnaDimension.fretboard: [Cat.fretboard],
    DnaDimension.ear: [Cat.ear],
  };

  static DnaResult compute(
    GuitarDNAProfile profile, {
    RecommendationWeights weights = RecommendationWeights.defaults,
  }) {
    final scores = <String, double>{};
    final reasons = <String, List<RecommendationReason>>{};

    void add(
      String categoryId,
      double amount, {
      RecommendationReason? reason,
    }) {
      if (amount <= 0) return;
      scores[categoryId] = (scores[categoryId] ?? 0) + amount;
      if (reason == null) return;
      (reasons[categoryId] ??= []).add(reason);
    }

    // Every category starts on the same small floor, so nothing is unreachable
    // and no score can ever be negative.
    for (final category in PracticeCatalog.categories) {
      scores[category.id] = weights.baseline * 0.1;
    }

    void applyTable(
      Map<String, double> table,
      double coefficient,
      RecommendationReason reason,
    ) {
      table.forEach((categoryId, value) {
        add(categoryId, value * coefficient, reason: reason);
      });
    }

    applyTable(
      DnaWeightTables.mission[profile.mission] ?? const {},
      weights.mission,
      RecommendationReason(source: 'Mission', detail: _missionLabel(profile.mission)),
    );

    // The AVERAGE of the chosen inspirations, never the sum: three guitarists
    // is a richer answer, not a three-times-louder one.
    final presets = [
      for (final selection in profile.inspirations)
        if (InspirationRegistry.find(selection.inspirationId) != null)
          selection,
    ];
    if (presets.isNotEmpty) {
      final averaged = <String, double>{};
      for (final selection in presets) {
        final preset = InspirationRegistry.find(selection.inspirationId)!;
        preset.categoryWeights.forEach((categoryId, value) {
          averaged[categoryId] = (averaged[categoryId] ?? 0) + value;
        });
      }
      averaged.forEach((categoryId, total) {
        add(categoryId, (total / presets.length) * weights.inspiration);
      });
      for (final selection in presets) {
        final preset = InspirationRegistry.find(selection.inspirationId)!;
        // The reason names the guitarist even though the weight was shared.
        (reasons[preset.categoryWeights.keys.first] ??= []).add(
          RecommendationReason(
            source: 'Inspiration',
            detail: preset.displayName,
          ),
        );
      }
    }

    // Traits are added per selection, independently of the averaged base:
    // saying WHY someone inspires you should count for more than naming them.
    for (final selection in profile.inspirations) {
      final name = _nameFor(selection);
      for (final traitId in selection.traitIds) {
        final trait = InspirationRegistry.findTrait(traitId);
        if (trait == null) continue;
        applyTable(
          trait.categoryWeights,
          weights.inspirationTraits,
          RecommendationReason(
            source: 'Inspiration',
            detail: '$name · ${trait.displayName}',
          ),
        );
      }
    }

    applyTable(
      DnaWeightTables.weakness[profile.weakness] ?? const {},
      weights.weakness,
      RecommendationReason(
        source: 'Weakness',
        detail: _weaknessLabel(profile.weakness),
      ),
    );

    applyTable(
      DnaWeightTables.dreamSkill[profile.dreamSkill] ?? const {},
      weights.dreamSkill,
      RecommendationReason(
        source: 'Dream skill',
        detail: _dreamSkillLabel(profile.dreamSkill),
      ),
    );

    applyTable(
      DnaWeightTables.experience[profile.experience] ?? const {},
      weights.experience,
      RecommendationReason(
        source: 'Where you are',
        detail: _experienceLabel(profile.experience),
      ),
    );

    for (final style in profile.styles) {
      applyTable(
        DnaWeightTables.styles[style] ?? const {},
        weights.styles,
        RecommendationReason(source: 'Style', detail: _styleLabel(style)),
      );
    }

    final normalised = _normalise(scores);
    final dimensions = _toDimensions(normalised);

    return DnaResult(
      categoryScores: normalised,
      reasons: reasons,
      dimensions: dimensions,
      pathName: _pathName(dimensions),
      summary: _summary(normalised),
    );
  }

  /// Scales so the strongest category is 1.0. Never produces a negative.
  static Map<String, double> _normalise(Map<String, double> scores) {
    var max = 0.0;
    for (final value in scores.values) {
      if (value > max) max = value;
    }
    if (max <= 0) {
      return {for (final id in scores.keys) id: 0.0};
    }
    return {
      for (final entry in scores.entries)
        entry.key: (entry.value / max).clamp(0.0, 1.0),
    };
  }

  static Map<DnaDimension, double> _toDimensions(Map<String, double> scores) {
    final result = <DnaDimension, double>{};
    for (final entry in _dimensionSources.entries) {
      var total = 0.0;
      for (final categoryId in entry.value) {
        total += scores[categoryId] ?? 0;
      }
      result[entry.key] = (total / entry.value.length).clamp(0.0, 1.0);
    }
    return result;
  }

  /// A descriptive label built from the two strongest dimensions.
  ///
  /// Deterministic, and deliberately modest: it describes what the routine
  /// emphasises, never who the player is or who they resemble.
  static String _pathName(Map<DnaDimension, double> dimensions) {
    final ranked = dimensions.keys.toList()
      ..sort((a, b) {
        final byScore = dimensions[b]!.compareTo(dimensions[a]!);
        return byScore != 0 ? byScore : a.index.compareTo(b.index);
      });

    const nouns = {
      DnaDimension.technique: 'Technician',
      DnaDimension.harmony: 'Harmony Explorer',
      DnaDimension.rhythm: 'Rhythmic Architect',
      DnaDimension.improvisation: 'Melodic Improviser',
      DnaDimension.expression: 'Expressive Storyteller',
      DnaDimension.creativity: 'Creative Explorer',
      DnaDimension.fretboard: 'Fretboard Navigator',
      DnaDimension.ear: 'Listening Musician',
    };
    const adjectives = {
      DnaDimension.technique: 'Technical',
      DnaDimension.harmony: 'Harmonic',
      DnaDimension.rhythm: 'Rhythmic',
      DnaDimension.improvisation: 'Improvising',
      DnaDimension.expression: 'Expressive',
      DnaDimension.creativity: 'Creative',
      DnaDimension.fretboard: 'Fretboard-Driven',
      DnaDimension.ear: 'Ear-Led',
    };

    final first = ranked.first;
    final second = ranked[1];
    return '${adjectives[second]} ${nouns[first]}';
  }

  static String _summary(Map<String, double> scores) {
    final ranked = scores.keys.toList()
      ..sort((a, b) {
        final byScore = scores[b]!.compareTo(scores[a]!);
        return byScore != 0 ? byScore : a.compareTo(b);
      });

    final names = [
      for (final id in ranked.take(5))
        PracticeCatalog.findCategory(id)?.name.toLowerCase() ?? id,
    ];
    if (names.isEmpty) return 'A balanced practice path.';

    final last = names.removeLast();
    return 'This path emphasises ${names.join(', ')} and $last.';
  }

  static String _nameFor(InspirationSelection selection) =>
      InspirationRegistry.find(selection.inspirationId)?.displayName ??
      selection.customName ??
      'Your inspiration';

  static String _missionLabel(Mission mission) => switch (mission) {
        Mission.techniqueUnreal => 'Unreal technique',
        Mission.solosTellStories => 'Solos that tell stories',
        Mission.ridiculousGroove => 'Ridiculous groove',
        Mission.phrasingGoosebumps => 'Phrasing that gives goosebumps',
        Mission.fretboardInsideOut => 'The fretboard inside out',
        Mission.improviseOverAnything => 'Improvising over anything',
        Mission.incredibleTone => 'Incredible tone',
      };

  static String _weaknessLabel(Weakness weakness) => switch (weakness) {
        Weakness.timing => 'Timing',
        Weakness.speed => 'Speed',
        Weakness.bends => 'Bends',
        Weakness.vibrato => 'Vibrato',
        Weakness.ear => 'Ear',
        Weakness.theory => 'Theory',
        Weakness.improvisation => 'Improvisation',
        Weakness.memorizing => 'Memorizing',
        Weakness.rhythm => 'Rhythm',
        Weakness.chords => 'Chords',
      };

  static String _dreamSkillLabel(DreamSkill skill) => switch (skill) {
        DreamSkill.lightningSpeed => 'Lightning speed',
        DreamSkill.perfectEar => 'Perfect ear',
        DreamSkill.knowTheFretboard => 'Know the fretboard',
        DreamSkill.improvise => 'Improvise',
        DreamSkill.writeSongs => 'Write songs',
        DreamSkill.playByFeel => 'Play by feel',
        DreamSkill.playClean => 'Play clean',
        DreamSkill.understandTheory => 'Understand theory',
      };

  static String _experienceLabel(ExperienceProfile experience) =>
      switch (experience) {
        ExperienceProfile.findingNotes => 'Still finding notes',
        ExperienceProfile.scaleKnowledgeDisconnected => 'Scales but lost',
        ExperienceProfile.technicalButUnmusical => 'Fast but not musical',
        ExperienceProfile.repetitiveImproviser => 'Repeating yourself',
        ExperienceProfile.plateaued => 'At a plateau',
      };

  static String _styleLabel(MusicalStyle style) => switch (style) {
        MusicalStyle.progressive => 'Progressive',
        MusicalStyle.fusion => 'Fusion',
        MusicalStyle.jazz => 'Jazz',
        MusicalStyle.rock => 'Rock',
        MusicalStyle.blues => 'Blues',
        MusicalStyle.metal => 'Metal',
        MusicalStyle.neoSoul => 'Neo Soul',
        MusicalStyle.country => 'Country',
        MusicalStyle.funk => 'Funk',
        MusicalStyle.classical => 'Classical',
        MusicalStyle.ambient => 'Ambient',
      };

  static String missionLabel(Mission mission) => _missionLabel(mission);
  static String weaknessLabel(Weakness weakness) => _weaknessLabel(weakness);
  static String dreamSkillLabel(DreamSkill skill) => _dreamSkillLabel(skill);
  static String experienceLabel(ExperienceProfile e) => _experienceLabel(e);
  static String styleLabel(MusicalStyle style) => _styleLabel(style);
  static String inspirationName(InspirationSelection s) => _nameFor(s);
}
