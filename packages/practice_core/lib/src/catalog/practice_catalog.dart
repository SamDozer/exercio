import 'package:meta/meta.dart';

/// A recommendation grouping in the built-in practice catalog.
///
/// **Taxonomy, not practice content.** A category is a suggestion the user may
/// reach for when naming a section; it is never a `SessionTemplate`,
/// `SectionTemplate`, `Exercise` or `ExerciseSlot`, and no application logic
/// may branch on one. The user can always type anything instead.
@immutable
class PracticeCategory {
  const PracticeCategory({
    required this.id,
    required this.name,
    required this.position,
    this.description,
    this.builtIn = true,
  });

  /// Stable and deterministic, e.g. `category:picking`.
  ///
  /// Never derived from the display name at runtime: renaming a category must
  /// not break anything that references it.
  final String id;

  final String name;
  final String? description;
  final int position;
  final bool builtIn;
}

/// A recommendation inside a [PracticeCategory].
///
/// Topics are deliberately NOT unique by name. "Three Notes Per String" exists
/// under both Legato and Fretboard Knowledge, and "Triads" under both Fretboard
/// Knowledge and Chords, because the category is part of the meaning. Identity
/// is the [id], never the name.
@immutable
class PracticeTopic {
  const PracticeTopic({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.position,
    this.builtIn = true,
  });

  /// Stable and deterministic, e.g. `topic:picking:alternate-picking`.
  final String id;

  final String categoryId;
  final String name;
  final int position;
  final bool builtIn;
}

/// The built-in practice catalog: 15 categories, 161 topics.
///
/// Pure data, bundled and offline. There is no branch anywhere in the app on a
/// category or topic id — the catalog recommends, it never restricts.
abstract final class PracticeCatalog {
  static const int categoryCount = 15;
  static const int topicCount = 161;

  static const List<PracticeCategory> categories = [
    PracticeCategory(
      id: 'category:warm-up',
      name: 'Warm-up',
      description: 'Blood flow, synchronization, relaxation.',
      position: 0,
    ),
    PracticeCategory(
      id: 'category:picking',
      name: 'Picking',
      position: 1,
    ),
    PracticeCategory(
      id: 'category:legato',
      name: 'Legato',
      position: 2,
    ),
    PracticeCategory(
      id: 'category:speed-development',
      name: 'Speed Development',
      position: 3,
    ),
    PracticeCategory(
      id: 'category:rhythm',
      name: 'Rhythm',
      position: 4,
    ),
    PracticeCategory(
      id: 'category:fretboard-knowledge',
      name: 'Fretboard Knowledge',
      position: 5,
    ),
    PracticeCategory(
      id: 'category:ear-training',
      name: 'Ear Training',
      position: 6,
    ),
    PracticeCategory(
      id: 'category:improvisation',
      name: 'Improvisation',
      position: 7,
    ),
    PracticeCategory(
      id: 'category:technique',
      name: 'Technique',
      description: 'Mixed section for expressive techniques.',
      position: 8,
    ),
    PracticeCategory(
      id: 'category:chords',
      name: 'Chords',
      position: 9,
    ),
    PracticeCategory(
      id: 'category:musical-vocabulary',
      name: 'Musical Vocabulary',
      description: 'Something many practice apps forget.',
      position: 10,
    ),
    PracticeCategory(
      id: 'category:creativity',
      name: 'Creativity',
      description: 'Inspired by Guthrie, Vai, and Pat Metheny.',
      position: 11,
    ),
    PracticeCategory(
      id: 'category:repertoire',
      name: 'Repertoire',
      position: 12,
    ),
    PracticeCategory(
      id: 'category:theory',
      name: 'Theory',
      position: 13,
    ),
    PracticeCategory(
      id: 'category:musicianship',
      name: 'Musicianship',
      position: 14,
    ),
  ];

