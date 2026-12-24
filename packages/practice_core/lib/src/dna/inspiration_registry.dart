import 'package:meta/meta.dart';

import 'inspirations_classic.dart';
import 'inspirations_fusion.dart';

/// Shorthand for the catalog category ids the weights refer to.
///
/// Local constants rather than magic strings scattered through the data, and
/// checked against the real catalog by a test.
abstract final class Cat {
  static const warmUp = 'category:warm-up';
  static const picking = 'category:picking';
  static const legato = 'category:legato';
  static const speed = 'category:speed-development';
  static const rhythm = 'category:rhythm';
  static const fretboard = 'category:fretboard-knowledge';
  static const ear = 'category:ear-training';
  static const improvisation = 'category:improvisation';
  static const technique = 'category:technique';
  static const chords = 'category:chords';
  static const vocabulary = 'category:musical-vocabulary';
  static const creativity = 'category:creativity';
  static const repertoire = 'category:repertoire';
  static const theory = 'category:theory';
  static const musicianship = 'category:musicianship';
}

/// Something a player admires about a guitarist.
///
/// Traits are chosen per inspiration and contribute **independently** of the
/// base profile, so "Guthrie Govan, for the phrasing" and "Guthrie Govan, for
/// the technique" produce genuinely different recommendations.
@immutable
class InspirationTrait {
  const InspirationTrait({
    required this.id,
    required this.displayName,
    this.categoryWeights = const {},
    this.topicAffinities = const [],
  });

  final String id;
  final String displayName;

  /// Category id → 0.0..1.0.
  final Map<String, double> categoryWeights;

  /// Catalog topic ids this trait makes especially relevant.
  final List<String> topicAffinities;
}

/// Headings for a list too long to read as one.
enum InspirationGroup {
  bluesAndRoots('Blues and roots'),
  rockAndMetal('Rock and metal'),
  acousticAndFlamenco('Acoustic and flamenco'),
  jazzFunkAndArabic('Jazz, funk and Arabic'),
  jazzFusion('Jazz fusion'),
  modern('Modern');

  const InspirationGroup(this.label);
  final String label;
}

/// A guitarist offered as a starting point.
///
/// **Recommendation presets, not measurements.** These weights exist to
/// personalise suggestions; they are never shown as numbers and never
/// presented as an assessment of the musician. No endorsement is implied.
@immutable
class InspirationProfile {
  const InspirationProfile({
    required this.id,
    required this.displayName,
    required this.group,
    required this.categoryWeights,
    required this.traits,
  });

  final String id;
  final String displayName;

  /// Where they sit in the list. Nothing is computed from it.
  final InspirationGroup group;

  /// Category id → 0.0..1.0.
  final Map<String, double> categoryWeights;
  final List<InspirationTrait> traits;

  InspirationTrait? findTrait(String traitId) {
    for (final trait in traits) {
      if (trait.id == traitId) return trait;
    }
    return null;
  }
}

