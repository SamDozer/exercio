import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

GuitarDNAProfile profile({
  Mission mission = Mission.techniqueUnreal,
  List<InspirationSelection> inspirations = const [],
  int minutes = 60,
  int days = 4,
  ExperienceProfile experience = ExperienceProfile.plateaued,
  Weakness weakness = Weakness.timing,
  DreamSkill dream = DreamSkill.playClean,
  List<MusicalStyle> styles = const [],
}) =>
    GuitarDNAProfile(
      id: 'dna-1',
      createdAtUtc: _utc,
      updatedAtUtc: _utc,
      mission: mission,
      inspirations: inspirations,
      sessionDurationMinutes: minutes,
      daysPerWeek: days,
      experience: experience,
      weakness: weakness,
      dreamSkill: dream,
      styles: styles,
    );

void main() {
  group('the registry', () {
    test('ships every named inspiration exactly once', () {
      final names = InspirationRegistry.all.map((i) => i.displayName).toList();

      expect(names, containsAll(<String>[
        'Joe Satriani',
        'Steve Vai',
        'Guthrie Govan',
        'Tom Quayle',
        'Rick Graham',
        'Pat Metheny',
        'Plini',
        'Mateus Asato',
        'Eric Johnson',
        'John Petrucci',
        'Allan Holdsworth',
        'Tosin Abasi',
        'Andy Timmons',
        'Polyphia',
      ]));
      // Mateus Asato appears once, not twice.
      expect(names.toSet(), hasLength(names.length));
      expect(names.where((n) => n == 'Mateus Asato'), hasLength(1));
    });

    test('ids are unique across profiles and traits', () {
      final ids = InspirationRegistry.all.map((i) => i.id).toList();
      expect(ids.toSet(), hasLength(ids.length));

      final traitIds = [
        for (final profile in InspirationRegistry.all)
          for (final trait in profile.traits) trait.id,
        for (final trait in InspirationRegistry.generalTraits) trait.id,
      ];
      expect(traitIds.toSet(), hasLength(traitIds.length));
    });

    test('every weight names a real catalog category', () {
      final valid = {for (final c in PracticeCatalog.categories) c.id};

      for (final inspiration in InspirationRegistry.all) {
        for (final id in inspiration.categoryWeights.keys) {
          expect(valid, contains(id), reason: '${inspiration.id} → $id');
        }
        for (final trait in inspiration.traits) {
          for (final id in trait.categoryWeights.keys) {
            expect(valid, contains(id), reason: '${trait.id} → $id');
          }
        }
      }
      for (final trait in InspirationRegistry.generalTraits) {
        for (final id in trait.categoryWeights.keys) {
          expect(valid, contains(id), reason: '${trait.id} → $id');
        }
      }
    });

    test('every topic affinity names a real catalog topic', () {
      final valid = {for (final t in PracticeCatalog.topics) t.id};

      for (final inspiration in InspirationRegistry.all) {
        for (final trait in inspiration.traits) {
          for (final id in trait.topicAffinities) {
            expect(valid, contains(id), reason: '${trait.id} → $id');
          }
        }
      }
      for (final table in [
        DnaWeightTables.weaknessTopics,
        DnaWeightTables.dreamSkillTopics,
        DnaWeightTables.styleTopics,
      ]) {
        for (final entry in table.entries) {
          for (final id in entry.value) {
            expect(valid, contains(id), reason: '${entry.key} → $id');
          }
        }
      }
    });

    test('every answer table names a real catalog category', () {
      final valid = {for (final c in PracticeCatalog.categories) c.id};

      for (final table in [
        ...DnaWeightTables.mission.values,
        ...DnaWeightTables.experience.values,
        ...DnaWeightTables.weakness.values,
        ...DnaWeightTables.dreamSkill.values,
        ...DnaWeightTables.styles.values,
      ]) {
        for (final id in table.keys) {
          expect(valid, contains(id), reason: id);
        }
      }
    });

    test('every enum answer is covered by a table', () {
      for (final value in Mission.values) {
        expect(DnaWeightTables.mission[value], isNotNull, reason: '$value');
      }
      for (final value in ExperienceProfile.values) {
        expect(DnaWeightTables.experience[value], isNotNull, reason: '$value');
      }
      for (final value in Weakness.values) {
        expect(DnaWeightTables.weakness[value], isNotNull, reason: '$value');
        expect(DnaWeightTables.weaknessTopics[value], isNotNull);
      }
      for (final value in DreamSkill.values) {
        expect(DnaWeightTables.dreamSkill[value], isNotNull, reason: '$value');
        expect(DnaWeightTables.dreamSkillTopics[value], isNotNull);
      }
      for (final value in MusicalStyle.values) {
        expect(DnaWeightTables.styles[value], isNotNull, reason: '$value');
        expect(DnaWeightTables.styleTopics[value], isNotNull);
      }
    });

    test('searching names is case-insensitive', () {
      expect(
        InspirationRegistry.search('GOVAN').single.displayName,
        'Guthrie Govan',
      );
      expect(InspirationRegistry.search('quay').single.id,
          'inspiration:tom-quayle');
      expect(InspirationRegistry.search('zzz'), isEmpty);
      expect(InspirationRegistry.search(''), hasLength(14));
    });

    test('a retired or custom id degrades gracefully', () {
      expect(InspirationRegistry.find('inspiration:retired'), isNull);
      expect(InspirationRegistry.find(null), isNull);
      // A custom selection still gets the general traits to choose from.
      expect(
        InspirationRegistry.traitsFor(InspirationSelection.customInspirationId),
        InspirationRegistry.generalTraits,
      );
    });
  });

  group('the engine is deterministic', () {
    test('the same answers always produce the same result', () {
      final answers = profile(
        mission: Mission.solosTellStories,
        inspirations: const [
          InspirationSelection(
            inspirationId: 'inspiration:guthrie-govan',
            traitIds: ['trait:govan:phrasing'],
          ),
        ],
        weakness: Weakness.rhythm,
        dream: DreamSkill.improvise,
        styles: const [MusicalStyle.fusion],
      );

      final first = DnaEngine.compute(answers);
      final second = DnaEngine.compute(answers);

      expect(second.categoryScores, first.categoryScores);
      expect(second.pathName, first.pathName);
      expect(second.rankedCategories, first.rankedCategories);
    });

    test('the same DNA always produces the same routine', () {
      final answers = profile(minutes: 45);

      final first = RoutineGenerator.generate(answers);
      final second = RoutineGenerator.generate(answers);

      expect(
        second.sections.map((s) => '${s.categoryId}:${s.minutes}'),
        first.sections.map((s) => '${s.categoryId}:${s.minutes}'),
      );
      expect(
        second.sections.map((s) => s.topicIds),
        first.sections.map((s) => s.topicIds),
      );
    });
  });

  group('scores', () {
    test('normalise to 0..1 with a strongest of exactly 1', () {
      final result = DnaEngine.compute(profile());

      expect(result.categoryScores.values.every((v) => v >= 0), isTrue);
      expect(result.categoryScores.values.every((v) => v <= 1), isTrue);
      expect(result.categoryScores.values.reduce((a, b) => a > b ? a : b), 1.0);
    });

    test('cover every catalog category', () {
      final result = DnaEngine.compute(profile());

      expect(result.categoryScores, hasLength(15));
      for (final category in PracticeCatalog.categories) {
        expect(result.categoryScores, contains(category.id));
      }
    });

    test('are never negative, whatever the answers', () {
      for (final mission in Mission.values) {
        for (final dream in DreamSkill.values) {
          final result = DnaEngine.compute(
            profile(mission: mission, dream: dream),
          );
          expect(
            result.categoryScores.values.every((v) => v >= 0),
            isTrue,
            reason: '$mission / $dream',
          );
        }
      }
    });
  });

  group('inspirations are averaged, not summed', () {
    test('three inspirations do not triple the inspiration contribution', () {
      const govan = InspirationSelection(
        inspirationId: 'inspiration:guthrie-govan',
      );
      const quayle = InspirationSelection(
        inspirationId: 'inspiration:tom-quayle',
      );
      const holdsworth = InspirationSelection(
        inspirationId: 'inspiration:allan-holdsworth',
      );

      // All three are legato-heavy. If contributions were summed, legato would
      // run away with the routine simply because three names were chosen.
      final one = DnaEngine.compute(profile(inspirations: [govan]));
      final three = DnaEngine.compute(
        profile(inspirations: [govan, quayle, holdsworth]),
      );

      final oneLegato = one.categoryScores['category:legato']!;
      final threeLegato = three.categoryScores['category:legato']!;

      expect(threeLegato, lessThan(oneLegato * 1.6),
          reason: 'averaged, not tripled');
    });

    test('naming someone shifts the profile toward them', () {
      final none = DnaEngine.compute(profile(mission: Mission.techniqueUnreal));
      final metheny = DnaEngine.compute(
        profile(
          mission: Mission.techniqueUnreal,
          inspirations: const [
            InspirationSelection(inspirationId: 'inspiration:pat-metheny'),
          ],
        ),
      );

      expect(
        metheny.categoryScores['category:chords']!,
        greaterThan(none.categoryScores['category:chords']!),
      );
    });

    test('a trait matters on top of the name', () {
      const plain = InspirationSelection(
        inspirationId: 'inspiration:tom-quayle',
      );
      const withEconomy = InspirationSelection(
        inspirationId: 'inspiration:tom-quayle',
        traitIds: ['trait:quayle:economy-picking'],
      );

      final a = DnaEngine.compute(profile(inspirations: [plain]));
      final b = DnaEngine.compute(profile(inspirations: [withEconomy]));

      expect(
        b.categoryScores['category:picking']!,
        greaterThan(a.categoryScores['category:picking']!),
      );
    });

    test('a custom inspiration works through general traits', () {
      final custom = DnaEngine.compute(
        profile(
          inspirations: const [
            InspirationSelection(
              inspirationId: InspirationSelection.customInspirationId,
              customName: 'My teacher',
              traitIds: ['trait:general:harmony'],
            ),
          ],
        ),
      );
      final without = DnaEngine.compute(profile());

      // No celebrity needs to be built in for the system to respond.
      expect(
        custom.categoryScores['category:theory']!,
        greaterThan(without.categoryScores['category:theory']!),
      );
    });

    test('a retired inspiration id contributes nothing and does not throw', () {
      final result = DnaEngine.compute(
        profile(
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:retired',
              customName: 'Someone',
            ),
          ],
        ),
      );

      expect(result.categoryScores, hasLength(15));
      expect(result.pathName, isNotEmpty);
    });
  });

  group('answers pull in the right direction', () {
    test('a weakness raises its category', () {
      final other = DnaEngine.compute(profile(weakness: Weakness.speed));
      final ear = DnaEngine.compute(profile(weakness: Weakness.ear));

      expect(
        ear.categoryScores['category:ear-training']!,
        greaterThan(other.categoryScores['category:ear-training']!),
      );
    });

    test('a dream skill raises its category', () {
      final clean = DnaEngine.compute(profile(dream: DreamSkill.playClean));
      final fretboard =
          DnaEngine.compute(profile(dream: DreamSkill.knowTheFretboard));

      expect(
        fretboard.categoryScores['category:fretboard-knowledge']!,
        greaterThan(clean.categoryScores['category:fretboard-knowledge']!),
      );
    });

    test('where you are now changes the ranking', () {
      final finding = DnaEngine.compute(
        profile(experience: ExperienceProfile.findingNotes),
      );
      final repetitive = DnaEngine.compute(
        profile(experience: ExperienceProfile.repetitiveImproviser),
      );

      expect(
        finding.categoryScores['category:fretboard-knowledge']!,
        greaterThan(repetitive.categoryScores['category:fretboard-knowledge']!),
      );
      expect(
        repetitive.categoryScores['category:musical-vocabulary']!,
        greaterThan(finding.categoryScores['category:musical-vocabulary']!),
      );
    });

    test('a style nudges less than a dream skill or a weakness', () {
      // Compared on the same category, so the coefficients are what differ.
      final base = DnaEngine.compute(profile(dream: DreamSkill.playClean));
      final styled = DnaEngine.compute(
        profile(dream: DreamSkill.playClean, styles: const [MusicalStyle.jazz]),
      );
      final dreamed = DnaEngine.compute(
        profile(dream: DreamSkill.understandTheory),
      );

      final styleLift = styled.categoryScores['category:theory']! -
          base.categoryScores['category:theory']!;
      final dreamLift = dreamed.categoryScores['category:theory']! -
          base.categoryScores['category:theory']!;

      expect(styleLift, greaterThan(0), reason: 'a taste still counts');
      expect(styleLift, lessThan(dreamLift),
          reason: 'but far less than what you asked for outright');
    });
  });

  group('the result card', () {
    test('names a path and describes it without numbers', () {
      final result = DnaEngine.compute(
        profile(
          mission: Mission.solosTellStories,
          dream: DreamSkill.improvise,
        ),
      );

      expect(result.pathName, isNotEmpty);
      expect(result.summary, contains('emphasises'));
      // No coefficients leak into anything the player reads.
      expect(RegExp(r'\d').hasMatch(result.pathName), isFalse);
      expect(RegExp(r'\d').hasMatch(result.summary), isFalse);
    });

    test('the path name is deterministic and descriptive', () {
      final answers = profile(
        mission: Mission.fretboardInsideOut,
        dream: DreamSkill.knowTheFretboard,
      );

      final name = DnaEngine.compute(answers).pathName;
      expect(DnaEngine.compute(answers).pathName, name);
      // Descriptive, never a claim about who the player is or resembles.
      expect(name.toLowerCase(), isNot(contains('you')));
      expect(name.toLowerCase(), isNot(contains('next')));
    });

    test('the radar aggregates to eight readable dimensions', () {
      final result = DnaEngine.compute(profile());

      expect(result.dimensions, hasLength(8));
      expect(result.dimensions.values.every((v) => v >= 0 && v <= 1), isTrue);
      for (final dimension in DnaDimension.values) {
        expect(result.dimensions, contains(dimension));
        expect(dimension.label, isNotEmpty);
      }
    });

    test('every dimension has a plain-words band for accessibility', () {
      expect(DnaResult.bandFor(0.9), 'High');
      expect(DnaResult.bandFor(0.5), 'Medium');
      expect(DnaResult.bandFor(0.1), 'Low');
    });

    test('reasons are given in words, never coefficients', () {
      final result = DnaEngine.compute(
        profile(
          weakness: Weakness.timing,
          dream: DreamSkill.lightningSpeed,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:tom-quayle',
              traitIds: ['trait:quayle:legato'],
            ),
          ],
        ),
      );

      final legato = result.reasons['category:legato'] ?? const [];
      expect(
        legato.map((r) => r.toString()),
        contains('Inspiration: Tom Quayle · Legato'),
      );

      final rhythm = result.reasons['category:rhythm'] ?? const [];
      expect(rhythm.map((r) => r.source), contains('Weakness'));

      for (final list in result.reasons.values) {
        for (final reason in list) {
          expect(RegExp(r'\d\.\d').hasMatch(reason.toString()), isFalse);
        }
      }
    });
  });
}
