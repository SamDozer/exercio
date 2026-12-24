import 'dart:isolate';

import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);
const _lengths = [15, 30, 45, 60, 90, 120, 180];
const _hard = {
  'category:picking',
  'category:legato',
  'category:speed-development',
  'category:technique',
};
const _wide = {
  'topic:legato:wide-stretch-legato',
  'topic:legato:three-notes-per-string',
  'topic:fretboard-knowledge:three-notes-per-string',
  'topic:fretboard-knowledge:four-notes-per-string',
  'topic:warm-up:stretching',
};

List<CleanSkill> skills(int count) => CleanSkill.values.take(count).toList();

GuitarDNAProfile player({
  int minutes = 60,
  Mission mission = Mission.techniqueUnreal,
  Weakness weakness = Weakness.speed,
  DreamSkill dream = DreamSkill.lightningSpeed,
  Map<String, List<String>> inspirations = const {},
  GuitarType? guitar,
  PlayedWith? playedWith,
  List<CleanSkill>? cleanSkills,
  PracticeProblem? problem,
  ComingUp? comingUp,
  String? song,
  bool backAfterBreak = false,
  bool stretchesBother = false,
  PracticeWay? way,
}) =>
    GuitarDNAProfile(
      id: 'dna-1',
      createdAtUtc: _utc,
      updatedAtUtc: _utc,
      mission: mission,
      inspirations: [
        for (final MapEntry(:key, :value) in inspirations.entries)
          InspirationSelection(inspirationId: key, traitIds: value),
      ],
      sessionDurationMinutes: minutes,
      daysPerWeek: 4,
      experience: ExperienceProfile.plateaued,
      weakness: weakness,
      dreamSkill: dream,
      guitar: guitar,
      playedWith: playedWith,
      cleanSkills: cleanSkills,
      problem: problem,
      comingUp: comingUp,
      currentSong: song,
      backAfterBreak: backAfterBreak,
      stretchesBother: stretchesBother,
      practiceWay: way,
    );

RoutineDraft routine(GuitarDNAProfile profile) =>
    RoutineGenerator.generate(profile);

extension on RoutineDraft {
  List<String> get ids => [for (final s in sections) s.categoryId];
  Set<String> get topics => {for (final s in sections) ...s.topicIds};
  DraftSection? at(String id) =>
      sections.where((s) => s.categoryId == 'category:$id').firstOrNull;
  Set<String> get reasons =>
      {for (final s in sections) for (final r in s.reasons) '$r'};
}