/// The built-in inspirations, and the general traits used for a typed name.
///
/// Bundled configuration rather than rows: adjusting a preset must never
/// require a database migration, and a player's choice is stored by stable id.
abstract final class InspirationRegistry {
  /// Traits offered for a guitarist the app does not ship a profile for.
  ///
  /// This is what keeps the system from requiring a celebrity to be built in:
  /// a typed name still produces real recommendations, from what the player
  /// says they admire.
  static const List<InspirationTrait> generalTraits = [
    InspirationTrait(
      id: 'trait:general:technique',
      displayName: 'Technique',
      categoryWeights: {Cat.technique: 0.9, Cat.picking: 0.6, Cat.warmUp: 0.4},
    ),
    InspirationTrait(
      id: 'trait:general:speed',
      displayName: 'Speed',
      categoryWeights: {Cat.speed: 0.9, Cat.picking: 0.6, Cat.legato: 0.5},
    ),
    InspirationTrait(
      id: 'trait:general:phrasing',
      displayName: 'Phrasing',
      categoryWeights: {
        Cat.technique: 0.6,
        Cat.improvisation: 0.7,
        Cat.musicianship: 0.6,
      },
    ),
    InspirationTrait(
      id: 'trait:general:rhythm',
      displayName: 'Rhythm',
      categoryWeights: {Cat.rhythm: 0.9, Cat.musicianship: 0.5},
    ),
    InspirationTrait(
      id: 'trait:general:harmony',
      displayName: 'Harmony',
      categoryWeights: {Cat.theory: 0.8, Cat.chords: 0.7, Cat.fretboard: 0.6},
    ),
    InspirationTrait(
      id: 'trait:general:improvisation',
      displayName: 'Improvisation',
      categoryWeights: {Cat.improvisation: 0.9, Cat.ear: 0.5},
    ),
    InspirationTrait(
      id: 'trait:general:creativity',
      displayName: 'Creativity',
      categoryWeights: {Cat.creativity: 0.9, Cat.vocabulary: 0.4},
    ),
    InspirationTrait(
      id: 'trait:general:expression',
      displayName: 'Expression',
      categoryWeights: {Cat.technique: 0.6, Cat.musicianship: 0.8},
    ),
    InspirationTrait(
      id: 'trait:general:tone',
      displayName: 'Tone',
      categoryWeights: {Cat.musicianship: 0.8, Cat.technique: 0.5},
    ),
    InspirationTrait(
      id: 'trait:general:songwriting',
      displayName: 'Songwriting',
      categoryWeights: {
        Cat.creativity: 0.8,
        Cat.chords: 0.6,
        Cat.theory: 0.5,
      },
    ),
    InspirationTrait(
      id: 'trait:general:vocabulary',
      displayName: 'Vocabulary',
      categoryWeights: {Cat.vocabulary: 0.9, Cat.improvisation: 0.5},
    ),
  ];

