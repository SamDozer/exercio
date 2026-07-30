import 'package:meta/meta.dart';

import 'guitar_dna.dart';
import 'inspiration_registry.dart';

/// Every coefficient the recommendation engine uses, in one place.
///
/// Deliberately a single configuration object rather than constants scattered
/// through the code: tuning the feel of the recommendations should be one
/// diff in one file, and a test can hold it still.
@immutable
class RecommendationWeights {
  const RecommendationWeights({
    this.baseline = 1.00,
    this.mission = 1.50,
    this.inspiration = 1.00,
    this.inspirationTraits = 1.25,
    this.weakness = 1.50,
    this.dreamSkill = 1.75,
    this.experience = 1.00,
    this.styles = 0.60,
  });

  static const defaults = RecommendationWeights();

  /// A small floor under every category, so nothing is impossible to reach.
  final double baseline;

  final double mission;

  /// Applied to the AVERAGE of the chosen inspirations, never the sum: picking
  /// three guitarists is a richer answer, not a three-times-louder one.
  final double inspiration;

  /// Traits are added per selection, on top of the averaged base. Saying WHY
  /// someone inspires you should count for more than merely naming them.
  final double inspirationTraits;

  final double weakness;

  /// The strongest single answer: one thing, fixed overnight.
  final double dreamSkill;

  final double experience;

  /// Lightest touch. A taste in music nudges the ranking; it does not decide
  /// what someone needs to practise.
  final double styles;
}

/// The answer → category weight tables.
///
/// Data, not conditionals. Nothing in the engine says `if mission == ...`.
abstract final class DnaWeightTables {
  static const Map<Mission, Map<String, double>> mission = {
    Mission.techniqueUnreal: {
      Cat.technique: 1.0,
      Cat.picking: 0.9,
      Cat.legato: 0.8,
      Cat.speed: 0.9,
      Cat.warmUp: 0.6,
    },
    Mission.solosTellStories: {
      Cat.improvisation: 1.0,
      Cat.vocabulary: 0.9,
      Cat.creativity: 0.8,
      Cat.ear: 0.7,
      Cat.musicianship: 0.7,
    },
    Mission.ridiculousGroove: {
      Cat.rhythm: 1.0,
      Cat.musicianship: 0.8,
      Cat.ear: 0.6,
      Cat.chords: 0.6,
    },
    Mission.phrasingGoosebumps: {
      Cat.technique: 0.8,
      Cat.improvisation: 0.9,
      Cat.vocabulary: 0.8,
      Cat.musicianship: 0.9,
    },
    Mission.fretboardInsideOut: {
      Cat.fretboard: 1.0,
      Cat.theory: 0.9,
      Cat.chords: 0.7,
    },
    Mission.improviseOverAnything: {
      Cat.improvisation: 1.0,
      Cat.fretboard: 0.8,
      Cat.theory: 0.7,
      Cat.ear: 0.8,
      Cat.vocabulary: 0.7,
    },
    Mission.incredibleTone: {
      Cat.technique: 0.8,
      Cat.musicianship: 1.0,
      Cat.creativity: 0.6,
    },
  };

  static const Map<ExperienceProfile, Map<String, double>> experience = {
    ExperienceProfile.findingNotes: {
      Cat.fretboard: 1.0,
      Cat.rhythm: 0.6,
      Cat.ear: 0.6,
      Cat.warmUp: 0.5,
    },
    ExperienceProfile.scaleKnowledgeDisconnected: {
      Cat.fretboard: 0.9,
      Cat.improvisation: 0.8,
      Cat.theory: 0.7,
      Cat.chords: 0.6,
    },
    ExperienceProfile.technicalButUnmusical: {
      Cat.musicianship: 1.0,
      Cat.rhythm: 0.8,
      Cat.ear: 0.7,
      Cat.improvisation: 0.7,
      Cat.creativity: 0.7,
    },
    ExperienceProfile.repetitiveImproviser: {
      Cat.vocabulary: 1.0,
      Cat.creativity: 0.9,
      Cat.ear: 0.6,
      Cat.improvisation: 0.7,
    },
    // Balanced on purpose: at a plateau the weakness and the dream skill
    // should be doing the steering, not a preset.
    ExperienceProfile.plateaued: {
      Cat.creativity: 0.4,
      Cat.musicianship: 0.4,
      Cat.vocabulary: 0.4,
      Cat.repertoire: 0.4,
    },
  };