void main() {
  group('the guitar', () {
    test('acoustic and classical never get the whammy bar', () {
      const vai = {
        'inspiration:steve-vai': ['trait:vai:whammy-bar'],
      };
      expect(routine(player(inspirations: vai)).topics,
          contains('topic:technique:whammy-bar'));
      for (final guitar in [GuitarType.acoustic, GuitarType.classical]) {
        // Ticking it under Steve Vai does not grow one.
        final draft = routine(player(inspirations: vai, guitar: guitar));
        expect(draft.topics, isNot(contains('topic:technique:whammy-bar')));
      }
    });
  });

  group('pick or fingers', () {
    test('fingers drops picking and moves fingerstyle up', () {
      final draft = routine(player(playedWith: PlayedWith.fingers));
      expect(draft.at('picking'), isNull);
      expect(draft.at('technique')!.topicIds.first,
          'topic:technique:fingerstyle');
    });

    test('pick drops fingerstyle, unless it was asked for by name', () {
      const tommy = {
        'inspiration:tommy-emmanuel': ['trait:emmanuel:travis-picking'],
      };
      final plain = player(
        playedWith: PlayedWith.pick,
        inspirations: {'inspiration:tommy-emmanuel': const []},
      );
      expect(routine(plain).topics,
          isNot(contains('topic:technique:travis-picking')));
      expect(
        routine(player(playedWith: PlayedWith.pick, inspirations: tommy))
            .topics,
        contains('topic:technique:travis-picking'),
      );
    });

    test('both drops nothing and moves hybrid picking up', () {
      final before = routine(player());
      final after = routine(player(playedWith: PlayedWith.both));
      expect(before.topics, isNot(contains('topic:picking:hybrid-picking')));
      expect(after.topics, contains('topic:picking:hybrid-picking'));
    });
  });

  group('the checklist', () {
    test('sets the tempo of the sections that have one', () {
      for (final (count, start, target) in [
        (0, 60, 80),
        (2, 60, 80),
        (3, 72, 100),
        (5, 72, 100),
        (6, 88, 120),
        (8, 88, 120),
      ]) {
        final profile = player(cleanSkills: skills(count));
        for (final id in ['warm-up', 'picking', 'legato', 'speed-development',
            'rhythm']) {
          expect(
            RoutineGenerator.tempoFor(profile, 'category:$id'),
            TempoProgressionPolicy(
              startBpm: start,
              targetBpm: target,
              incrementBpm: 4,
              cleanAttemptsRequired: 3,
            ),
          );
        }
        expect(RoutineGenerator.tempoFor(profile, 'category:theory'), isNull);
      }
      expect(
        RoutineGenerator.tempoFor(player(), 'category:picking'),
        isNull,
        reason: 'never asked',
      );
    });

    test('hides advanced topics from starters, unless asked for', () {
      final profile = player(
        mission: Mission.ridiculousGroove,
        inspirations: {'inspiration:plini': const []},
        cleanSkills: const [],
      );
      expect(routine(profile).topics,
          isNot(contains('topic:rhythm:odd-time-signatures')));
      expect(
        routine(player(
          mission: Mission.ridiculousGroove,
          inspirations: {
            'inspiration:plini': ['trait:plini:odd-meters'],
          },
          cleanSkills: const [],
        )).topics,
        contains('topic:rhythm:odd-time-signatures'),
      );
    });

    test('moves what is already clean down', () {
      expect(
          routine(player(minutes: 90, cleanSkills: const []))
              .at('legato')!
              .topicIds,
          contains('topic:legato:hammer-ons'));
      expect(
        routine(player(
          minutes: 90,
          cleanSkills: const [CleanSkill.hammerOnsPullOffs],
        ))
            .at('legato')!
            .topicIds,
        isNot(contains('topic:legato:hammer-ons')),
      );
    });
  });

  group('what goes wrong', () {
    test('noodling: one section fewer, one exercise each', () {
      final before = routine(player());
      final after = routine(player(problem: PracticeProblem.noodling));
      expect(after.sections, hasLength(before.sections.length - 1));
      expect(after.sections.every((s) => s.topicIds.length == 1), isTrue);
    });

    test('bored: a third exercise, and music at the end', () {
      final draft = routine(player(problem: PracticeProblem.bored));
      expect(draft.sections.every((s) => s.topicIds.length == 3), isTrue);
      expect(
        ['category:repertoire', 'category:improvisation', 'category:creativity'],
        contains(draft.ids.last),
      );
    });

    test("don't know: every exercise gets its own time", () {
      expect(RoutineGenerator.timesEachExercise(player()), isFalse);
      expect(
        RoutineGenerator.timesEachExercise(
            player(problem: PracticeProblem.unsure)),
        isTrue,
      );
    });
  });

  group('coming up', () {
    test('a jam brings improvisation and backing tracks', () {
      final draft = routine(player(minutes: 15, comingUp: ComingUp.jam));
      expect(draft.at('improvisation'), isNotNull);
      expect(draft.topics,
          contains('topic:musicianship:playing-with-backing-tracks'));
      expect(draft.at('improvisation')!.reasons.first.toString(),
          'Coming up: A jam');
    });

    test('a gig brings performing and memorising', () {
      expect(
        routine(player(minutes: 15, comingUp: ComingUp.gig))
            .at('repertoire')!
            .topicIds,
        unorderedEquals([
          'topic:repertoire:performance-practice',
          'topic:repertoire:memorization',
        ]),
      );
    });

    test('an exam brings repertoire, sight-reading and keys', () {
      final draft = routine(player(minutes: 15, comingUp: ComingUp.exam));
      expect(draft.at('repertoire'), isNotNull);
      expect(
        draft.topics,
        containsAll(['topic:musicianship:sight-reading', 'topic:theory:keys']),
      );
    });
  });

  group('the song', () {
    test('gets a repertoire section with its own name', () {
      final section = routine(player(minutes: 15, song: '  Little Wing '))
          .at('repertoire')!;
      expect(section.song, 'Little Wing');
      expect(section.topicIds, isNot(contains('topic:repertoire:songs')));
      expect(section.reasons.first.toString(), 'Song: Little Wing');
    });

    test('leaves room for at most two more exercises', () {
      for (final (problem, count) in [
        (PracticeProblem.noodling, 0),
        (null, 2),
        (PracticeProblem.bored, 2),
      ]) {
        expect(
          routine(player(song: 'Spain', problem: problem))
              .at('repertoire')!
              .topicIds,
          hasLength(count),
        );
      }
    });

    test('blank means no song', () {
      expect(routine(player(song: '   ')).ids, routine(player()).ids);
    });
  });

  group('hands', () {
    test('after a break: warm-up first, and 12 BPM slower', () {
      final profile = player(
        mission: Mission.fretboardInsideOut,
        weakness: Weakness.theory,
        dream: DreamSkill.understandTheory,
        minutes: 15,
        cleanSkills: skills(4),
        backAfterBreak: true,
      );
      expect(routine(profile).ids.first, 'category:warm-up');
      final tempo = RoutineGenerator.tempoFor(profile, 'category:warm-up')!;
      expect((tempo.startBpm, tempo.targetBpm), (60, 100));
    });

    test('wide stretches stay out even when Holdsworth was picked for them',
        () {
      const holdsworth = {
        'inspiration:allan-holdsworth': [
          'trait:holdsworth:legato',
          'trait:holdsworth:wide-stretches',
          'trait:holdsworth:four-notes-per-string',
        ],
      };
      expect(routine(player(inspirations: holdsworth)).topics
          .intersection(_wide), isNotEmpty);
      final draft =
          routine(player(inspirations: holdsworth, stretchesBother: true));
      expect(draft.topics.intersection(_wide), isEmpty);
      expect(draft.reasons, contains('Hands: No wide stretches'));
    });
  });

  group('ways to practise', () {
    test('each one changes the routine and warms up first', () {
      final before = routine(player(cleanSkills: skills(8)));
      for (final way in PracticeWay.values) {
        final after = routine(player(cleanSkills: skills(8), way: way));
        expect(after.ids.first, 'category:warm-up', reason: way.label);
        expect(
          after.sections
              .map((s) => '${s.categoryId}${s.minutes}${s.topicIds}')
              .join(),
          isNot(before.sections
              .map((s) => '${s.categoryId}${s.minutes}${s.topicIds}')
              .join()),
          reason: way.label,
        );
        expect(after.reasons, contains('How you practise: ${way.label}'));
      }
    });

    test('timed blocks are equal and hold one goal each', () {
      for (final (minutes, blocks) in [
        (15, 3), (30, 3), (45, 3), (60, 4), (90, 6), (120, 8), (180, 12), //
      ]) {
        final draft =
            routine(player(minutes: minutes, way: PracticeWay.timedBlocks));
        expect(draft.sections, hasLength(blocks), reason: '$minutes');
        expect({for (final s in draft.sections) s.minutes},
            {minutes ~/ blocks}, reason: '$minutes');
        expect(draft.sections.every((s) => s.topicIds.length == 1), isTrue);
      }
      expect(
        RoutineGenerator.tempoFor(
                player(way: PracticeWay.timedBlocks), 'category:picking')!
            .startBpm,
        60,
      );
    });

    test('one new thing: two sections fewer, nothing already clean', () {
      final draft = routine(player(
        cleanSkills: skills(8),
        way: PracticeWay.oneNewThing,
      ));
      expect(draft.sections, hasLength(4));
      expect(draft.topics, isNot(contains('topic:picking:alternate-picking')));
      expect(draft.topics, isNot(contains('topic:legato:hammer-ons')));
    });

    test('the others start with what they are about', () {
      for (final (way, first, topic) in [
        (PracticeWay.wholeNeck, 'fretboard-knowledge',
            'topic:fretboard-knowledge:scale-sequences'),
        (PracticeWay.byEar, 'ear-training', 'topic:ear-training:transcription'),
        (PracticeWay.playMusic, 'repertoire', 'topic:repertoire:songs'),
        (PracticeWay.smallBox, 'creativity',
            'topic:creativity:restriction-exercises'),
        (PracticeWay.timeFirst, 'rhythm', 'topic:rhythm:saying-rhythms-aloud'),
        (PracticeWay.speedBursts, 'speed-development',
            'topic:speed-development:burst-training'),
      ]) {
        for (final minutes in _lengths) {
          final draft = routine(
              player(minutes: minutes, cleanSkills: skills(8), way: way));
          expect(draft.ids[1], 'category:$first', reason: '$way $minutes');
          expect(draft.sections[1].topicIds.first, topic,
              reason: '$way $minutes');
        }
      }
    });

    test('play music gives songs the most time', () {
      final draft = routine(player(way: PracticeWay.playMusic));
      final songs = draft.at('repertoire')!.minutes;
      expect(draft.sections.every((s) => s.minutes <= songs), isTrue);
    });

    test('bursts start above the comfortable tempo', () {
      final tempo = RoutineGenerator.tempoFor(
        player(cleanSkills: skills(8), way: PracticeWay.speedBursts),
        'category:speed-development',
      )!;
      expect((tempo.startBpm, tempo.targetBpm), (120, 140));
    });

    test('bursts are dropped when the hands or the level no longer fit', () {
      for (final profile in [
        player(way: PracticeWay.speedBursts, cleanSkills: skills(3)),
        player(
          way: PracticeWay.speedBursts,
          cleanSkills: skills(8),
          stretchesBother: true,
        ),
      ]) {
        expect(routine(profile).reasons,
            isNot(contains('How you practise: Speed bursts')));
      }
    });
  });

  test('a long routine warms up and keeps hard sections apart', () {
    for (final minutes in [120, 180]) {
      final ids = routine(player(minutes: minutes)).ids;
      expect(ids.first, 'category:warm-up');
      for (var i = 1; i < ids.length; i++) {
        expect(_hard.contains(ids[i - 1]) && _hard.contains(ids[i]), isFalse,
            reason: '$ids');
      }
    }
  });

  test('every mix of answers gives a routine that adds up', () async {
    final counts = await Future.wait([
      for (final focused in [true, false])
        for (final minutes in _lengths)
          Isolate.run(() => _sweep(focused: focused, minutes: minutes)),
    ]);
    expect(counts.reduce((a, b) => a + b), greaterThan(400000));
  }, timeout: const Timeout(Duration(minutes: 5)));
}