  static final List<InspirationProfile> all = [
    const InspirationProfile(
      id: 'inspiration:joe-satriani',
      displayName: 'Joe Satriani',
      group: InspirationGroup.rockAndMetal,
      categoryWeights: {
        Cat.legato: 0.8,
        Cat.picking: 0.7,
        Cat.technique: 0.8,
        Cat.improvisation: 0.7,
        Cat.vocabulary: 0.6,
        Cat.musicianship: 0.7,
        Cat.creativity: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:satriani:melodic-solos',
          displayName: 'Melodic Solos',
          categoryWeights: {
            Cat.improvisation: 0.8,
            Cat.vocabulary: 0.7,
            Cat.musicianship: 0.6,
          },
          topicAffinities: [
            'topic:improvisation:target-notes',
            'topic:improvisation:phrasing',
          ],
        ),
        InspirationTrait(
          id: 'trait:satriani:legato',
          displayName: 'Legato',
          categoryWeights: {Cat.legato: 0.9},
          topicAffinities: [
            'topic:legato:hammer-ons',
            'topic:legato:pull-offs',
          ],
        ),
        InspirationTrait(
          id: 'trait:satriani:alternate-picking',
          displayName: 'Alternate Picking',
          categoryWeights: {Cat.picking: 0.9, Cat.speed: 0.5},
          topicAffinities: ['topic:picking:alternate-picking'],
        ),
        InspirationTrait(
          id: 'trait:satriani:phrasing',
          displayName: 'Phrasing',
          categoryWeights: {Cat.musicianship: 0.7, Cat.improvisation: 0.6},
          topicAffinities: ['topic:improvisation:phrasing'],
        ),
        InspirationTrait(
          id: 'trait:satriani:songwriting',
          displayName: 'Songwriting',
          categoryWeights: {Cat.creativity: 0.8, Cat.chords: 0.5},
          topicAffinities: ['topic:creativity:compose-a-melody'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:steve-vai',
      displayName: 'Steve Vai',
      group: InspirationGroup.rockAndMetal,
      categoryWeights: {
        Cat.technique: 0.9,
        Cat.creativity: 0.8,
        Cat.musicianship: 0.7,
        Cat.rhythm: 0.6,
        Cat.improvisation: 0.6,
        Cat.vocabulary: 0.5,
      },
      traits: [
        InspirationTrait(
          id: 'trait:vai:expression',
          displayName: 'Expression',
          categoryWeights: {Cat.musicianship: 0.8, Cat.technique: 0.6},
          topicAffinities: ['topic:musicianship:dynamics'],
        ),
        InspirationTrait(
          id: 'trait:vai:creativity',
          displayName: 'Creativity',
          categoryWeights: {Cat.creativity: 0.9},
          topicAffinities: ['topic:creativity:theme-variation'],
        ),
        InspirationTrait(
          id: 'trait:vai:whammy-bar',
          displayName: 'Whammy Bar',
          categoryWeights: {Cat.technique: 0.8},
          topicAffinities: ['topic:technique:whammy-bar'],
        ),
        InspirationTrait(
          id: 'trait:vai:vibrato',
          displayName: 'Vibrato',
          categoryWeights: {Cat.technique: 0.8},
          topicAffinities: [
            'topic:technique:vibrato',
            'topic:technique:wide-vibrato',
          ],
        ),
        InspirationTrait(
          id: 'trait:vai:stage-expression',
          displayName: 'Stage Expression',
          categoryWeights: {Cat.musicianship: 0.7, Cat.repertoire: 0.5},
          topicAffinities: ['topic:repertoire:performance-practice'],
        ),
        InspirationTrait(
          id: 'trait:vai:technique',
          displayName: 'Technique',
          categoryWeights: {Cat.technique: 0.9, Cat.picking: 0.5},
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:guthrie-govan',
      displayName: 'Guthrie Govan',
      group: InspirationGroup.jazzFusion,
      categoryWeights: {
        Cat.legato: 0.8,
        Cat.improvisation: 0.9,
        Cat.vocabulary: 0.9,
        Cat.technique: 0.8,
        Cat.fretboard: 0.7,
        Cat.creativity: 0.8,
        Cat.musicianship: 0.7,
        Cat.picking: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:govan:vocabulary',
          displayName: 'Vocabulary',
          categoryWeights: {Cat.vocabulary: 0.9, Cat.improvisation: 0.5},
          topicAffinities: [
            'topic:musical-vocabulary:licks',
            'topic:musical-vocabulary:fusion-vocabulary',
          ],
        ),
        InspirationTrait(
          id: 'trait:govan:phrasing',
          displayName: 'Phrasing',
          categoryWeights: {Cat.musicianship: 0.7, Cat.improvisation: 0.7},
          topicAffinities: ['topic:improvisation:phrasing'],
        ),
        InspirationTrait(
          id: 'trait:govan:legato',
          displayName: 'Legato',
          categoryWeights: {Cat.legato: 0.9},
          topicAffinities: [
            'topic:legato:three-notes-per-string',
            'topic:legato:intervallic-legato',
          ],
        ),
        InspirationTrait(
          id: 'trait:govan:improvisation',
          displayName: 'Improvisation',
          categoryWeights: {Cat.improvisation: 0.9, Cat.ear: 0.5},
          topicAffinities: ['topic:improvisation:chord-tone-soloing'],
        ),
        InspirationTrait(
          id: 'trait:govan:technique',
          displayName: 'Technique',
          categoryWeights: {Cat.technique: 0.8, Cat.picking: 0.6},
        ),
        InspirationTrait(
          id: 'trait:govan:feel',
          displayName: 'Feel',
          categoryWeights: {Cat.musicianship: 0.8, Cat.rhythm: 0.5},
          topicAffinities: ['topic:musicianship:feel'],
        ),
        InspirationTrait(
          id: 'trait:govan:spontaneity',
          displayName: 'Spontaneity',
          categoryWeights: {Cat.creativity: 0.9, Cat.improvisation: 0.6},
          topicAffinities: ['topic:creativity:random-notes-challenge'],
        ),
        InspirationTrait(
          id: 'trait:govan:playing-by-ear',
          displayName: 'Playing by Ear',
          categoryWeights: {Cat.ear: 0.9, Cat.musicianship: 0.4},
          topicAffinities: ['topic:ear-training:transcription'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:tom-quayle',
      displayName: 'Tom Quayle',
      group: InspirationGroup.jazzFusion,
      categoryWeights: {
        Cat.legato: 0.9,
        Cat.improvisation: 0.8,
        Cat.fretboard: 0.8,
        Cat.vocabulary: 0.8,
        Cat.picking: 0.6,
        Cat.theory: 0.7,
      },
      traits: [
        InspirationTrait(
          id: 'trait:quayle:fusion-lines',
          displayName: 'Fusion Lines',
          categoryWeights: {Cat.vocabulary: 0.9, Cat.improvisation: 0.6},
          topicAffinities: ['topic:musical-vocabulary:fusion-vocabulary'],
        ),
        InspirationTrait(
          id: 'trait:quayle:legato',
          displayName: 'Legato',
          categoryWeights: {Cat.legato: 0.9},
          topicAffinities: [
            'topic:legato:three-notes-per-string',
            'topic:legato:position-shifts',
          ],
        ),
        InspirationTrait(
          id: 'trait:quayle:intervallic',
          displayName: 'Intervallic Playing',
          categoryWeights: {Cat.vocabulary: 0.8, Cat.fretboard: 0.6},
          topicAffinities: [
            'topic:musical-vocabulary:intervallic-lines',
            'topic:legato:intervallic-legato',
          ],
        ),
        InspirationTrait(
          id: 'trait:quayle:outside-playing',
          displayName: 'Outside Playing',
          categoryWeights: {Cat.improvisation: 0.8, Cat.theory: 0.6},
          topicAffinities: ['topic:improvisation:outside-playing'],
        ),
        InspirationTrait(
          id: 'trait:quayle:triads',
          displayName: 'Triads',
          categoryWeights: {Cat.fretboard: 0.8, Cat.chords: 0.6},
          topicAffinities: [
            'topic:fretboard-knowledge:triads',
            'topic:fretboard-knowledge:triad-inversions',
          ],
        ),
        InspirationTrait(
          id: 'trait:quayle:economy-picking',
          displayName: 'Economy Picking',
          categoryWeights: {Cat.picking: 0.9},
          topicAffinities: ['topic:picking:economy-picking'],
        ),
        InspirationTrait(
          id: 'trait:quayle:time-feel',
          displayName: 'Time Feel',
          categoryWeights: {Cat.rhythm: 0.9, Cat.musicianship: 0.5},
          topicAffinities: ['topic:musicianship:timing'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:rick-graham',
      displayName: 'Rick Graham',
      group: InspirationGroup.modern,
      categoryWeights: {
        Cat.technique: 0.9,
        Cat.vocabulary: 0.7,
        Cat.picking: 0.8,
        Cat.improvisation: 0.7,
        Cat.fretboard: 0.6,
        Cat.warmUp: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:graham:technique',
          displayName: 'Technique',
          categoryWeights: {Cat.technique: 0.9, Cat.warmUp: 0.5},
        ),
        InspirationTrait(
          id: 'trait:graham:intervallic-vocabulary',
          displayName: 'Intervallic Vocabulary',
          categoryWeights: {Cat.vocabulary: 0.9},
          topicAffinities: ['topic:musical-vocabulary:intervallic-lines'],
        ),
        InspirationTrait(
          id: 'trait:graham:hybrid-picking',
          displayName: 'Hybrid Picking',
          categoryWeights: {Cat.picking: 0.9},
          topicAffinities: ['topic:picking:hybrid-picking'],
        ),
        InspirationTrait(
          id: 'trait:graham:improvisation',
          displayName: 'Improvisation',
          categoryWeights: {Cat.improvisation: 0.8},
        ),
        InspirationTrait(
          id: 'trait:graham:practice-efficiency',
          displayName: 'Practice Efficiency',
          categoryWeights: {Cat.warmUp: 0.7, Cat.speed: 0.5},
          topicAffinities: ['topic:speed-development:burst-training'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:pat-metheny',
      displayName: 'Pat Metheny',
      group: InspirationGroup.jazzFunkAndArabic,
      categoryWeights: {
        Cat.improvisation: 0.9,
        Cat.chords: 0.8,
        Cat.theory: 0.8,
        Cat.fretboard: 0.8,
        Cat.ear: 0.7,
        Cat.vocabulary: 0.7,
        Cat.musicianship: 0.7,
        Cat.creativity: 0.7,
      },
      traits: [
        InspirationTrait(
          id: 'trait:metheny:chord-melody',
          displayName: 'Chord Melody',
          categoryWeights: {Cat.chords: 0.9, Cat.fretboard: 0.5},
          topicAffinities: ['topic:chords:chord-melody'],
        ),
        InspirationTrait(
          id: 'trait:metheny:jazz-harmony',
          displayName: 'Jazz Harmony',
          categoryWeights: {Cat.theory: 0.9, Cat.chords: 0.7},
          topicAffinities: [
            'topic:theory:functional-harmony',
            'topic:chords:extended-chords',
          ],
        ),
        InspirationTrait(
          id: 'trait:metheny:motivic-development',
          displayName: 'Motivic Development',
          categoryWeights: {Cat.creativity: 0.8, Cat.improvisation: 0.7},
          topicAffinities: [
            'topic:improvisation:motif-development',
            'topic:creativity:motif-development',
          ],
        ),
        InspirationTrait(
          id: 'trait:metheny:voice-leading',
          displayName: 'Voice Leading',
          categoryWeights: {Cat.fretboard: 0.8, Cat.theory: 0.6},
          topicAffinities: ['topic:fretboard-knowledge:voice-leading'],
        ),
        InspirationTrait(
          id: 'trait:metheny:melodic-improvisation',
          displayName: 'Melodic Improvisation',
          categoryWeights: {Cat.improvisation: 0.9, Cat.ear: 0.6},
          topicAffinities: ['topic:improvisation:chord-tone-soloing'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:plini',
      displayName: 'Plini',
      group: InspirationGroup.modern,
      categoryWeights: {
        Cat.rhythm: 0.8,
        Cat.theory: 0.7,
        Cat.chords: 0.7,
        Cat.musicianship: 0.8,
        Cat.creativity: 0.8,
        Cat.improvisation: 0.6,
        Cat.legato: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:plini:modern-harmony',
          displayName: 'Modern Harmony',
          categoryWeights: {Cat.theory: 0.8, Cat.chords: 0.8},
          topicAffinities: ['topic:theory:modal-interchange'],
        ),
        InspirationTrait(
          id: 'trait:plini:atmospheric',
          displayName: 'Atmospheric Playing',
          categoryWeights: {Cat.musicianship: 0.8, Cat.creativity: 0.6},
          topicAffinities: ['topic:musicianship:tone'],
        ),
        InspirationTrait(
          id: 'trait:plini:dynamics',
          displayName: 'Dynamics',
          categoryWeights: {Cat.musicianship: 0.9},
          topicAffinities: [
            'topic:musicianship:dynamics',
            'topic:improvisation:dynamics',
          ],
        ),
        InspirationTrait(
          id: 'trait:plini:odd-meters',
          displayName: 'Odd Meters',
          categoryWeights: {Cat.rhythm: 0.9},
          topicAffinities: [
            'topic:rhythm:odd-time-signatures',
            'topic:rhythm:polyrhythms',
          ],
        ),
        InspirationTrait(
          id: 'trait:plini:ambient-textures',
          displayName: 'Ambient Textures',
          categoryWeights: {Cat.creativity: 0.8, Cat.chords: 0.5},
          topicAffinities: ['topic:creativity:drone-practice'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:mateus-asato',
      displayName: 'Mateus Asato',
      group: InspirationGroup.modern,
      categoryWeights: {
        Cat.chords: 0.8,
        Cat.musicianship: 0.9,
        Cat.technique: 0.7,
        Cat.improvisation: 0.6,
        Cat.theory: 0.6,
        Cat.creativity: 0.7,
      },
      traits: [
        InspirationTrait(
          id: 'trait:asato:neo-soul-voicings',
          displayName: 'Neo Soul Voicings',
          categoryWeights: {Cat.chords: 0.9, Cat.theory: 0.5},
          topicAffinities: [
            'topic:chords:extended-chords',
            'topic:musical-vocabulary:neo-soul-vocabulary',
          ],
        ),
        InspirationTrait(
          id: 'trait:asato:feel',
          displayName: 'Feel',
          categoryWeights: {Cat.musicianship: 0.9, Cat.rhythm: 0.5},
          topicAffinities: ['topic:musicianship:feel'],
        ),
        InspirationTrait(
          id: 'trait:asato:vibrato',
          displayName: 'Vibrato',
          categoryWeights: {Cat.technique: 0.8},
          topicAffinities: ['topic:technique:vibrato'],
        ),
        InspirationTrait(
          id: 'trait:asato:fingerstyle',
          displayName: 'Fingerstyle',
          categoryWeights: {Cat.technique: 0.8, Cat.chords: 0.5},
          topicAffinities: ['topic:technique:fingerstyle'],
        ),
        InspirationTrait(
          id: 'trait:asato:melodic-phrasing',
          displayName: 'Melodic Phrasing',
          categoryWeights: {Cat.improvisation: 0.7, Cat.musicianship: 0.7},
          topicAffinities: ['topic:improvisation:phrasing'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:eric-johnson',
      displayName: 'Eric Johnson',
      group: InspirationGroup.rockAndMetal,
      categoryWeights: {
        Cat.picking: 0.8,
        Cat.musicianship: 0.9,
        Cat.fretboard: 0.7,
        Cat.vocabulary: 0.7,
        Cat.improvisation: 0.7,
        Cat.technique: 0.7,
      },
      traits: [
        InspirationTrait(
          id: 'trait:johnson:tone',
          displayName: 'Tone',
          categoryWeights: {Cat.musicianship: 0.9},
          topicAffinities: ['topic:musicianship:tone'],
        ),
        InspirationTrait(
          id: 'trait:johnson:cascading-lines',
          displayName: 'Cascading Lines',
          categoryWeights: {Cat.picking: 0.8, Cat.fretboard: 0.6},
          topicAffinities: [
            'topic:picking:string-skipping',
            'topic:fretboard-knowledge:pentatonics',
          ],
        ),
        InspirationTrait(
          id: 'trait:johnson:economy-picking',
          displayName: 'Economy Picking',
          categoryWeights: {Cat.picking: 0.9},
          topicAffinities: ['topic:picking:economy-picking'],
        ),
        InspirationTrait(
          id: 'trait:johnson:blues-vocabulary',
          displayName: 'Blues Vocabulary',
          categoryWeights: {Cat.vocabulary: 0.8},
          topicAffinities: ['topic:musical-vocabulary:blues-language'],
        ),
        InspirationTrait(
          id: 'trait:johnson:phrasing',
          displayName: 'Phrasing',
          categoryWeights: {Cat.improvisation: 0.7, Cat.musicianship: 0.6},
          topicAffinities: ['topic:improvisation:phrasing'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:john-petrucci',
      displayName: 'John Petrucci',
      group: InspirationGroup.rockAndMetal,
      categoryWeights: {
        Cat.picking: 0.9,
        Cat.speed: 0.8,
        Cat.technique: 0.8,
        Cat.rhythm: 0.7,
        Cat.warmUp: 0.7,
        Cat.legato: 0.6,
        Cat.repertoire: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:petrucci:alternate-picking',
          displayName: 'Alternate Picking',
          categoryWeights: {Cat.picking: 0.9, Cat.speed: 0.6},
          topicAffinities: ['topic:picking:alternate-picking'],
        ),
        InspirationTrait(
          id: 'trait:petrucci:endurance',
          displayName: 'Endurance',
          categoryWeights: {Cat.speed: 0.8, Cat.warmUp: 0.7},
          topicAffinities: ['topic:speed-development:endurance'],
        ),
        InspirationTrait(
          id: 'trait:petrucci:odd-meters',
          displayName: 'Odd Meters',
          categoryWeights: {Cat.rhythm: 0.9},
          topicAffinities: ['topic:rhythm:odd-time-signatures'],
        ),
        InspirationTrait(
          id: 'trait:petrucci:sweep-picking',
          displayName: 'Sweep Picking',
          categoryWeights: {Cat.picking: 0.8, Cat.technique: 0.5},
          topicAffinities: ['topic:picking:sweep-picking'],
        ),
        InspirationTrait(
          id: 'trait:petrucci:composition',
          displayName: 'Composition',
          categoryWeights: {Cat.creativity: 0.7, Cat.repertoire: 0.6},
          topicAffinities: ['topic:creativity:compose-a-solo'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:allan-holdsworth',
      displayName: 'Allan Holdsworth',
      group: InspirationGroup.jazzFusion,
      categoryWeights: {
        Cat.legato: 0.9,
        Cat.theory: 0.9,
        Cat.fretboard: 0.8,
        Cat.improvisation: 0.8,
        Cat.chords: 0.8,
        Cat.vocabulary: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:holdsworth:legato',
          displayName: 'Legato',
          categoryWeights: {Cat.legato: 0.9},
          topicAffinities: [
            'topic:legato:wide-stretch-legato',
            'topic:legato:three-notes-per-string',
          ],
        ),
        InspirationTrait(
          id: 'trait:holdsworth:advanced-harmony',
          displayName: 'Advanced Harmony',
          categoryWeights: {Cat.theory: 0.9, Cat.chords: 0.7},
          topicAffinities: [
            'topic:theory:chord-scale-theory',
            'topic:theory:diminished-harmony',
          ],
        ),
        InspirationTrait(
          id: 'trait:holdsworth:wide-stretches',
          displayName: 'Wide Stretches',
          categoryWeights: {Cat.legato: 0.8, Cat.warmUp: 0.6},
          topicAffinities: ['topic:warm-up:stretching'],
        ),
        InspirationTrait(
          id: 'trait:holdsworth:chord-voicings',
          displayName: 'Chord Voicings',
          categoryWeights: {Cat.chords: 0.9},
          topicAffinities: ['topic:chords:quartal-harmony'],
        ),
        InspirationTrait(
          id: 'trait:holdsworth:outside-playing',
          displayName: 'Outside Playing',
          categoryWeights: {Cat.improvisation: 0.8, Cat.theory: 0.6},
          topicAffinities: ['topic:improvisation:outside-playing'],
        ),
        InspirationTrait(
          id: 'trait:holdsworth:four-notes-per-string',
          displayName: 'Four Notes Per String',
          categoryWeights: {Cat.fretboard: 0.9, Cat.legato: 0.4},
          topicAffinities: [
            'topic:fretboard-knowledge:four-notes-per-string',
          ],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:tosin-abasi',
      displayName: 'Tosin Abasi',
      group: InspirationGroup.modern,
      categoryWeights: {
        Cat.rhythm: 0.9,
        Cat.technique: 0.9,
        Cat.picking: 0.7,
        Cat.theory: 0.6,
        Cat.creativity: 0.7,
        Cat.fretboard: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:abasi:polyrhythms',
          displayName: 'Polyrhythms',
          categoryWeights: {Cat.rhythm: 0.9},
          topicAffinities: [
            'topic:rhythm:polyrhythms',
            'topic:rhythm:odd-time-signatures',
          ],
        ),
        InspirationTrait(
          id: 'trait:abasi:thumping',
          displayName: 'Percussive Techniques',
          categoryWeights: {Cat.technique: 0.9, Cat.rhythm: 0.6},
          topicAffinities: [
            'topic:technique:palm-muting',
            'topic:technique:tapping',
          ],
        ),
        InspirationTrait(
          id: 'trait:abasi:two-hand-tapping',
          displayName: 'Two-Hand Tapping',
          categoryWeights: {Cat.technique: 0.9},
          topicAffinities: ['topic:technique:two-hand-tapping'],
        ),
        InspirationTrait(
          id: 'trait:abasi:extended-range',
          displayName: 'Extended Range',
          categoryWeights: {Cat.fretboard: 0.8, Cat.theory: 0.5},
          topicAffinities: ['topic:fretboard-knowledge:notes'],
        ),
        InspirationTrait(
          id: 'trait:abasi:groove',
          displayName: 'Groove',
          categoryWeights: {Cat.rhythm: 0.8, Cat.musicianship: 0.6},
          topicAffinities: ['topic:rhythm:groove'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:andy-timmons',
      displayName: 'Andy Timmons',
      group: InspirationGroup.rockAndMetal,
      categoryWeights: {
        Cat.musicianship: 0.9,
        Cat.improvisation: 0.7,
        Cat.technique: 0.7,
        Cat.vocabulary: 0.7,
        Cat.repertoire: 0.6,
        Cat.creativity: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:timmons:melodic-playing',
          displayName: 'Melodic Playing',
          categoryWeights: {Cat.improvisation: 0.8, Cat.musicianship: 0.7},
          topicAffinities: ['topic:improvisation:target-notes'],
        ),
        InspirationTrait(
          id: 'trait:timmons:vibrato',
          displayName: 'Vibrato',
          categoryWeights: {Cat.technique: 0.9},
          topicAffinities: ['topic:technique:vibrato'],
        ),
        InspirationTrait(
          id: 'trait:timmons:bending',
          displayName: 'Bending',
          categoryWeights: {Cat.technique: 0.9},
          topicAffinities: [
            'topic:technique:bending',
            'topic:technique:pre-bends',
          ],
        ),
        InspirationTrait(
          id: 'trait:timmons:tone',
          displayName: 'Tone',
          categoryWeights: {Cat.musicianship: 0.9},
          topicAffinities: ['topic:musicianship:tone'],
        ),
        InspirationTrait(
          id: 'trait:timmons:song-interpretation',
          displayName: 'Song Interpretation',
          categoryWeights: {Cat.repertoire: 0.8, Cat.creativity: 0.5},
          topicAffinities: ['topic:repertoire:songs'],
        ),
      ],
    ),
    const InspirationProfile(
      id: 'inspiration:polyphia',
      displayName: 'Polyphia',
      group: InspirationGroup.modern,
      categoryWeights: {
        Cat.technique: 0.9,
        Cat.rhythm: 0.8,
        Cat.chords: 0.7,
        Cat.creativity: 0.8,
        Cat.picking: 0.7,
        Cat.theory: 0.6,
      },
      traits: [
        InspirationTrait(
          id: 'trait:polyphia:hybrid-picking',
          displayName: 'Hybrid Picking',
          categoryWeights: {Cat.picking: 0.9, Cat.technique: 0.6},
          topicAffinities: ['topic:picking:hybrid-picking'],
        ),
        InspirationTrait(
          id: 'trait:polyphia:modern-groove',
          displayName: 'Modern Groove',
          categoryWeights: {Cat.rhythm: 0.9, Cat.musicianship: 0.5},
          topicAffinities: [
            'topic:rhythm:groove',
            'topic:rhythm:syncopation',
          ],
        ),
        InspirationTrait(
          id: 'trait:polyphia:tapping',
          displayName: 'Tapping',
          categoryWeights: {Cat.technique: 0.9},
          topicAffinities: ['topic:technique:tapping'],
        ),
        InspirationTrait(
          id: 'trait:polyphia:modern-harmony',
          displayName: 'Modern Harmony',
          categoryWeights: {Cat.chords: 0.8, Cat.theory: 0.6},
          topicAffinities: ['topic:chords:extended-chords'],
        ),
        InspirationTrait(
          id: 'trait:polyphia:composition',
          displayName: 'Composition',
          categoryWeights: {Cat.creativity: 0.9},
          topicAffinities: ['topic:creativity:compose-a-melody'],
        ),
      ],
    ),
    ...classicInspirations,
    ...fusionInspirations,
  ];

  static final Map<String, InspirationProfile> _byId = {
    for (final profile in all) profile.id: profile,
  };

  /// A registry profile, or null for a custom or retired id.
  ///
  /// Never throws: a profile retired in a future version leaves the player's
  /// stored display name intact and simply contributes no preset weights.
  static InspirationProfile? find(String? id) =>
      id == null ? null : _byId[id];

  static List<InspirationProfile> search(String query) {
    final needle = normaliseName(query);
    if (needle.isEmpty) return all;
    return [
      for (final profile in all)
        if (normaliseName(profile.displayName).contains(needle)) profile,
    ];
  }

  /// The one guitarist a typed name can only mean, or null.
  ///
  /// Whole words only, so "Al" is not taken for Allan Holdsworth.
  static InspirationProfile? matchTyped(String typed) {
    final needle = normaliseName(typed);
    if (needle.isEmpty) return null;
    InspirationProfile? found;
    for (final profile in all) {
      final name = normaliseName(profile.displayName);
      if (name == needle) return profile;
      if (!' $name '.contains(' $needle ')) continue;
      if (found != null) return null;
      found = profile;
    }
    return found;
  }

  /// Lower case, single spaces, no dots and no Latin accents, so "bb king" and
  /// "paco de lucia" find who they mean.
  static String normaliseName(String name) {
    const from = 'áàâäãåéèêëíìîïóòôöõúùûüñçý';
    const to = 'aaaaaaeeeeiiiiooooouuuuncy';
    final out = StringBuffer();
    for (final char in name.toLowerCase().split('')) {
      if (char == '.') continue;
      final index = from.indexOf(char);
      out.write(index < 0 ? char : to[index]);
    }
    return out.toString().trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// The traits offered for a selection — authored ones, or the general set.
  static List<InspirationTrait> traitsFor(String inspirationId) =>
      find(inspirationId)?.traits ?? generalTraits;

  /// Looks a trait up wherever it lives.
  static InspirationTrait? findTrait(String traitId) {
    for (final profile in all) {
      final trait = profile.findTrait(traitId);
      if (trait != null) return trait;
    }
    for (final trait in generalTraits) {
      if (trait.id == traitId) return trait;
    }
    return null;
  }
}
