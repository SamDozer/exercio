import 'inspiration_registry.dart';

/// Jazz fusion guitarists added in v0.3.
///
/// Presets, not measurements, and nobody here endorses the app. The links are
/// where each technique was read about, on 2026-12-24.
const List<InspirationProfile> fusionInspirations = [
  // https://www.guitarplayer.com/lessons/brett-garsed-slide-like-joe-walsh-lesson
  // https://www.richardhallebeek.com/interviews/brett-garsed
  InspirationProfile(
    id: 'inspiration:brett-garsed',
    displayName: 'Brett Garsed',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.legato: 0.9,
      Cat.picking: 0.8,
      Cat.technique: 0.7,
      Cat.improvisation: 0.7,
      Cat.vocabulary: 0.7,
    },
    traits: [
      InspirationTrait(
        id: 'trait:garsed:hybrid-picking',
        displayName: 'Hybrid Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:hybrid-picking'],
      ),
      InspirationTrait(
        id: 'trait:garsed:legato',
        displayName: 'Legato',
        categoryWeights: {Cat.legato: 0.9},
        topicAffinities: [
          'topic:legato:intervallic-legato',
          'topic:legato:hammer-ons',
        ],
      ),
      InspirationTrait(
        id: 'trait:garsed:slide-in-standard-tuning',
        displayName: 'Slide in Standard Tuning',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:slide-guitar'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/artist-lessons/john-mclaughlin-jazz-rock-fusion-masterclass
  // https://www.musicradar.com/news/guitars/john-mclaughlin-on-his-ethos-prs-and-paco-de-lucia-637076
  InspirationProfile(
    id: 'inspiration:john-mclaughlin',
    displayName: 'John McLaughlin',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.picking: 0.9,
      Cat.rhythm: 0.9,
      Cat.speed: 0.7,
      Cat.improvisation: 0.8,
      Cat.theory: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:mclaughlin:alternate-picking',
        displayName: 'Alternate Picking',
        categoryWeights: {Cat.picking: 0.9, Cat.speed: 0.5},
        topicAffinities: ['topic:picking:alternate-picking'],
      ),
      InspirationTrait(
        id: 'trait:mclaughlin:odd-meters',
        displayName: 'Odd Meters',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:odd-time-signatures'],
      ),
      InspirationTrait(
        id: 'trait:mclaughlin:saying-rhythms-aloud',
        displayName: 'Saying Rhythms Aloud',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:saying-rhythms-aloud'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/al-di-meola-alternate-picking-fusion-shred
  // https://www.learnwithsonora.com/guitarists/al-di-meola
  InspirationProfile(
    id: 'inspiration:al-di-meola',
    displayName: 'Al Di Meola',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.picking: 0.9,
      Cat.rhythm: 0.9,
      Cat.speed: 0.8,
      Cat.technique: 0.6,
      Cat.warmUp: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:dimeola:alternate-picking',
        displayName: 'Alternate Picking',
        categoryWeights: {Cat.picking: 0.9, Cat.speed: 0.6},
        topicAffinities: [
          'topic:picking:alternate-picking',
          'topic:picking:string-skipping',
        ],
      ),
      InspirationTrait(
        id: 'trait:dimeola:palm-muting',
        displayName: 'Palm Muting',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:palm-muting'],
      ),
      InspirationTrait(
        id: 'trait:dimeola:syncopation',
        displayName: 'Syncopation',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:syncopation', 'topic:rhythm:accents'],
      ),
    ],
  ),
  // https://troygrady.com/interviews/frank-gambale/frank-gambale-interview
  // https://www.frankgambale.com/faq.htm
  InspirationProfile(
    id: 'inspiration:frank-gambale',
    displayName: 'Frank Gambale',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.picking: 0.9,
      Cat.fretboard: 0.8,
      Cat.theory: 0.7,
      Cat.improvisation: 0.7,
      Cat.speed: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:gambale:sweep-picking',
        displayName: 'Sweep Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: [
          'topic:picking:sweep-picking',
          'topic:picking:economy-picking',
        ],
      ),
      InspirationTrait(
        id: 'trait:gambale:arpeggios',
        displayName: 'Arpeggios',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: ['topic:fretboard-knowledge:arpeggios'],
      ),
      InspirationTrait(
        id: 'trait:gambale:modes',
        displayName: 'Modes',
        categoryWeights: {Cat.fretboard: 0.7, Cat.improvisation: 0.6},
        topicAffinities: [
          'topic:fretboard-knowledge:modes',
          'topic:improvisation:modal-improvisation',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/artists/guitarists/the-genius-of-shawn-lane
  // https://guitarsexchange.com/en/unplugged/704/shawn-lane
  InspirationProfile(
    id: 'inspiration:shawn-lane',
    displayName: 'Shawn Lane',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.speed: 0.9,
      Cat.legato: 0.9,
      Cat.picking: 0.7,
      Cat.rhythm: 0.5,
      Cat.vocabulary: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:lane:speed-bursts',
        displayName: 'Speed Bursts',
        categoryWeights: {Cat.speed: 0.9},
        topicAffinities: [
          'topic:speed-development:burst-training',
          'topic:speed-development:overspeed-practice',
        ],
      ),
      InspirationTrait(
        id: 'trait:lane:legato-patterns',
        displayName: 'Legato Patterns',
        categoryWeights: {Cat.legato: 0.9},
        topicAffinities: [
          'topic:legato:intervallic-legato',
          'topic:legato:position-shifts',
        ],
      ),
      InspirationTrait(
        id: 'trait:lane:hybrid-picking',
        displayName: 'Hybrid Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:hybrid-picking'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/5-ways-to-play-guitar-like-greg-howe
  // http://martingoulding.com/lessons/special-features/greg-howe-interview/index.html
  InspirationProfile(
    id: 'inspiration:greg-howe',
    displayName: 'Greg Howe',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.legato: 0.8,
      Cat.technique: 0.8,
      Cat.improvisation: 0.8,
      Cat.fretboard: 0.6,
      Cat.rhythm: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:howe:tapping',
        displayName: 'Tapping',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:tapping'],
      ),
      InspirationTrait(
        id: 'trait:howe:arpeggio-lines',
        displayName: 'Arpeggio Lines',
        categoryWeights: {Cat.fretboard: 0.8, Cat.legato: 0.4},
        topicAffinities: [
          'topic:fretboard-knowledge:arpeggios',
          'topic:fretboard-knowledge:seventh-chords',
        ],
      ),
      InspirationTrait(
        id: 'trait:howe:hybrid-picking',
        displayName: 'Hybrid Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:hybrid-picking'],
      ),
    ],
  ),
  // https://www.premierguitar.com/lessons/beyond-blues-scott-henderson
  // https://www.musicradar.com/news/fusion-legend-scott-henderson-my-top-5-tips-for-guitarists
  InspirationProfile(
    id: 'inspiration:scott-henderson',
    displayName: 'Scott Henderson',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.improvisation: 0.9,
      Cat.vocabulary: 0.8,
      Cat.theory: 0.7,
      Cat.fretboard: 0.7,
      Cat.musicianship: 0.7,
    },
    traits: [
      InspirationTrait(
        id: 'trait:henderson:blues-with-outside-notes',
        displayName: 'Blues with Outside Notes',
        categoryWeights: {Cat.improvisation: 0.8, Cat.vocabulary: 0.6},
        topicAffinities: [
          'topic:improvisation:outside-playing',
          'topic:musical-vocabulary:blues-language',
        ],
      ),
      InspirationTrait(
        id: 'trait:henderson:diminished-sounds',
        displayName: 'Diminished Sounds',
        categoryWeights: {Cat.theory: 0.9},
        topicAffinities: ['topic:theory:diminished-harmony'],
      ),
      InspirationTrait(
        id: 'trait:henderson:voice-leading',
        displayName: 'Voice Leading',
        categoryWeights: {Cat.fretboard: 0.8},
        topicAffinities: [
          'topic:fretboard-knowledge:voice-leading',
          'topic:fretboard-knowledge:arpeggios',
        ],
      ),
    ],
  ),
  // http://www.playjazzguitar.com/jazz-guitar-interviews-mike-stern.html
  // https://www.guitarplayer.com/lessons/advice-tips/mike-stern-top-five-guitar-tips
  // https://www.infiniteguitar.com/guitar-lessons/soloing-in-the-style-of-mike-stern-solo
  InspirationProfile(
    id: 'inspiration:mike-stern',
    displayName: 'Mike Stern',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.ear: 0.8,
      Cat.vocabulary: 0.9,
      Cat.improvisation: 0.8,
      Cat.theory: 0.6,
      Cat.chords: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:stern:horn-like-lines',
        displayName: 'Horn-Like Lines',
        categoryWeights: {Cat.ear: 0.8, Cat.vocabulary: 0.6},
        topicAffinities: [
          'topic:ear-training:transcription',
          'topic:musical-vocabulary:licks',
        ],
      ),
      InspirationTrait(
        id: 'trait:stern:bebop-lines',
        displayName: 'Bebop Lines',
        categoryWeights: {Cat.vocabulary: 0.9},
        topicAffinities: [
          'topic:musical-vocabulary:bebop-language',
          'topic:musical-vocabulary:enclosures',
        ],
      ),
      InspirationTrait(
        id: 'trait:stern:two-note-voicings',
        displayName: 'Two-Note Voicings',
        categoryWeights: {Cat.chords: 0.9},
        topicAffinities: ['topic:chords:shell-voicings'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/john-scofield-jazz-guitar
  // https://rjmarx.substack.com/p/an-interview-with-john-scofield-part
  InspirationProfile(
    id: 'inspiration:john-scofield',
    displayName: 'John Scofield',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.improvisation: 0.9,
      Cat.rhythm: 0.8,
      Cat.vocabulary: 0.7,
      Cat.repertoire: 0.7,
      Cat.theory: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:scofield:outside-playing',
        displayName: 'Outside Playing',
        categoryWeights: {Cat.improvisation: 0.9, Cat.theory: 0.5},
        topicAffinities: ['topic:improvisation:outside-playing'],
      ),
      InspirationTrait(
        id: 'trait:scofield:groove',
        displayName: 'Groove',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:groove'],
      ),
      InspirationTrait(
        id: 'trait:scofield:learning-standards',
        displayName: 'Learning Standards',
        categoryWeights: {Cat.repertoire: 0.9},
        topicAffinities: [
          'topic:repertoire:songs',
          'topic:repertoire:memorization',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/robben-ford-blues-masterclass
  // https://www.guitarworld.com/features/robben-ford-wisdom
  InspirationProfile(
    id: 'inspiration:robben-ford',
    displayName: 'Robben Ford',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.vocabulary: 0.8,
      Cat.chords: 0.7,
      Cat.theory: 0.7,
      Cat.musicianship: 0.8,
      Cat.improvisation: 0.7,
    },
    traits: [
      InspirationTrait(
        id: 'trait:ford:diminished-scale-in-blues',
        displayName: 'Diminished Scale in Blues',
        categoryWeights: {Cat.theory: 0.9, Cat.vocabulary: 0.4},
        topicAffinities: [
          'topic:theory:diminished-harmony',
          'topic:musical-vocabulary:blues-language',
        ],
      ),
      InspirationTrait(
        id: 'trait:ford:altered-chords',
        displayName: 'Altered Chords',
        categoryWeights: {Cat.chords: 0.9},
        topicAffinities: [
          'topic:chords:altered-chords',
          'topic:chords:extended-chords',
        ],
      ),
      InspirationTrait(
        id: 'trait:ford:tone',
        displayName: 'Tone',
        categoryWeights: {Cat.musicianship: 0.9},
        topicAffinities: ['topic:musicianship:tone'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/larry-carlton-jazz-blues-soloing
  // https://www.musicradar.com/news/guitars/larry-carlton-on-steely-dan-joni-mitchell-and-solo-secrets-626839
  InspirationProfile(
    id: 'inspiration:larry-carlton',
    displayName: 'Larry Carlton',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.improvisation: 0.8,
      Cat.musicianship: 0.9,
      Cat.fretboard: 0.7,
      Cat.chords: 0.7,
      Cat.ear: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:carlton:triads-over-chords',
        displayName: 'Triads over Chords',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: [
          'topic:fretboard-knowledge:triads',
          'topic:fretboard-knowledge:chord-tone-mapping',
        ],
      ),
      InspirationTrait(
        id: 'trait:carlton:building-from-a-motif',
        displayName: 'Building from a Motif',
        categoryWeights: {Cat.improvisation: 0.9},
        topicAffinities: ['topic:improvisation:motif-development'],
      ),
      InspirationTrait(
        id: 'trait:carlton:expressive-bends',
        displayName: 'Expressive Bends',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: [
          'topic:technique:bending',
          'topic:technique:pre-bends',
        ],
      ),
    ],
  ),
  // https://www.guitarplayer.com/lessons/george-benson-octaves-lesson
  // https://www.chasesguitaracademy.com/blog/how-to-play-like-george-benson
  InspirationProfile(
    id: 'inspiration:george-benson',
    displayName: 'George Benson',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.improvisation: 0.9,
      Cat.fretboard: 0.8,
      Cat.vocabulary: 0.8,
      Cat.picking: 0.6,
      Cat.musicianship: 0.7,
    },
    traits: [
      InspirationTrait(
        id: 'trait:benson:octaves',
        displayName: 'Octaves',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: ['topic:fretboard-knowledge:octaves'],
      ),
      InspirationTrait(
        id: 'trait:benson:arpeggio-lines',
        displayName: 'Arpeggio Lines',
        categoryWeights: {Cat.fretboard: 0.8, Cat.vocabulary: 0.5},
        topicAffinities: [
          'topic:fretboard-knowledge:arpeggios',
          'topic:musical-vocabulary:enclosures',
        ],
      ),
      InspirationTrait(
        id: 'trait:benson:free-phrasing',
        displayName: 'Free Phrasing',
        categoryWeights: {Cat.improvisation: 0.9},
        topicAffinities: ['topic:improvisation:phrasing'],
      ),
    ],
  ),
  // https://jazzjournal.co.uk/2021/11/01/farewell-pat-martino
  // https://www.chasesguitaracademy.com/blog/pat-martino-minor-conversion
  InspirationProfile(
    id: 'inspiration:pat-martino',
    displayName: 'Pat Martino',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.vocabulary: 0.9,
      Cat.theory: 0.8,
      Cat.fretboard: 0.8,
      Cat.picking: 0.7,
      Cat.improvisation: 0.8,
    },
    traits: [
      InspirationTrait(
        id: 'trait:martino:minor-shapes-over-any-chord',
        displayName: 'Minor Shapes over Any Chord',
        categoryWeights: {Cat.fretboard: 0.8, Cat.vocabulary: 0.5},
        topicAffinities: [
          'topic:fretboard-knowledge:chord-tone-mapping',
          'topic:musical-vocabulary:licks',
        ],
      ),
      InspirationTrait(
        id: 'trait:martino:chord-substitution',
        displayName: 'Chord Substitution',
        categoryWeights: {Cat.theory: 0.9},
        topicAffinities: [
          'topic:theory:reharmonization',
          'topic:theory:tritone-substitution',
        ],
      ),
    ],
  ),
  // https://www.allaboutjazz.com/kurt-rosenwinkel-latitude-kurt-rosenwinkel-by-john-kelman
  InspirationProfile(
    id: 'inspiration:kurt-rosenwinkel',
    displayName: 'Kurt Rosenwinkel',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.fretboard: 0.9,
      Cat.ear: 0.8,
      Cat.theory: 0.8,
      Cat.improvisation: 0.8,
      Cat.chords: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:rosenwinkel:whole-neck-scales',
        displayName: 'Whole-Neck Scales',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: [
          'topic:fretboard-knowledge:four-notes-per-string',
          'topic:fretboard-knowledge:scale-sequences',
        ],
      ),
      InspirationTrait(
        id: 'trait:rosenwinkel:singing-lines',
        displayName: 'Singing Lines',
        categoryWeights: {Cat.ear: 0.9},
        topicAffinities: [
          'topic:ear-training:singing-scales',
          'topic:ear-training:singing-arpeggios',
        ],
      ),
      InspirationTrait(
        id: 'trait:rosenwinkel:voice-leading',
        displayName: 'Voice Leading',
        categoryWeights: {Cat.fretboard: 0.7, Cat.chords: 0.6},
        topicAffinities: ['topic:fretboard-knowledge:voice-leading'],
      ),
    ],
  ),
  // https://www.musicradar.com/news/matteo-mancuso-the-journey-interview
  // https://www.musicradar.com/news/matteo-mancuso-guitar-hardest-instrument-to-learn
  InspirationProfile(
    id: 'inspiration:matteo-mancuso',
    displayName: 'Matteo Mancuso',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.legato: 0.8,
      Cat.repertoire: 0.7,
      Cat.improvisation: 0.7,
      Cat.speed: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:mancuso:fingerstyle-lead',
        displayName: 'Fingerstyle Lead',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: [
          'topic:technique:fingerstyle',
          'topic:technique:picado',
        ],
      ),
      InspirationTrait(
        id: 'trait:mancuso:legato',
        displayName: 'Legato',
        categoryWeights: {Cat.legato: 0.9},
        topicAffinities: [
          'topic:legato:hammer-ons',
          'topic:legato:pull-offs',
        ],
      ),
      InspirationTrait(
        id: 'trait:mancuso:learning-songs',
        displayName: 'Learning Songs',
        categoryWeights: {Cat.repertoire: 0.9},
        topicAffinities: ['topic:repertoire:songs'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/artist-lessons/wayne-krantz-jazz-fusion-improv
  // https://www.premierguitar.com/interview-wayne-krantz-inside-the-beat
  InspirationProfile(
    id: 'inspiration:wayne-krantz',
    displayName: 'Wayne Krantz',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.rhythm: 0.9,
      Cat.creativity: 0.8,
      Cat.improvisation: 0.9,
      Cat.fretboard: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:krantz:four-fret-box',
        displayName: 'Four-Fret Box',
        categoryWeights: {Cat.creativity: 0.9},
        topicAffinities: ['topic:creativity:restriction-exercises'],
      ),
      InspirationTrait(
        id: 'trait:krantz:syncopation-and-space',
        displayName: 'Syncopation and Space',
        categoryWeights: {Cat.rhythm: 0.8, Cat.improvisation: 0.6},
        topicAffinities: [
          'topic:rhythm:syncopation',
          'topic:improvisation:space',
        ],
      ),
      InspirationTrait(
        id: 'trait:krantz:open-strings-in-lines',
        displayName: 'Open Strings in Lines',
        categoryWeights: {Cat.vocabulary: 0.8},
        topicAffinities: ['topic:musical-vocabulary:intervallic-lines'],
      ),
    ],
  ),
  // http://www.playjazzguitar.com/jazz-guitar-interviews-tim-miller.html
  // https://www.berklee.edu/faculty/tim-miller
  InspirationProfile(
    id: 'inspiration:tim-miller',
    displayName: 'Tim Miller',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.picking: 0.8,
      Cat.fretboard: 0.9,
      Cat.vocabulary: 0.8,
      Cat.legato: 0.7,
      Cat.theory: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:miller:hybrid-picking',
        displayName: 'Hybrid Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:hybrid-picking'],
      ),
      InspirationTrait(
        id: 'trait:miller:wide-arpeggios',
        displayName: 'Wide Arpeggios',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: ['topic:fretboard-knowledge:arpeggios'],
      ),
      InspirationTrait(
        id: 'trait:miller:intervals',
        displayName: 'Intervals',
        categoryWeights: {Cat.vocabulary: 0.9},
        topicAffinities: ['topic:musical-vocabulary:intervallic-lines'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/jeff-beck-soloing-style
  InspirationProfile(
    id: 'inspiration:jeff-beck',
    displayName: 'Jeff Beck',
    group: InspirationGroup.jazzFusion,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.musicianship: 0.9,
      Cat.improvisation: 0.7,
      Cat.creativity: 0.7,
    },
    traits: [
      InspirationTrait(
        id: 'trait:beck:whammy-bar-melodies',
        displayName: 'Whammy Bar Melodies',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:whammy-bar'],
      ),
      InspirationTrait(
        id: 'trait:beck:slide-like-phrasing',
        displayName: 'Slide-Like Phrasing',
        categoryWeights: {Cat.technique: 0.7, Cat.musicianship: 0.5},
        topicAffinities: [
          'topic:technique:slides',
          'topic:technique:vibrato',
        ],
      ),
      InspirationTrait(
        id: 'trait:beck:harmonics',
        displayName: 'Harmonics',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: [
          'topic:technique:natural-harmonics',
          'topic:technique:artificial-harmonics',
        ],
      ),
    ],
  ),
];