  static const Map<Weakness, Map<String, double>> weakness = {
    Weakness.timing: {Cat.rhythm: 1.0, Cat.musicianship: 0.7},
    Weakness.speed: {Cat.speed: 1.0, Cat.picking: 0.7, Cat.warmUp: 0.5},
    Weakness.bends: {Cat.technique: 1.0},
    Weakness.vibrato: {Cat.technique: 1.0},
    Weakness.ear: {Cat.ear: 1.0, Cat.improvisation: 0.4},
    Weakness.theory: {Cat.theory: 1.0, Cat.fretboard: 0.6},
    Weakness.improvisation: {
      Cat.improvisation: 1.0,
      Cat.vocabulary: 0.6,
      Cat.ear: 0.5,
    },
    Weakness.memorizing: {Cat.repertoire: 1.0, Cat.fretboard: 0.7},
    Weakness.rhythm: {Cat.rhythm: 1.0, Cat.musicianship: 0.5},
    Weakness.chords: {Cat.chords: 1.0, Cat.theory: 0.5},
  };

  /// The topics a weakness points straight at.
  static const Map<Weakness, List<String>> weaknessTopics = {
    Weakness.timing: ['topic:musicianship:timing', 'topic:rhythm:subdivisions'],
    Weakness.speed: [
      'topic:speed-development:burst-training',
      'topic:speed-development:metronome-ladders',
    ],
    Weakness.bends: ['topic:technique:bending', 'topic:technique:pre-bends'],
    Weakness.vibrato: [
      'topic:technique:vibrato',
      'topic:technique:wide-vibrato',
    ],
    Weakness.ear: [
      'topic:ear-training:interval-recognition',
      'topic:ear-training:chord-recognition',
    ],
    Weakness.theory: [
      'topic:theory:functional-harmony',
      'topic:theory:keys',
    ],
    Weakness.improvisation: [
      'topic:improvisation:target-notes',
      'topic:improvisation:phrasing',
    ],
    Weakness.memorizing: [
      'topic:repertoire:memorization',
      'topic:fretboard-knowledge:notes',
    ],
    Weakness.rhythm: ['topic:rhythm:subdivisions', 'topic:rhythm:groove'],
    Weakness.chords: ['topic:chords:barre-chords', 'topic:chords:triads'],
  };

  static const Map<DreamSkill, Map<String, double>> dreamSkill = {
    DreamSkill.lightningSpeed: {
      Cat.speed: 1.0,
      Cat.picking: 0.9,
      Cat.legato: 0.7,
      Cat.warmUp: 0.6,
    },
    DreamSkill.perfectEar: {
      Cat.ear: 1.0,
      Cat.improvisation: 0.7,
      Cat.musicianship: 0.6,
    },
    DreamSkill.knowTheFretboard: {Cat.fretboard: 1.0, Cat.theory: 0.8},
    DreamSkill.improvise: {
      Cat.improvisation: 1.0,
      Cat.vocabulary: 0.8,
      Cat.ear: 0.7,
      Cat.theory: 0.6,
    },
    DreamSkill.writeSongs: {
      Cat.creativity: 1.0,
      Cat.chords: 0.8,
      Cat.theory: 0.6,
      Cat.repertoire: 0.5,
    },
    DreamSkill.playByFeel: {
      Cat.musicianship: 1.0,
      Cat.ear: 0.7,
      Cat.rhythm: 0.7,
    },
    DreamSkill.playClean: {
      Cat.technique: 1.0,
      Cat.warmUp: 0.8,
      Cat.rhythm: 0.6,
      Cat.musicianship: 0.6,
    },
    DreamSkill.understandTheory: {
      Cat.theory: 1.0,
      Cat.fretboard: 0.8,
      Cat.chords: 0.7,
    },
  };

