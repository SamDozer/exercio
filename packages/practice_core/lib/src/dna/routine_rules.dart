import 'dart:math' as math;

import '../catalog/practice_catalog.dart';
import '../content/tempo_progression_policy.dart';
import 'dna_engine.dart';
import 'guitar_dna.dart';
import 'inspiration_registry.dart';
import 'player_answers.dart';
import 'practice_way.dart';

/// What the optional answers change about a routine.
///
/// The engine scores categories from the original questions. These rules sit on
/// top: what is left out, what must be in, how much of it, and in what order.
/// With none of the optional questions answered, every rule is empty.
class RoutineRules {
  RoutineRules(this.profile, this.minimumSectionMinutes)
      : way = _allowedWay(profile),
        _ticked = {
          for (final selection in profile.inspirations)
            for (final traitId in selection.traitIds)
              ...?InspirationRegistry.findTrait(traitId)?.topicAffinities,
        };

  final GuitarDNAProfile profile;
  final int minimumSectionMinutes;

  /// The chosen way, unless it no longer suits the player's other answers.
  final PracticeWay? way;

  /// Topics the player asked for by ticking a technique under a guitarist.
  final Set<String> _ticked;

  int get _total => profile.sessionDurationMinutes;

  static PracticeWay? _allowedWay(GuitarDNAProfile profile) {
    final way = profile.practiceWay;
    if (way == null) return null;
    return way.allowedFor(
      level: profile.skillLevel,
      handsNeedCare: profile.handsNeedCare,
    )
        ? way
        : null;
  }

  // --- what is left out ----------------------------------------------------

  static const _electricOnly = {
    'topic:technique:whammy-bar',
    'topic:technique:volume-swells',
  };

  static const _wideStretches = {
    'topic:legato:wide-stretch-legato',
    'topic:legato:three-notes-per-string',
    'topic:fretboard-knowledge:three-notes-per-string',
    'topic:fretboard-knowledge:four-notes-per-string',
    'topic:warm-up:stretching',
  };

  /// Everything in Picking needs one too.
  static const _needsPick = {
    'topic:warm-up:picking-preparation',
    'topic:technique:pick-slanting',
    'topic:technique:pinch-harmonics',
  };

  static const _needsFingers = {
    'topic:picking:hybrid-picking',
    'topic:picking:chicken-picking',
    'topic:technique:fingerstyle',
    'topic:technique:travis-picking',
    'topic:technique:thumb-slap',
    'topic:technique:picado',
    'topic:technique:rasgueado',
  };

  static const _advanced = {
    'topic:picking:sweep-picking',
    'topic:picking:escape-picking',
    'topic:legato:wide-stretch-legato',
    'topic:legato:intervallic-legato',
    'topic:speed-development:overspeed-practice',
    'topic:rhythm:polyrhythms',
    'topic:rhythm:odd-time-signatures',
    'topic:fretboard-knowledge:drop-2',
    'topic:fretboard-knowledge:drop-3',
    'topic:fretboard-knowledge:voice-leading',
    'topic:fretboard-knowledge:four-notes-per-string',
    'topic:improvisation:outside-playing',
    'topic:improvisation:fusion-vocabulary',
    'topic:technique:two-hand-tapping',
    'topic:technique:pick-slanting',
    'topic:chords:quartal-harmony',
    'topic:chords:altered-chords',
    'topic:musical-vocabulary:enclosures',
    'topic:musical-vocabulary:bebop-language',
    'topic:musical-vocabulary:fusion-vocabulary',
    'topic:musical-vocabulary:intervallic-lines',
    'topic:musical-vocabulary:neoclassical-lines',
    'topic:theory:secondary-dominants',
    'topic:theory:modal-interchange',
    'topic:theory:tritone-substitution',
    'topic:theory:diminished-harmony',
    'topic:theory:negative-harmony',
    'topic:theory:reharmonization',
    'topic:theory:chord-scale-theory',
  };

  /// What ticking a skill covers.
  static const Map<CleanSkill, Set<String>> _covers = {
    CleanSkill.openChordChanges: {'topic:chords:open-chords'},
    CleanSkill.barreChords: {'topic:chords:barre-chords'},
    CleanSkill.oneScale: {'topic:fretboard-knowledge:pentatonics'},
    CleanSkill.bendsInTune: {
      'topic:technique:bending',
      'topic:technique:pre-bends',
    },
    CleanSkill.alternatePicking: {'topic:picking:alternate-picking'},
    CleanSkill.hammerOnsPullOffs: {
      'topic:legato:hammer-ons',
      'topic:legato:pull-offs',
    },
    CleanSkill.improvising: {
      'topic:creativity:jam-tracks',
      'topic:musicianship:playing-with-backing-tracks',
    },
    CleanSkill.wholeSong: {'topic:repertoire:songs'},
  };

