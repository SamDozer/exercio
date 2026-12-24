import 'player_answers.dart';

/// A way of practising that guitarists have described in their own words.
///
/// A habit, never "their routine": no source gives one, and several of these
/// players say they never had one. No choice at all means a mixed routine.
enum PracticeWay {
  // https://www.guitarworld.com/blogs/john-petrucci-practice-tips-part-1
  timedBlocks(
    'Timed blocks',
    'Equal blocks with one small goal in each.',
    'John Petrucci split two hours into eight 15-minute blocks.',
    ['inspiration:john-petrucci'],
  ),

  // https://www.frankgambale.com/faq.htm
  // https://www.guitarworld.com/features/guthrie-govan-practice-tips
  oneNewThing(
    'One new thing',
    "Fewer, longer sections, only on what you can't do yet.",
    'Frank Gambale decides what to learn first, and skips what he knows.',
    ['inspiration:frank-gambale', 'inspiration:guthrie-govan'],
  ),

  // https://www.allaboutjazz.com/kurt-rosenwinkel-latitude-kurt-rosenwinkel-by-john-kelman
  // https://allanholdsworth.info/ahwiki/index.php/Practicing
  wholeNeck(
    'Whole neck',
    'Scales over the whole neck and through the keys, then singing them.',
    'Kurt Rosenwinkel takes scales up and down the neck through every key.',
    ['inspiration:kurt-rosenwinkel', 'inspiration:allan-holdsworth'],
  ),

  // https://www.musicradar.com/news/guitars/larry-carlton-on-steely-dan-joni-mitchell-and-solo-secrets-626839
  // https://rjmarx.substack.com/p/an-interview-with-john-scofield-part
  byEar(
    'By ear',
    'Work out a short phrase from a record, then the chords under it.',
    'Larry Carlton learned four-bar phrases from records, then the chords.',
    [
      'inspiration:larry-carlton',
      'inspiration:mike-stern',
      'inspiration:john-scofield',
    ],
  ),

  // https://www.musicradar.com/news/matteo-mancuso-the-journey-interview
  // https://www.musicradar.com/news/fusion-legend-scott-henderson-my-top-5-tips-for-guitarists
  playMusic(
    'Play music',
    'Songs get the most time. Technique is worked on inside them.',
    'Matteo Mancuso has no strict routine and always tries to learn songs.',
    ['inspiration:matteo-mancuso', 'inspiration:scott-henderson'],
  ),

  // https://www.guitarworld.com/lessons/artist-lessons/wayne-krantz-jazz-fusion-improv
  // https://www.premierguitar.com/interview-wayne-krantz-inside-the-beat
  smallBox(
    'Small box',
    'Improvise inside four frets with only a metronome.',
    'Wayne Krantz limits himself to four frets to break his own habits.',
    ['inspiration:wayne-krantz'],
  ),

  // https://www.musicradar.com/news/guitars/john-mclaughlin-on-his-ethos-prs-and-paco-de-lucia-637076
  timeFirst(
    'Time first',
    'Say the rhythm out loud, then keep time through silent bars.',
    'John McLaughlin sings a rhythm before he plays it.',
    ['inspiration:john-mclaughlin', 'inspiration:tom-quayle'],
  ),

  // https://guitarsexchange.com/en/unplugged/704/shawn-lane
  speedBursts(
    'Speed bursts',
    'Short bursts above your comfortable speed, then a step back.',
    'Shawn Lane jumped past his top speed first, then cleaned it up.',
    ['inspiration:shawn-lane'],
  );

  const PracticeWay(
    this.label,
    this.description,
    this.onRecord,
    this.inspirationIds,
  );

  final String label;

  /// What the routine does.
  final String description;

  /// What a player has said about it, in our words.
  final String onRecord;

  final List<String> inspirationIds;

  /// Speed above the comfortable limit is for players who are ready for it and
  /// whose hands are fine.
  bool allowedFor({required SkillLevel? level, required bool handsNeedCare}) =>
      this != speedBursts || (level == SkillLevel.solid && !handsNeedCare);

  /// The ways to offer, those of the chosen guitarists first.
  static List<PracticeWay> offeredTo({
    required Iterable<String> inspirationIds,
    required SkillLevel? level,
    required bool handsNeedCare,
  }) {
    final chosen = inspirationIds.toSet();
    final allowed = [
      for (final way in values)
        if (way.allowedFor(level: level, handsNeedCare: handsNeedCare)) way,
    ];
    bool isTheirs(PracticeWay way) => way.inspirationIds.any(chosen.contains);
    return [...allowed.where(isTheirs), ...allowed.where((w) => !isTheirs(w))];
  }
}