  static const List<PracticeTopic> topics = [
    // Warm-up
    PracticeTopic(
      id: 'topic:warm-up:chromatics',
      categoryId: 'category:warm-up',
      name: 'Chromatics (1-2-3-4, spider)',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:warm-up:permutations',
      categoryId: 'category:warm-up',
      name: 'Permutations (1234, 1324, 2143...)',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:warm-up:finger-independence',
      categoryId: 'category:warm-up',
      name: 'Finger Independence',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:warm-up:stretching',
      categoryId: 'category:warm-up',
      name: 'Stretching',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:warm-up:string-crossing',
      categoryId: 'category:warm-up',
      name: 'String Crossing',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:warm-up:synchronization',
      categoryId: 'category:warm-up',
      name: 'Synchronization',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:warm-up:rhythmic-warmups',
      categoryId: 'category:warm-up',
      name: 'Rhythmic Warmups',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:warm-up:picking-preparation',
      categoryId: 'category:warm-up',
      name: 'Picking Preparation',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:warm-up:legato-preparation',
      categoryId: 'category:warm-up',
      name: 'Legato Preparation',
      position: 8,
    ),
    // Picking
    PracticeTopic(
      id: 'topic:picking:alternate-picking',
      categoryId: 'category:picking',
      name: 'Alternate Picking',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:picking:economy-picking',
      categoryId: 'category:picking',
      name: 'Economy Picking',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:picking:sweep-picking',
      categoryId: 'category:picking',
      name: 'Sweep Picking',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:picking:crosspicking',
      categoryId: 'category:picking',
      name: 'Crosspicking',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:picking:string-skipping',
      categoryId: 'category:picking',
      name: 'String Skipping',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:picking:outside-picking',
      categoryId: 'category:picking',
      name: 'Outside Picking',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:picking:inside-picking',
      categoryId: 'category:picking',
      name: 'Inside Picking',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:picking:escape-picking',
      categoryId: 'category:picking',
      name: 'Escape Picking (USX/DSX)',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:picking:hybrid-picking',
      categoryId: 'category:picking',
      name: 'Hybrid Picking',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:picking:chicken-picking',
      categoryId: 'category:picking',
      name: 'Chicken Picking',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:picking:tremolo-picking',
      categoryId: 'category:picking',
      name: 'Tremolo Picking',
      position: 10,
    ),
    // Legato
    PracticeTopic(
      id: 'topic:legato:hammer-ons',
      categoryId: 'category:legato',
      name: 'Hammer-ons',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:legato:pull-offs',
      categoryId: 'category:legato',
      name: 'Pull-offs',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:legato:slides',
      categoryId: 'category:legato',
      name: 'Slides',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:legato:position-shifts',
      categoryId: 'category:legato',
      name: 'Position Shifts',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:legato:three-notes-per-string',
      categoryId: 'category:legato',
      name: 'Three Notes Per String',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:legato:wide-stretch-legato',
      categoryId: 'category:legato',
      name: 'Wide Stretch Legato',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:legato:pentatonic-legato',
      categoryId: 'category:legato',
      name: 'Pentatonic Legato',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:legato:intervallic-legato',
      categoryId: 'category:legato',
      name: 'Intervallic Legato',
      position: 7,
    ),
    // Speed Development
    PracticeTopic(
      id: 'topic:speed-development:burst-training',
      categoryId: 'category:speed-development',
      name: 'Burst Training',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:speed-development:speed-pyramid',
      categoryId: 'category:speed-development',
      name: 'Speed Pyramid',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:speed-development:metronome-ladders',
      categoryId: 'category:speed-development',
      name: 'Metronome Ladders',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:speed-development:overspeed-practice',
      categoryId: 'category:speed-development',
      name: 'Overspeed Practice',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:speed-development:relaxation-drills',
      categoryId: 'category:speed-development',
      name: 'Relaxation Drills',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:speed-development:endurance',
      categoryId: 'category:speed-development',
      name: 'Endurance',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:speed-development:synchronization-speed',
      categoryId: 'category:speed-development',
      name: 'Synchronization Speed',
      position: 6,
    ),
    // Rhythm
    PracticeTopic(
      id: 'topic:rhythm:subdivisions',
      categoryId: 'category:rhythm',
      name: 'Subdivisions',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:rhythm:polyrhythms',
      categoryId: 'category:rhythm',
      name: 'Polyrhythms',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:rhythm:odd-time-signatures',
      categoryId: 'category:rhythm',
      name: 'Odd Time Signatures',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:rhythm:groove',
      categoryId: 'category:rhythm',
      name: 'Groove',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:rhythm:ghost-notes',
      categoryId: 'category:rhythm',
      name: 'Ghost Notes',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:rhythm:accents',
      categoryId: 'category:rhythm',
      name: 'Accents',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:rhythm:syncopation',
      categoryId: 'category:rhythm',
      name: 'Syncopation',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:rhythm:tuplets',
      categoryId: 'category:rhythm',
      name: 'Tuplets',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:rhythm:shuffle',
      categoryId: 'category:rhythm',
      name: 'Shuffle',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:rhythm:muted-strumming',
      categoryId: 'category:rhythm',
      name: 'Muted Strumming',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:rhythm:saying-rhythms-aloud',
      categoryId: 'category:rhythm',
      name: 'Saying Rhythms Aloud',
      position: 10,
    ),
    // Fretboard Knowledge
    PracticeTopic(
      id: 'topic:fretboard-knowledge:notes',
      categoryId: 'category:fretboard-knowledge',
      name: 'Notes',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:intervals',
      categoryId: 'category:fretboard-knowledge',
      name: 'Intervals',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:octaves',
      categoryId: 'category:fretboard-knowledge',
      name: 'Octaves',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:caged',
      categoryId: 'category:fretboard-knowledge',
      name: 'CAGED',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:three-notes-per-string',
      categoryId: 'category:fretboard-knowledge',
      name: 'Three Notes Per String',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:pentatonics',
      categoryId: 'category:fretboard-knowledge',
      name: 'Pentatonics',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:modes',
      categoryId: 'category:fretboard-knowledge',
      name: 'Modes',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:scale-sequences',
      categoryId: 'category:fretboard-knowledge',
      name: 'Scale Sequences',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:triads',
      categoryId: 'category:fretboard-knowledge',
      name: 'Triads',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:triad-inversions',
      categoryId: 'category:fretboard-knowledge',
      name: 'Triad Inversions',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:seventh-chords',
      categoryId: 'category:fretboard-knowledge',
      name: 'Seventh Chords',
      position: 10,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:drop-2',
      categoryId: 'category:fretboard-knowledge',
      name: 'Drop 2',
      position: 11,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:drop-3',
      categoryId: 'category:fretboard-knowledge',
      name: 'Drop 3',
      position: 12,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:arpeggios',
      categoryId: 'category:fretboard-knowledge',
      name: 'Arpeggios',
      position: 13,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:voice-leading',
      categoryId: 'category:fretboard-knowledge',
      name: 'Voice Leading',
      position: 14,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:double-stops',
      categoryId: 'category:fretboard-knowledge',
      name: 'Double Stops',
      position: 15,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:chord-tone-mapping',
      categoryId: 'category:fretboard-knowledge',
      name: 'Chord Tone Mapping',
      position: 16,
    ),
    PracticeTopic(
      id: 'topic:fretboard-knowledge:four-notes-per-string',
      categoryId: 'category:fretboard-knowledge',
      name: 'Four Notes Per String',
      position: 17,
    ),
    // Ear Training
    PracticeTopic(
      id: 'topic:ear-training:interval-recognition',
      categoryId: 'category:ear-training',
      name: 'Interval Recognition',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:ear-training:chord-recognition',
      categoryId: 'category:ear-training',
      name: 'Chord Recognition',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:ear-training:singing-scales',
      categoryId: 'category:ear-training',
      name: 'Singing Scales',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:ear-training:singing-arpeggios',
      categoryId: 'category:ear-training',
      name: 'Singing Arpeggios',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:ear-training:transcription',
      categoryId: 'category:ear-training',
      name: 'Transcription',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:ear-training:call-and-response',
      categoryId: 'category:ear-training',
      name: 'Call & Response',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:ear-training:relative-pitch',
      categoryId: 'category:ear-training',
      name: 'Relative Pitch',
      position: 6,
    ),
    // Improvisation
    PracticeTopic(
      id: 'topic:improvisation:target-notes',
      categoryId: 'category:improvisation',
      name: 'Target Notes',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:improvisation:motif-development',
      categoryId: 'category:improvisation',
      name: 'Motif Development',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:improvisation:question-and-answer',
      categoryId: 'category:improvisation',
      name: 'Question & Answer',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:improvisation:space',
      categoryId: 'category:improvisation',
      name: 'Space',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:improvisation:dynamics',
      categoryId: 'category:improvisation',
      name: 'Dynamics',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:improvisation:phrasing',
      categoryId: 'category:improvisation',
      name: 'Phrasing',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:improvisation:chord-tone-soloing',
      categoryId: 'category:improvisation',
      name: 'Chord Tone Soloing',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:improvisation:modal-improvisation',
      categoryId: 'category:improvisation',
      name: 'Modal Improvisation',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:improvisation:outside-playing',
      categoryId: 'category:improvisation',
      name: 'Outside Playing',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:improvisation:fusion-vocabulary',
      categoryId: 'category:improvisation',
      name: 'Fusion Vocabulary',
      position: 9,
    ),
    // Technique
    PracticeTopic(
      id: 'topic:technique:vibrato',
      categoryId: 'category:technique',
      name: 'Vibrato',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:technique:bending',
      categoryId: 'category:technique',
      name: 'Bending',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:technique:pre-bends',
      categoryId: 'category:technique',
      name: 'Pre-bends',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:technique:wide-vibrato',
      categoryId: 'category:technique',
      name: 'Wide Vibrato',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:technique:artificial-harmonics',
      categoryId: 'category:technique',
      name: 'Artificial Harmonics',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:technique:natural-harmonics',
      categoryId: 'category:technique',
      name: 'Natural Harmonics',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:technique:pinch-harmonics',
      categoryId: 'category:technique',
      name: 'Pinch Harmonics',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:technique:tapping',
      categoryId: 'category:technique',
      name: 'Tapping',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:technique:two-hand-tapping',
      categoryId: 'category:technique',
      name: 'Two-Hand Tapping',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:technique:slides',
      categoryId: 'category:technique',
      name: 'Slides',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:technique:palm-muting',
      categoryId: 'category:technique',
      name: 'Palm Muting',
      position: 10,
    ),
    PracticeTopic(
      id: 'topic:technique:raking',
      categoryId: 'category:technique',
      name: 'Raking',
      position: 11,
    ),
    PracticeTopic(
      id: 'topic:technique:pick-slanting',
      categoryId: 'category:technique',
      name: 'Pick Slanting',
      position: 12,
    ),
    PracticeTopic(
      id: 'topic:technique:fingerstyle',
      categoryId: 'category:technique',
      name: 'Fingerstyle',
      position: 13,
    ),
    PracticeTopic(
      id: 'topic:technique:volume-swells',
      categoryId: 'category:technique',
      name: 'Volume Swells',
      position: 14,
    ),
    PracticeTopic(
      id: 'topic:technique:whammy-bar',
      categoryId: 'category:technique',
      name: 'Whammy Bar',
      position: 15,
    ),
    PracticeTopic(
      id: 'topic:technique:slide-guitar',
      categoryId: 'category:technique',
      name: 'Slide Guitar',
      position: 16,
    ),
    PracticeTopic(
      id: 'topic:technique:travis-picking',
      categoryId: 'category:technique',
      name: 'Travis Picking',
      position: 17,
    ),
    PracticeTopic(
      id: 'topic:technique:thumb-slap',
      categoryId: 'category:technique',
      name: 'Thumb Slap',
      position: 18,
    ),
    PracticeTopic(
      id: 'topic:technique:picado',
      categoryId: 'category:technique',
      name: 'Picado',
      position: 19,
    ),
    PracticeTopic(
      id: 'topic:technique:rasgueado',
      categoryId: 'category:technique',
      name: 'Rasgueado',
      position: 20,
    ),
    // Chords
    PracticeTopic(
      id: 'topic:chords:open-chords',
      categoryId: 'category:chords',
      name: 'Open Chords',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:chords:barre-chords',
      categoryId: 'category:chords',
      name: 'Barre Chords',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:chords:triads',
      categoryId: 'category:chords',
      name: 'Triads',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:chords:shell-voicings',
      categoryId: 'category:chords',
      name: 'Shell Voicings',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:chords:quartal-harmony',
      categoryId: 'category:chords',
      name: 'Quartal Harmony',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:chords:extended-chords',
      categoryId: 'category:chords',
      name: 'Extended Chords',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:chords:altered-chords',
      categoryId: 'category:chords',
      name: 'Altered Chords',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:chords:slash-chords',
      categoryId: 'category:chords',
      name: 'Slash Chords',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:chords:chord-melody',
      categoryId: 'category:chords',
      name: 'Chord Melody',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:chords:comping',
      categoryId: 'category:chords',
      name: 'Comping',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:chords:thumb-over-chords',
      categoryId: 'category:chords',
      name: 'Thumb-Over Chords',
      position: 10,
    ),
    PracticeTopic(
      id: 'topic:chords:power-chords',
      categoryId: 'category:chords',
      name: 'Power Chords',
      position: 11,
    ),
    PracticeTopic(
      id: 'topic:chords:open-tunings',
      categoryId: 'category:chords',
      name: 'Open Tunings',
      position: 12,
    ),
    // Musical Vocabulary
    PracticeTopic(
      id: 'topic:musical-vocabulary:licks',
      categoryId: 'category:musical-vocabulary',
      name: 'Licks',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:sequencing',
      categoryId: 'category:musical-vocabulary',
      name: 'Sequencing',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:enclosures',
      categoryId: 'category:musical-vocabulary',
      name: 'Enclosures',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:bebop-language',
      categoryId: 'category:musical-vocabulary',
      name: 'Bebop Language',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:blues-language',
      categoryId: 'category:musical-vocabulary',
      name: 'Blues Language',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:rock-vocabulary',
      categoryId: 'category:musical-vocabulary',
      name: 'Rock Vocabulary',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:fusion-vocabulary',
      categoryId: 'category:musical-vocabulary',
      name: 'Fusion Vocabulary',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:country-vocabulary',
      categoryId: 'category:musical-vocabulary',
      name: 'Country Vocabulary',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:neo-soul-vocabulary',
      categoryId: 'category:musical-vocabulary',
      name: 'Neo Soul Vocabulary',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:intervallic-lines',
      categoryId: 'category:musical-vocabulary',
      name: 'Intervallic Lines',
      position: 9,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:neoclassical-lines',
      categoryId: 'category:musical-vocabulary',
      name: 'Neoclassical Lines',
      position: 10,
    ),
    PracticeTopic(
      id: 'topic:musical-vocabulary:arabic-melodies',
      categoryId: 'category:musical-vocabulary',
      name: 'Arabic Melodies',
      position: 11,
    ),
    // Creativity
    PracticeTopic(
      id: 'topic:creativity:restriction-exercises',
      categoryId: 'category:creativity',
      name: 'Restriction Exercises',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:creativity:one-string-improvisation',
      categoryId: 'category:creativity',
      name: 'One String Improvisation',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:creativity:motif-development',
      categoryId: 'category:creativity',
      name: 'Motif Development',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:creativity:random-notes-challenge',
      categoryId: 'category:creativity',
      name: 'Random Notes Challenge',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:creativity:drone-practice',
      categoryId: 'category:creativity',
      name: 'Drone Practice',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:creativity:jam-tracks',
      categoryId: 'category:creativity',
      name: 'Jam Tracks',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:creativity:compose-a-melody',
      categoryId: 'category:creativity',
      name: 'Compose a Melody',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:creativity:compose-a-solo',
      categoryId: 'category:creativity',
      name: 'Compose a Solo',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:creativity:theme-variation',
      categoryId: 'category:creativity',
      name: 'Theme Variation',
      position: 8,
    ),
    // Repertoire
    PracticeTopic(
      id: 'topic:repertoire:songs',
      categoryId: 'category:repertoire',
      name: 'Songs',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:repertoire:solos',
      categoryId: 'category:repertoire',
      name: 'Solos',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:repertoire:riffs',
      categoryId: 'category:repertoire',
      name: 'Riffs',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:repertoire:transcriptions',
      categoryId: 'category:repertoire',
      name: 'Transcriptions',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:repertoire:performance-practice',
      categoryId: 'category:repertoire',
      name: 'Performance Practice',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:repertoire:memorization',
      categoryId: 'category:repertoire',
      name: 'Memorization',
      position: 5,
    ),
    // Theory
    PracticeTopic(
      id: 'topic:theory:keys',
      categoryId: 'category:theory',
      name: 'Keys',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:theory:functional-harmony',
      categoryId: 'category:theory',
      name: 'Functional Harmony',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:theory:secondary-dominants',
      categoryId: 'category:theory',
      name: 'Secondary Dominants',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:theory:modal-interchange',
      categoryId: 'category:theory',
      name: 'Modal Interchange',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:theory:tritone-substitution',
      categoryId: 'category:theory',
      name: 'Tritone Substitution',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:theory:diminished-harmony',
      categoryId: 'category:theory',
      name: 'Diminished Harmony',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:theory:negative-harmony',
      categoryId: 'category:theory',
      name: 'Negative Harmony',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:theory:reharmonization',
      categoryId: 'category:theory',
      name: 'Reharmonization',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:theory:chord-scale-theory',
      categoryId: 'category:theory',
      name: 'Chord Scale Theory',
      position: 8,
    ),
    // Musicianship
    PracticeTopic(
      id: 'topic:musicianship:dynamics',
      categoryId: 'category:musicianship',
      name: 'Dynamics',
      position: 0,
    ),
    PracticeTopic(
      id: 'topic:musicianship:timing',
      categoryId: 'category:musicianship',
      name: 'Timing',
      position: 1,
    ),
    PracticeTopic(
      id: 'topic:musicianship:feel',
      categoryId: 'category:musicianship',
      name: 'Feel',
      position: 2,
    ),
    PracticeTopic(
      id: 'topic:musicianship:tone',
      categoryId: 'category:musicianship',
      name: 'Tone',
      position: 3,
    ),
    PracticeTopic(
      id: 'topic:musicianship:recording-yourself',
      categoryId: 'category:musicianship',
      name: 'Recording Yourself',
      position: 4,
    ),
    PracticeTopic(
      id: 'topic:musicianship:playing-with-backing-tracks',
      categoryId: 'category:musicianship',
      name: 'Playing with Backing Tracks',
      position: 5,
    ),
    PracticeTopic(
      id: 'topic:musicianship:playing-by-ear',
      categoryId: 'category:musicianship',
      name: 'Playing by Ear',
      position: 6,
    ),
    PracticeTopic(
      id: 'topic:musicianship:sight-reading',
      categoryId: 'category:musicianship',
      name: 'Sight Reading',
      position: 7,
    ),
    PracticeTopic(
      id: 'topic:musicianship:reading-rhythm',
      categoryId: 'category:musicianship',
      name: 'Reading Rhythm',
      position: 8,
    ),
    PracticeTopic(
      id: 'topic:musicianship:mental-practice',
      categoryId: 'category:musicianship',
      name: 'Mental Practice',
      position: 9,
    ),
  ];

  static final Map<String, PracticeCategory> _categoriesById = {
    for (final category in categories) category.id: category,
  };

  static final Map<String, PracticeTopic> _topicsById = {
    for (final topic in topics) topic.id: topic,
  };

  static final Map<String, List<PracticeTopic>> _topicsByCategory = {
    for (final category in categories)
      category.id: [
        for (final topic in topics)
          if (topic.categoryId == category.id) topic,
      ],
  };

  static PracticeCategory? findCategory(String? id) =>
      id == null ? null : _categoriesById[id];

  static PracticeTopic? findTopic(String? id) =>
      id == null ? null : _topicsById[id];

  static List<PracticeTopic> topicsIn(String categoryId) =>
      _topicsByCategory[categoryId] ?? const [];

  /// The category a topic belongs to, which is part of what the topic means.
  static PracticeCategory? categoryOf(PracticeTopic topic) =>
      _categoriesById[topic.categoryId];
}