  late final Set<String> _covered = {
    for (final skill in profile.cleanSkills ?? const <CleanSkill>[])
      ...?_covers[skill],
  };

  /// Hands and the guitar have the last word. After them, a technique the
  /// player asked for by name beats what the other answers would leave out.
  bool allows(String topicId) {
    final guitar = profile.guitar;
    if (profile.stretchesBother && _wideStretches.contains(topicId)) {
      return false;
    }
    if (guitar != null &&
        guitar != GuitarType.electric &&
        _electricOnly.contains(topicId)) {
      return false;
    }
    // The player's own song takes the place of the general "Songs".
    if (song != null && topicId == 'topic:repertoire:songs') return false;
    if (_ticked.contains(topicId)) return true;

    if (profile.playedWith == PlayedWith.pick &&
        _needsFingers.contains(topicId)) {
      return false;
    }
    if (profile.playedWith == PlayedWith.fingers &&
        (topicId.startsWith('topic:picking:') ||
            _needsPick.contains(topicId))) {
      return false;
    }
    if (profile.skillLevel == SkillLevel.starting &&
        _advanced.contains(topicId)) {
      return false;
    }
    return way != PracticeWay.oneNewThing || !_covered.contains(topicId);
  }

  bool hasTopics(String categoryId) =>
      PracticeCatalog.topicsIn(categoryId).any((topic) => allows(topic.id));

  // --- what moves up or down -----------------------------------------------

  static const Map<PracticeWay, List<String>> _wayTopics = {
    PracticeWay.wholeNeck: [
      'topic:fretboard-knowledge:scale-sequences',
      'topic:fretboard-knowledge:modes',
      'topic:ear-training:singing-scales',
      'topic:ear-training:singing-arpeggios',
      'topic:theory:keys',
    ],
    PracticeWay.byEar: [
      'topic:ear-training:transcription',
      'topic:ear-training:chord-recognition',
      'topic:musicianship:playing-by-ear',
    ],
    PracticeWay.playMusic: [
      'topic:repertoire:songs',
      'topic:repertoire:solos',
    ],
    PracticeWay.smallBox: [
      'topic:creativity:restriction-exercises',
      'topic:improvisation:space',
    ],
    PracticeWay.timeFirst: [
      'topic:rhythm:saying-rhythms-aloud',
      'topic:rhythm:subdivisions',
      'topic:musicianship:timing',
    ],
    PracticeWay.speedBursts: [
      'topic:speed-development:burst-training',
      'topic:speed-development:relaxation-drills',
    ],
  };

  static const Map<ComingUp, List<String>> _eventTopics = {
    ComingUp.jam: ['topic:musicianship:playing-with-backing-tracks'],
    ComingUp.gig: [
      'topic:repertoire:performance-practice',
      'topic:repertoire:memorization',
    ],
    ComingUp.exam: ['topic:musicianship:sight-reading', 'topic:theory:keys'],
  };

  /// How far each topic moves inside its section.
  late final Map<String, double> topicShifts = () {
    final shifts = <String, double>{};
    void shift(Iterable<String> ids, double amount) {
      for (final id in ids) {
        shifts[id] = (shifts[id] ?? 0) + amount;
      }
    }

    // Above every other signal, in the order they are listed: these are what
    // the answer is about.
    final about = [
      ...?_eventTopics[profile.comingUp],
      ...?_wayTopics[way],
    ];
    for (var i = 0; i < about.length; i++) {
      shift([about[i]], 12.0 - i);
    }

    if (profile.playedWith == PlayedWith.fingers) {
      shift(const ['topic:technique:fingerstyle'], 1);
    }
    if (profile.playedWith == PlayedWith.both) {
      shift(const ['topic:picking:hybrid-picking'], 1);
    }
    shift(_covered.difference(_ticked), -1);
    return shifts;
  }();

  /// How far a whole section moves in the ranking.
  double categoryShift(String categoryId) => switch (profile.playedWith) {
        PlayedWith.fingers when categoryId == Cat.technique => 0.3,
        PlayedWith.both when categoryId == Cat.picking => 0.3,
        _ => 0,
      };

  // --- what must be in -----------------------------------------------------

  String? get song {
    final typed = profile.currentSong?.trim() ?? '';
    return typed.isEmpty ? null : typed;
  }

  /// Long days and chosen ways protect the hands.
  bool get limitsApply => way != null || _total >= 120;

  bool get _warmsUp => limitsApply || profile.backAfterBreak;

  String? get _eventCategory => switch (profile.comingUp) {
        ComingUp.jam => Cat.improvisation,
        ComingUp.gig || ComingUp.exam => Cat.repertoire,
        ComingUp.nothing || null => null,
      };

  /// Always in, whatever the length.
  late final List<String> required = {
    if (_warmsUp) Cat.warmUp,
    if (song != null) Cat.repertoire,
    if (_eventCategory != null) _eventCategory!,
  }.toList();

