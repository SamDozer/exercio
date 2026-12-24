import 'inspiration_registry.dart';

/// Blues, rock, acoustic, funk and Arabic guitarists added in v0.3.
///
/// Presets, not measurements, and nobody here endorses the app. The links are
/// where each technique was read about, on 2026-12-24.
const List<InspirationProfile> classicInspirations = [
  // https://www.guitarplayer.com/lessons/jimi-hendrix-the-five-rules-of-his-powerful-rhythm-style
  InspirationProfile(
    id: 'inspiration:jimi-hendrix',
    displayName: 'Jimi Hendrix',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.chords: 0.8,
      Cat.rhythm: 0.8,
      Cat.technique: 0.7,
      Cat.vocabulary: 0.7,
      Cat.improvisation: 0.7,
      Cat.musicianship: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:hendrix:thumb-over-chords',
        displayName: 'Thumb-Over Chords',
        categoryWeights: {Cat.chords: 0.9, Cat.rhythm: 0.4},
        topicAffinities: ['topic:chords:thumb-over-chords'],
      ),
      InspirationTrait(
        id: 'trait:hendrix:double-stops',
        displayName: 'Double-Stops',
        categoryWeights: {Cat.fretboard: 0.7, Cat.vocabulary: 0.5},
        topicAffinities: ['topic:fretboard-knowledge:double-stops'],
      ),
      InspirationTrait(
        id: 'trait:hendrix:open-string-rhythm',
        displayName: 'Open-String Rhythm',
        categoryWeights: {Cat.rhythm: 0.9, Cat.chords: 0.4},
        topicAffinities: ['topic:rhythm:groove', 'topic:chords:open-chords'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/soloing-strategies-bb-king
  // https://www.guitarworld.com/lessons/bb-king-lyrical-solo-style-lesson
  InspirationProfile(
    id: 'inspiration:bb-king',
    displayName: 'B.B. King',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.technique: 0.8,
      Cat.musicianship: 0.9,
      Cat.vocabulary: 0.8,
      Cat.improvisation: 0.7,
      Cat.ear: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:bbking:vibrato',
        displayName: 'Vibrato',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: [
          'topic:technique:vibrato',
          'topic:technique:wide-vibrato',
        ],
      ),
      InspirationTrait(
        id: 'trait:bbking:space-and-phrasing',
        displayName: 'Space and Phrasing',
        categoryWeights: {Cat.improvisation: 0.9, Cat.musicianship: 0.5},
        topicAffinities: [
          'topic:improvisation:space',
          'topic:improvisation:phrasing',
        ],
      ),
      InspirationTrait(
        id: 'trait:bbking:small-bends',
        displayName: 'Small Bends',
        categoryWeights: {Cat.technique: 0.8, Cat.vocabulary: 0.4},
        topicAffinities: [
          'topic:technique:bending',
          'topic:musical-vocabulary:blues-language',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/stevie-ray-vaughan-20-guitar-techniques
  InspirationProfile(
    id: 'inspiration:stevie-ray-vaughan',
    displayName: 'Stevie Ray Vaughan',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.rhythm: 0.8,
      Cat.technique: 0.8,
      Cat.vocabulary: 0.8,
      Cat.musicianship: 0.7,
      Cat.improvisation: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:srv:texas-shuffle',
        displayName: 'Texas Shuffle',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:shuffle'],
      ),
      InspirationTrait(
        id: 'trait:srv:raking',
        displayName: 'Raking',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:raking'],
      ),
      InspirationTrait(
        id: 'trait:srv:double-stops',
        displayName: 'Double-Stops',
        categoryWeights: {Cat.fretboard: 0.7, Cat.vocabulary: 0.6},
        topicAffinities: [
          'topic:fretboard-knowledge:double-stops',
          'topic:musical-vocabulary:blues-language',
        ],
      ),
    ],
  ),
  // https://acousticguitar.com/video-lesson-learn-to-play-like-memphis-minnie-in-open-g-tuning
  InspirationProfile(
    id: 'inspiration:memphis-minnie',
    displayName: 'Memphis Minnie',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.technique: 0.8,
      Cat.rhythm: 0.7,
      Cat.chords: 0.6,
      Cat.vocabulary: 0.7,
      Cat.repertoire: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:minnie:fingerpicking',
        displayName: 'Fingerpicking',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:fingerstyle'],
      ),
      InspirationTrait(
        id: 'trait:minnie:open-tunings',
        displayName: 'Open Tunings',
        categoryWeights: {Cat.chords: 0.8},
        topicAffinities: ['topic:chords:open-tunings'],
      ),
      InspirationTrait(
        id: 'trait:minnie:call-and-response',
        displayName: 'Call and Response',
        categoryWeights: {Cat.ear: 0.7, Cat.improvisation: 0.6},
        topicAffinities: [
          'topic:ear-training:call-and-response',
          'topic:improvisation:question-and-answer',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/sister-rosetta-tharpe-blues-guitar
  // https://www.premierguitar.com/lessons/dr-mollys-guitar-lab-the-badass-riffs-of-sister-rosetta-tharpe
  InspirationProfile(
    id: 'inspiration:sister-rosetta-tharpe',
    displayName: 'Sister Rosetta Tharpe',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.vocabulary: 0.8,
      Cat.rhythm: 0.7,
      Cat.chords: 0.6,
      Cat.musicianship: 0.8,
      Cat.technique: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:tharpe:open-tunings',
        displayName: 'Open Tunings',
        categoryWeights: {Cat.chords: 0.8},
        topicAffinities: ['topic:chords:open-tunings'],
      ),
      InspirationTrait(
        id: 'trait:tharpe:chromatic-runs',
        displayName: 'Chromatic Runs',
        categoryWeights: {Cat.vocabulary: 0.9},
        topicAffinities: [
          'topic:musical-vocabulary:enclosures',
          'topic:musical-vocabulary:blues-language',
        ],
      ),
      InspirationTrait(
        id: 'trait:tharpe:double-stops',
        displayName: 'Double-Stops',
        categoryWeights: {Cat.fretboard: 0.7, Cat.vocabulary: 0.5},
        topicAffinities: ['topic:fretboard-knowledge:double-stops'],
      ),
    ],
  ),
  // https://www.guitarplayer.com/lessons/learn-to-play-slide-like-bonnie-raitt
  // https://www.guitarworld.com/lessons/bonnie-raitt-acoustic-fingerpicking
  InspirationProfile(
    id: 'inspiration:bonnie-raitt',
    displayName: 'Bonnie Raitt',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.musicianship: 0.7,
      Cat.chords: 0.6,
      Cat.ear: 0.6,
      Cat.repertoire: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:raitt:slide',
        displayName: 'Slide',
        categoryWeights: {Cat.technique: 0.9, Cat.ear: 0.4},
        topicAffinities: ['topic:technique:slide-guitar'],
      ),
      InspirationTrait(
        id: 'trait:raitt:open-tunings',
        displayName: 'Open Tunings',
        categoryWeights: {Cat.chords: 0.8},
        topicAffinities: ['topic:chords:open-tunings'],
      ),
      InspirationTrait(
        id: 'trait:raitt:fingerpicking',
        displayName: 'Fingerpicking',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:fingerstyle'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/8-david-gilmour-playing-techniques
  // https://www.guitarworld.com/lessons/soloing-strategies-david-gilmour
  InspirationProfile(
    id: 'inspiration:david-gilmour',
    displayName: 'David Gilmour',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.technique: 0.8,
      Cat.musicianship: 0.9,
      Cat.improvisation: 0.8,
      Cat.vocabulary: 0.5,
      Cat.creativity: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:gilmour:wide-bends',
        displayName: 'Wide Bends',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: [
          'topic:technique:bending',
          'topic:technique:pre-bends',
        ],
      ),
      InspirationTrait(
        id: 'trait:gilmour:melodic-phrasing',
        displayName: 'Melodic Phrasing',
        categoryWeights: {Cat.improvisation: 0.8, Cat.musicianship: 0.6},
        topicAffinities: [
          'topic:improvisation:phrasing',
          'topic:improvisation:target-notes',
        ],
      ),
      InspirationTrait(
        id: 'trait:gilmour:whammy-bar-vibrato',
        displayName: 'Whammy Bar Vibrato',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:whammy-bar'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/20-ways-to-play-guitar-like-jimmy-page
  // https://www.guitarworld.com/lessons/deep-how-utilize-unusual-alternate-tunings-style-led-zeppelin-s-jimmy-page
  InspirationProfile(
    id: 'inspiration:jimmy-page',
    displayName: 'Jimmy Page',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.repertoire: 0.8,
      Cat.vocabulary: 0.8,
      Cat.technique: 0.7,
      Cat.chords: 0.6,
      Cat.creativity: 0.6,
      Cat.rhythm: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:page:riffs',
        displayName: 'Riffs',
        categoryWeights: {Cat.repertoire: 0.9, Cat.rhythm: 0.5},
        topicAffinities: ['topic:repertoire:riffs'],
      ),
      InspirationTrait(
        id: 'trait:page:open-tunings',
        displayName: 'Open Tunings',
        categoryWeights: {Cat.chords: 0.8},
        topicAffinities: ['topic:chords:open-tunings'],
      ),
      InspirationTrait(
        id: 'trait:page:big-bends',
        displayName: 'Big Bends',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:bending'],
      ),
    ],
  ),
  // https://www.guitarplayer.com/lessons/eddie-van-halen-tapping
  // https://www.guitarplayer.com/lessons/eddie-van-halen-12-techniques-behind-his-riffing-rhythm-work
  InspirationProfile(
    id: 'inspiration:eddie-van-halen',
    displayName: 'Eddie Van Halen',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.rhythm: 0.8,
      Cat.creativity: 0.7,
      Cat.speed: 0.6,
      Cat.vocabulary: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:evh:tapping',
        displayName: 'Tapping',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: [
          'topic:technique:tapping',
          'topic:technique:two-hand-tapping',
        ],
      ),
      InspirationTrait(
        id: 'trait:evh:harmonics',
        displayName: 'Harmonics',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: [
          'topic:technique:natural-harmonics',
          'topic:technique:artificial-harmonics',
        ],
      ),
      InspirationTrait(
        id: 'trait:evh:rhythm-playing',
        displayName: 'Rhythm Playing',
        categoryWeights: {Cat.rhythm: 0.9, Cat.repertoire: 0.4},
        topicAffinities: ['topic:rhythm:groove', 'topic:rhythm:syncopation'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/guitar-strength-getting-slithery-and-sleazy-slurring-slash
  // https://www.musicradar.com/news/slash-guitar-lesson
  InspirationProfile(
    id: 'inspiration:slash',
    displayName: 'Slash',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.vocabulary: 0.8,
      Cat.technique: 0.8,
      Cat.legato: 0.6,
      Cat.improvisation: 0.6,
      Cat.repertoire: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:slash:pentatonic-runs',
        displayName: 'Pentatonic Runs',
        categoryWeights: {Cat.fretboard: 0.7, Cat.vocabulary: 0.7},
        topicAffinities: [
          'topic:fretboard-knowledge:pentatonics',
          'topic:musical-vocabulary:rock-vocabulary',
        ],
      ),
      InspirationTrait(
        id: 'trait:slash:slurs',
        displayName: 'Slurs',
        categoryWeights: {Cat.legato: 0.9},
        topicAffinities: [
          'topic:legato:pentatonic-legato',
          'topic:legato:pull-offs',
        ],
      ),
      InspirationTrait(
        id: 'trait:slash:bends',
        displayName: 'Bends',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:bending'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/tony-iommi-black-sabbath-riff-writing
  // https://www.musicradar.com/how-to/5-guitar-tricks-you-can-learn-from-tony-iommi
  InspirationProfile(
    id: 'inspiration:tony-iommi',
    displayName: 'Tony Iommi',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.repertoire: 0.8,
      Cat.rhythm: 0.8,
      Cat.chords: 0.7,
      Cat.technique: 0.6,
      Cat.creativity: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:iommi:power-chord-riffs',
        displayName: 'Power-Chord Riffs',
        categoryWeights: {Cat.chords: 0.8, Cat.repertoire: 0.7},
        topicAffinities: [
          'topic:chords:power-chords',
          'topic:repertoire:riffs',
        ],
      ),
      InspirationTrait(
        id: 'trait:iommi:trills',
        displayName: 'Trills',
        categoryWeights: {Cat.legato: 0.8},
        topicAffinities: [
          'topic:legato:hammer-ons',
          'topic:legato:pull-offs',
        ],
      ),
      InspirationTrait(
        id: 'trait:iommi:leaving-space',
        displayName: 'Leaving Space',
        categoryWeights: {Cat.rhythm: 0.6, Cat.improvisation: 0.7},
        topicAffinities: [
          'topic:improvisation:space',
          'topic:rhythm:accents',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/artist-lessons/learn-to-shred-like-yngwie-malmsteen-video-tab-masterclass
  // https://www.premierguitar.com/lessons/shred/yngwie-malmsteen-guitar-lesson
  InspirationProfile(
    id: 'inspiration:yngwie-malmsteen',
    displayName: 'Yngwie Malmsteen',
    group: InspirationGroup.rockAndMetal,
    categoryWeights: {
      Cat.picking: 0.9,
      Cat.speed: 0.9,
      Cat.vocabulary: 0.7,
      Cat.technique: 0.7,
      Cat.theory: 0.5,
      Cat.warmUp: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:malmsteen:sweep-picking',
        displayName: 'Sweep Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:sweep-picking'],
      ),
      InspirationTrait(
        id: 'trait:malmsteen:economy-picking',
        displayName: 'Economy Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:economy-picking'],
      ),
      InspirationTrait(
        id: 'trait:malmsteen:harmonic-minor-lines',
        displayName: 'Harmonic Minor Lines',
        categoryWeights: {Cat.vocabulary: 0.9, Cat.theory: 0.4},
        topicAffinities: ['topic:musical-vocabulary:neoclassical-lines'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/john-mayer-12-playing-tips
  // https://www.premierguitar.com/lessons/acoustic-lessons/acoustic-john-mayer
  InspirationProfile(
    id: 'inspiration:john-mayer',
    displayName: 'John Mayer',
    group: InspirationGroup.bluesAndRoots,
    categoryWeights: {
      Cat.chords: 0.8,
      Cat.technique: 0.8,
      Cat.rhythm: 0.7,
      Cat.musicianship: 0.7,
      Cat.vocabulary: 0.6,
      Cat.repertoire: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:mayer:thumb-slap',
        displayName: 'Thumb Slap',
        categoryWeights: {Cat.technique: 0.8, Cat.rhythm: 0.6},
        topicAffinities: ['topic:technique:thumb-slap'],
      ),
      InspirationTrait(
        id: 'trait:mayer:thumb-over-chords',
        displayName: 'Thumb-Over Chords',
        categoryWeights: {Cat.chords: 0.9},
        topicAffinities: ['topic:chords:thumb-over-chords'],
      ),
      InspirationTrait(
        id: 'trait:mayer:fingerstyle-on-electric',
        displayName: 'Fingerstyle on Electric',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:fingerstyle'],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/tommy-emmanuel-master-class-exclusive-tips-fingerpicking-flatpicking-harp-harmonics-more
  InspirationProfile(
    id: 'inspiration:tommy-emmanuel',
    displayName: 'Tommy Emmanuel',
    group: InspirationGroup.acousticAndFlamenco,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.repertoire: 0.7,
      Cat.rhythm: 0.7,
      Cat.picking: 0.5,
      Cat.chords: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:emmanuel:travis-picking',
        displayName: 'Travis Picking',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:travis-picking'],
      ),
      InspirationTrait(
        id: 'trait:emmanuel:harp-harmonics',
        displayName: 'Harp Harmonics',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:artificial-harmonics'],
      ),
      InspirationTrait(
        id: 'trait:emmanuel:hybrid-picking',
        displayName: 'Hybrid Picking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: ['topic:picking:hybrid-picking'],
      ),
    ],
  ),
  // https://www.premierguitar.com/lessons/a-beginners-guide-to-the-chet-atkins-sound
  // https://www.guitarworld.com/lessons/hole-notes-genius-chet-atkins
  InspirationProfile(
    id: 'inspiration:chet-atkins',
    displayName: 'Chet Atkins',
    group: InspirationGroup.acousticAndFlamenco,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.chords: 0.8,
      Cat.repertoire: 0.7,
      Cat.rhythm: 0.5,
      Cat.musicianship: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:atkins:travis-picking',
        displayName: 'Travis Picking',
        categoryWeights: {Cat.technique: 0.9},
        topicAffinities: ['topic:technique:travis-picking'],
      ),
      InspirationTrait(
        id: 'trait:atkins:harp-harmonics',
        displayName: 'Harp Harmonics',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:artificial-harmonics'],
      ),
      InspirationTrait(
        id: 'trait:atkins:melody-with-bass',
        displayName: 'Melody with Bass',
        categoryWeights: {Cat.chords: 0.9},
        topicAffinities: ['topic:chords:chord-melody'],
      ),
    ],
  ),
  // http://www.docsguitar.com/guitar.html
  // https://acousticguitar.com/how-to-play-guitar-like-doc-watson
  InspirationProfile(
    id: 'inspiration:doc-watson',
    displayName: 'Doc Watson',
    group: InspirationGroup.acousticAndFlamenco,
    categoryWeights: {
      Cat.picking: 0.9,
      Cat.rhythm: 0.7,
      Cat.repertoire: 0.8,
      Cat.technique: 0.6,
      Cat.speed: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:watson:flatpicking',
        displayName: 'Flatpicking',
        categoryWeights: {Cat.picking: 0.9},
        topicAffinities: [
          'topic:picking:alternate-picking',
          'topic:picking:crosspicking',
        ],
      ),
      InspirationTrait(
        id: 'trait:watson:bass-and-strum-rhythm',
        displayName: 'Bass-and-Strum Rhythm',
        categoryWeights: {Cat.rhythm: 0.8, Cat.chords: 0.5},
        topicAffinities: ['topic:rhythm:groove', 'topic:chords:open-chords'],
      ),
      InspirationTrait(
        id: 'trait:watson:fingerpicking',
        displayName: 'Fingerpicking',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: [
          'topic:technique:travis-picking',
          'topic:technique:fingerstyle',
        ],
      ),
    ],
  ),
  // https://www.guitarworld.com/lessons/paco-de-lucia-neuvo-flamenco-guitar
  // https://tuneclimb.com/history/artists/paco-de-lucia
  InspirationProfile(
    id: 'inspiration:paco-de-lucia',
    displayName: 'Paco de Lucía',
    group: InspirationGroup.acousticAndFlamenco,
    categoryWeights: {
      Cat.technique: 0.9,
      Cat.rhythm: 0.9,
      Cat.speed: 0.8,
      Cat.warmUp: 0.5,
      Cat.repertoire: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:delucia:picado',
        displayName: 'Picado',
        categoryWeights: {Cat.technique: 0.9, Cat.speed: 0.5},
        topicAffinities: ['topic:technique:picado'],
      ),
      InspirationTrait(
        id: 'trait:delucia:rasgueado',
        displayName: 'Rasgueado',
        categoryWeights: {Cat.technique: 0.8, Cat.rhythm: 0.6},
        topicAffinities: ['topic:technique:rasgueado'],
      ),
      InspirationTrait(
        id: 'trait:delucia:tremolo',
        displayName: 'Tremolo',
        categoryWeights: {Cat.technique: 0.8},
        topicAffinities: ['topic:technique:fingerstyle'],
      ),
    ],
  ),
  // https://www.musicradar.com/news/guitars/wes-montgomery-a-players-perspective-622741
  InspirationProfile(
    id: 'inspiration:wes-montgomery',
    displayName: 'Wes Montgomery',
    group: InspirationGroup.jazzFunkAndArabic,
    categoryWeights: {
      Cat.improvisation: 0.9,
      Cat.chords: 0.8,
      Cat.fretboard: 0.8,
      Cat.vocabulary: 0.7,
      Cat.musicianship: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:wes:octaves',
        displayName: 'Octaves',
        categoryWeights: {Cat.fretboard: 0.9},
        topicAffinities: ['topic:fretboard-knowledge:octaves'],
      ),
      InspirationTrait(
        id: 'trait:wes:block-chords',
        displayName: 'Block Chords',
        categoryWeights: {Cat.chords: 0.9},
        topicAffinities: ['topic:chords:chord-melody'],
      ),
      InspirationTrait(
        id: 'trait:wes:building-a-solo',
        displayName: 'Building a Solo',
        categoryWeights: {Cat.improvisation: 0.9},
        topicAffinities: [
          'topic:improvisation:motif-development',
          'topic:improvisation:dynamics',
        ],
      ),
    ],
  ),
  // https://www.ultimate-guitar.com/news/tab_spotlight/one-of-the-best-lessons-in-muted-funk-strumming-nile-rodgers-guitar-on-chics-le-freak-is-built-on-muting-with-both-hands
  // https://www.jazztimes.com/features/interviews/nile-rodgers-from-jazz-roots
  InspirationProfile(
    id: 'inspiration:nile-rodgers',
    displayName: 'Nile Rodgers',
    group: InspirationGroup.jazzFunkAndArabic,
    categoryWeights: {
      Cat.rhythm: 0.9,
      Cat.chords: 0.8,
      Cat.musicianship: 0.8,
      Cat.fretboard: 0.5,
    },
    traits: [
      InspirationTrait(
        id: 'trait:rodgers:muted-strumming',
        displayName: 'Muted Strumming',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:muted-strumming'],
      ),
      InspirationTrait(
        id: 'trait:rodgers:small-chord-shapes',
        displayName: 'Small Chord Shapes',
        categoryWeights: {Cat.chords: 0.8, Cat.fretboard: 0.5},
        topicAffinities: [
          'topic:chords:triads',
          'topic:fretboard-knowledge:triad-inversions',
        ],
      ),
      InspirationTrait(
        id: 'trait:rodgers:ghost-notes',
        displayName: 'Ghost Notes',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:ghost-notes'],
      ),
    ],
  ),
  // https://www.premierguitar.com/unleash-the-east-a-mediterranean-surf-primer
  // https://www.middleeasteye.net/discover/egypt-omar-khorshid-guitar-legend-career-celebrating
  // https://pan-african-music.com/omar-khorshid-with-love-2
  InspirationProfile(
    id: 'inspiration:omar-khorshid',
    displayName: 'Omar Khorshid',
    group: InspirationGroup.jazzFunkAndArabic,
    categoryWeights: {
      Cat.vocabulary: 0.9,
      Cat.technique: 0.7,
      Cat.rhythm: 0.7,
      Cat.picking: 0.7,
      Cat.creativity: 0.6,
    },
    traits: [
      InspirationTrait(
        id: 'trait:khorshid:arabic-melodies',
        displayName: 'Arabic Melodies',
        categoryWeights: {Cat.vocabulary: 0.9, Cat.ear: 0.4},
        topicAffinities: ['topic:musical-vocabulary:arabic-melodies'],
      ),
      InspirationTrait(
        id: 'trait:khorshid:slides-and-tremolo-picking',
        displayName: 'Slides and Tremolo Picking',
        categoryWeights: {Cat.picking: 0.7, Cat.legato: 0.5},
        topicAffinities: [
          'topic:picking:tremolo-picking',
          'topic:legato:slides',
        ],
      ),
      InspirationTrait(
        id: 'trait:khorshid:rhythmic-picking',
        displayName: 'Rhythmic Picking',
        categoryWeights: {Cat.rhythm: 0.9},
        topicAffinities: ['topic:rhythm:accents', 'topic:rhythm:syncopation'],
      ),
    ],
  ),
];