/// Every mix of the new answers at one length, for a player whose original
/// answers are all speed, or all writing. Returns how many were checked.
int _sweep({required bool focused, required int minutes}) {
  var checked = 0;
  for (final guitar in [null, GuitarType.electric, GuitarType.classical]) {
    for (final playedWith in [null, ...PlayedWith.values]) {
      for (final level in [null, 0, 4, 8]) {
        for (final problem in [null, ...PracticeProblem.values]) {
          for (final event in [null, ...ComingUp.values]) {
            for (final hands in [0, 1, 2, 3]) {
              for (final way in [null, ...PracticeWay.values]) {
                final profile = player(
                  minutes: minutes,
                  mission: focused
                      ? Mission.techniqueUnreal
                      : Mission.ridiculousGroove,
                  weakness: focused ? Weakness.speed : Weakness.chords,
                  dream: focused
                      ? DreamSkill.lightningSpeed
                      : DreamSkill.writeSongs,
                  inspirations: {
                    if (focused)
                      'inspiration:allan-holdsworth': [
                        'trait:holdsworth:legato',
                        'trait:holdsworth:wide-stretches',
                      ],
                  },
                  guitar: guitar,
                  playedWith: playedWith,
                  cleanSkills: level == null ? null : skills(level),
                  problem: problem,
                  comingUp: event,
                  song: null,
                  backAfterBreak: hands.isOdd,
                  stretchesBother: hands >= 2,
                  way: way,
                );
                _check(profile, routine(profile));
                final singing = _withSong(profile, 'Lamma Bada');
                _check(singing, routine(singing));
                checked += 2;
              }
            }
          }
        }
      }
    }
  }
  return checked;
}