  static const Map<PracticeWay, List<String>> _wayCategories = {
    PracticeWay.wholeNeck: [Cat.fretboard, Cat.ear],
    PracticeWay.byEar: [Cat.ear, Cat.chords],
    PracticeWay.playMusic: [Cat.repertoire],
    PracticeWay.smallBox: [Cat.creativity, Cat.improvisation],
    PracticeWay.timeFirst: [Cat.rhythm, Cat.musicianship],
    PracticeWay.speedBursts: [Cat.speed],
  };

  List<String> get _leads => _wayCategories[way] ?? const [];

  static const Set<String> _music = {
    Cat.repertoire,
    Cat.improvisation,
    Cat.creativity,
  };

  bool get _endsWithMusic => profile.problem == PracticeProblem.bored;

  /// In when there is room, most important first.
  List<String> _wanted(List<String> ranked) => [
        ...switch (profile.comingUp) {
          ComingUp.jam => const [Cat.musicianship],
          ComingUp.exam => const [Cat.musicianship, Cat.theory],
          _ => const <String>[],
        },
        ..._leads,
        if (_endsWithMusic && !required.any(_music.contains))
          ranked.firstWhere(_music.contains),
      ];

  /// The sections, in order. Null when the plain ranking should decide.
  ///
  /// [pick] fills the routine up to a length from the ranking.
  List<String> choose({
    required List<String> ranked,
    required int plainCount,
    required List<String> Function(List<String> chosen, int count) pick,
  }) {
    var count = switch (way) {
      PracticeWay.timedBlocks => math.max(3, _total ~/ 15),
      PracticeWay.oneNewThing => math.max(2, plainCount - 2),
      _ => plainCount,
    };
    if (profile.problem == PracticeProblem.noodling) count--;

    // One section always comes from the main answers, so the extras get what
    // is left after that and the required ones.
    final affordable = _total ~/ minimumSectionMinutes;
    final forced = [...required];
    for (final id in _wanted(ranked)) {
      if (forced.length >= affordable - 1) break;
      if (!forced.contains(id) && hasTopics(id)) forced.add(id);
    }
    if (forced.isNotEmpty) count = math.max(count, forced.length + 1);
    count = math.min(count, affordable);

    var chosen = pick(forced, count);
    // Two hard sections of 20 minutes can't fill an hour. Add until they can.
    while (_capacity(chosen) < _total && chosen.length < ranked.length) {
      chosen = pick(forced, ++count);
    }
    return _ordered(chosen);
  }

  // --- in what order -------------------------------------------------------

  static const Set<String> _hard = {
    Cat.picking,
    Cat.legato,
    Cat.speed,
    Cat.technique,
  };

  static bool isHardOnHands(String categoryId) => _hard.contains(categoryId);

  List<String> _ordered(List<String> chosen) {
    var rest = [...chosen];
    String? last;
    if (_endsWithMusic) {
      last = rest.lastWhere(_music.contains, orElse: () => rest.last);
      rest.remove(last);
    }

    if (limitsApply) {
      final first = [
        for (final id in {Cat.warmUp, ..._leads, ...required})
          if (rest.contains(id)) id,
      ];
      rest = [
        ...first,
        ..._apart(
          [for (final id in rest) if (!first.contains(id)) id],
          afterHard: first.isNotEmpty && isHardOnHands(first.last),
        ),
      ];
    }
    return [...rest, if (last != null) last];
  }

  /// Keeps hard sections away from each other while there are light ones left.
  static List<String> _apart(List<String> ids, {required bool afterHard}) {
    final hard = [...ids.where(isHardOnHands)];
    final light = [...ids.where((id) => !isHardOnHands(id))];
    final result = <String>[];
    var previousHard = afterHard;
    while (hard.isNotEmpty || light.isNotEmpty) {
      final bool takeHard;
      if (hard.isEmpty || light.isEmpty) {
        takeHard = light.isEmpty;
      } else if (previousHard) {
        takeHard = false;
      } else {
        takeHard = hard.length > light.length ||
            ids.indexOf(hard.first) < ids.indexOf(light.first);
      }
      result.add((takeHard ? hard : light).removeAt(0));
      previousHard = takeHard;
    }
    return result;
  }

  // --- for how long --------------------------------------------------------

  /// The most minutes a section may take, or null for no limit.
  int? _limitFor(String categoryId) {
    if (categoryId == Cat.warmUp && _warmsUp) return 15;
    if (!limitsApply) return null;
    if (categoryId == Cat.speed && way == PracticeWay.speedBursts) return 10;
    return isHardOnHands(categoryId) ? 20 : null;
  }

  int _capacity(List<String> chosen) {
    var sum = 0;
    for (final id in chosen) {
      final limit = _limitFor(id);
      if (limit == null) return _total;
      sum += limit;
    }
    return sum;
  }