  static const Map<DreamSkill, List<String>> dreamSkillTopics = {
    DreamSkill.lightningSpeed: [
      'topic:speed-development:burst-training',
      'topic:picking:alternate-picking',
    ],
    DreamSkill.perfectEar: ['topic:ear-training:interval-recognition'],
    DreamSkill.knowTheFretboard: [
      'topic:fretboard-knowledge:notes',
      'topic:fretboard-knowledge:caged',
    ],
    DreamSkill.improvise: ['topic:improvisation:chord-tone-soloing'],
    DreamSkill.writeSongs: ['topic:creativity:compose-a-melody'],
    DreamSkill.playByFeel: ['topic:musicianship:feel'],
    DreamSkill.playClean: ['topic:warm-up:synchronization'],
    DreamSkill.understandTheory: ['topic:theory:functional-harmony'],
  };

  static const Map<MusicalStyle, Map<String, double>> styles = {
    MusicalStyle.progressive: {Cat.rhythm: 0.9, Cat.theory: 0.6, Cat.technique: 0.6},
    MusicalStyle.fusion: {
      Cat.legato: 0.8,
      Cat.improvisation: 0.7,
      Cat.theory: 0.7,
      Cat.vocabulary: 0.7,
    },
    MusicalStyle.jazz: {
      Cat.theory: 0.9,
      Cat.chords: 0.8,
      Cat.improvisation: 0.8,
      Cat.ear: 0.6,
    },
    MusicalStyle.rock: {Cat.technique: 0.7, Cat.vocabulary: 0.6, Cat.repertoire: 0.5},
    MusicalStyle.blues: {
      Cat.technique: 0.8,
      Cat.vocabulary: 0.7,
      Cat.ear: 0.5,
    },
    MusicalStyle.metal: {Cat.picking: 0.9, Cat.speed: 0.8, Cat.rhythm: 0.6},
    MusicalStyle.neoSoul: {Cat.chords: 0.9, Cat.musicianship: 0.7, Cat.theory: 0.5},
    MusicalStyle.country: {Cat.picking: 0.8, Cat.technique: 0.6},
    MusicalStyle.funk: {Cat.rhythm: 0.9, Cat.chords: 0.6, Cat.musicianship: 0.6},
    MusicalStyle.classical: {
      Cat.technique: 0.7,
      Cat.repertoire: 0.8,
      Cat.theory: 0.6,
    },
    MusicalStyle.ambient: {Cat.creativity: 0.8, Cat.chords: 0.6, Cat.musicianship: 0.6},
  };

  /// Style → topics, used only to break ties inside a chosen category.
  static const Map<MusicalStyle, List<String>> styleTopics = {
    MusicalStyle.progressive: ['topic:rhythm:odd-time-signatures'],
    MusicalStyle.fusion: ['topic:musical-vocabulary:fusion-vocabulary'],
    MusicalStyle.jazz: ['topic:musical-vocabulary:bebop-language'],
    MusicalStyle.rock: ['topic:musical-vocabulary:rock-vocabulary'],
    MusicalStyle.blues: ['topic:musical-vocabulary:blues-language'],
    MusicalStyle.metal: ['topic:picking:tremolo-picking'],
    MusicalStyle.neoSoul: ['topic:musical-vocabulary:neo-soul-vocabulary'],
    MusicalStyle.country: ['topic:musical-vocabulary:country-vocabulary'],
    MusicalStyle.funk: ['topic:rhythm:ghost-notes'],
    MusicalStyle.classical: ['topic:technique:fingerstyle'],
    MusicalStyle.ambient: ['topic:creativity:drone-practice'],
  };
}