GuitarDNAProfile _withSong(GuitarDNAProfile p, String song) => GuitarDNAProfile(
      id: p.id,
      createdAtUtc: p.createdAtUtc,
      updatedAtUtc: p.updatedAtUtc,
      mission: p.mission,
      inspirations: p.inspirations,
      sessionDurationMinutes: p.sessionDurationMinutes,
      daysPerWeek: p.daysPerWeek,
      experience: p.experience,
      weakness: p.weakness,
      dreamSkill: p.dreamSkill,
      guitar: p.guitar,
      playedWith: p.playedWith,
      cleanSkills: p.cleanSkills,
      problem: p.problem,
      comingUp: p.comingUp,
      currentSong: song,
      backAfterBreak: p.backAfterBreak,
      stretchesBother: p.stretchesBother,
      practiceWay: p.practiceWay,
    );

/// Plain checks: hundreds of thousands of `expect` calls are slow.
void _check(GuitarDNAProfile p, RoutineDraft draft) {
  void must(bool ok, String what) {
    if (ok) return;
    fail('$what\n${p.sessionDurationMinutes} min, ${p.guitar}, '
        '${p.playedWith}, ${p.cleanSkills?.length}, ${p.problem}, '
        '${p.comingUp}, song ${p.currentSong}, break ${p.backAfterBreak}, '
        'stretches ${p.stretchesBother}, ${p.practiceWay}\n'
        '${[for (final s in draft.sections) '${s.name} ${s.minutes} ${s.topicIds}'].join('\n')}');
  }

  final ids = draft.ids;
  must(draft.allocatedMinutes == p.sessionDurationMinutes, 'does not add up');
  must(ids.toSet().length == ids.length, 'a section repeats');

  final way = p.practiceWay;
  final usesWay = way != null &&
      way.allowedFor(level: p.skillLevel, handsNeedCare: p.handsNeedCare);
  final limits = usesWay || p.sessionDurationMinutes >= 120;

  for (final s in draft.sections) {
    must(s.minutes >= 3, '${s.name} is too short');
    must(s.topicIds.isNotEmpty || s.song != null, '${s.name} is empty');
    if (limits && _hard.contains(s.categoryId)) {
      must(s.minutes <= 20, '${s.name} is too long');
    }
    if (usesWay &&
        way == PracticeWay.speedBursts &&
        s.categoryId == 'category:speed-development') {
      must(s.minutes <= 10, 'bursts are too long');
    }
  }
  if (limits || p.backAfterBreak) {
    must(ids.contains('category:warm-up'), 'no warm-up');
  }
  if (limits) must(ids.first == 'category:warm-up', 'warm-up is not first');
  if (p.currentSong != null) {
    must(draft.at('repertoire')?.song == p.currentSong, 'the song is missing');
  }
  final event = switch (p.comingUp) {
    ComingUp.jam => 'improvisation',
    ComingUp.gig || ComingUp.exam => 'repertoire',
    _ => null,
  };
  if (event != null) must(draft.at(event) != null, 'the event is missing');

  final forced = {
    if (limits || p.backAfterBreak) 'category:warm-up',
    if (p.currentSong != null) 'category:repertoire',
    if (event != null) 'category:$event',
  };
  must(ids.length > forced.length, 'nothing from the main answers');

  final topics = draft.topics;
  if (p.stretchesBother) {
    must(topics.intersection(_wide).isEmpty, 'a wide stretch got in');
  }
  if (p.guitar == GuitarType.classical) {
    must(!topics.contains('topic:technique:whammy-bar'), 'whammy bar');
    must(!topics.contains('topic:technique:volume-swells'), 'volume swells');
  }
  if (p.playedWith == PlayedWith.fingers) {
    must(!ids.contains('category:picking'), 'picking for a finger player');
  }
  if (p.playedWith == PlayedWith.pick) {
    must(!topics.contains('topic:technique:fingerstyle'), 'fingerstyle');
  }
}