  double _share(String categoryId, double score) {
    if (way == PracticeWay.timedBlocks) return 1;
    if (way == PracticeWay.playMusic && categoryId == Cat.repertoire) return 2;
    if (_leads.contains(categoryId)) return math.max(score, 0.8);
    if (categoryId == Cat.warmUp) return score;
    // Asked for by name, so it gets more than the three-minute floor.
    return required.contains(categoryId) ? math.max(score, 0.6) : score;
  }

  /// Splits the session, moving what a limit cuts off to the other sections.
  List<int> split(
    List<String> chosen,
    Map<String, double> scores,
    List<int> Function(List<String> ids, Map<String, double> shares, int total)
        allocate,
  ) {
    final shares = {
      for (final id in chosen) id: _share(id, scores[id] ?? 0),
    };
    final fixed = <String, int>{};
    while (true) {
      final open = [for (final id in chosen) if (!fixed.containsKey(id)) id];
      final left = _total - fixed.values.fold<int>(0, (a, b) => a + b);
      final minutes = Map.fromIterables(open, allocate(open, shares, left));
      final over = [
        for (final MapEntry(:key, :value) in minutes.entries)
          if (value > (_limitFor(key) ?? value)) key,
      ];
      if (over.isEmpty) {
        return [for (final id in chosen) fixed[id] ?? minutes[id]!];
      }
      for (final id in over) {
        fixed[id] = _limitFor(id)!;
      }
    }
  }

  /// Topics in a section, next to the song if it has one.
  int topicsIn(String categoryId) => song == null || categoryId != Cat.repertoire
      ? _topicLimit
      : _topicLimit == 1
          ? 0
          : 2;

  int get _topicLimit {
    if (way == PracticeWay.timedBlocks || way == PracticeWay.oneNewThing) {
      return 1;
    }
    return switch (profile.problem) {
      PracticeProblem.noodling => 1,
      PracticeProblem.bored => 3,
      _ => 2,
    };
  }

  // --- how fast ------------------------------------------------------------

  static const Set<String> _hasTempo = {
    Cat.warmUp,
    Cat.picking,
    Cat.legato,
    Cat.speed,
    Cat.rhythm,
  };

  TempoProgressionPolicy? tempoFor(String categoryId) {
    if (!_hasTempo.contains(categoryId)) return null;
    // Timed blocks climb with the metronome even for a profile that never saw
    // the checklist, from the gentlest start.
    final level = profile.skillLevel ??
        (way == PracticeWay.timedBlocks ? SkillLevel.starting : null);
    if (level == null) return null;

    final bursts = way == PracticeWay.speedBursts && categoryId == Cat.speed;
    return TempoProgressionPolicy(
      startBpm: bursts
          ? level.targetBpm
          : level.startBpm - (profile.backAfterBreak ? 12 : 0),
      targetBpm: bursts ? level.targetBpm + 20 : level.targetBpm,
      incrementBpm: 4,
      cleanAttemptsRequired: 3,
    );
  }

  // --- and why -------------------------------------------------------------

  /// The new answers behind a section: the specific ones, then the general.
  (List<RecommendationReason>, List<RecommendationReason>) reasonsFor(
    String categoryId,
  ) {
    RecommendationReason because(String source, String detail) =>
        RecommendationReason(source: source, detail: detail);

    final event = profile.comingUp;
    final eventTouches = categoryId == _eventCategory ||
        (_eventTopics[event] ?? const []).any(
          (id) => PracticeCatalog.findTopic(id)?.categoryId == categoryId,
        );
    final tempo = tempoFor(categoryId);
    final way = this.way;

    return (
      [
        if (song != null && categoryId == Cat.repertoire)
          because('Song', song!),
        if (event != null && eventTouches) because('Coming up', event.label),
        if (way != null && _leads.contains(categoryId))
          because('How you practise', way.label),
        if (profile.backAfterBreak && categoryId == Cat.warmUp)
          because('Hands', 'Back after a break'),
      ],
      [
        if (way != null && _leads.isEmpty)
          because('How you practise', way.label),
        if (profile.guitar != null && categoryId == Cat.technique)
          because('Guitar', profile.guitar!.label),
        if (profile.playedWith != null &&
            (categoryId == Cat.technique || categoryId == Cat.picking))
          because('Plays with', profile.playedWith!.label),
        if (tempo != null) because('Tempo', 'Starts at ${tempo.startBpm} BPM'),
        if (profile.stretchesBother &&
            _wideStretches.any(
              (id) => PracticeCatalog.findTopic(id)?.categoryId == categoryId,
            ))
          because('Hands', 'No wide stretches'),
        if (profile.problem != null)
          because('What goes wrong', profile.problem!.label),
      ],
    );
  }
}
