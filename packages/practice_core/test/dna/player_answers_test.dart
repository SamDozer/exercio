import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  group('the guitarists', () {
    test('there are 52, and the new ones name techniques that exist', () {
      expect(InspirationRegistry.all, hasLength(52));
      final topics = {for (final t in PracticeCatalog.topics) t.id};
      for (final profile in InspirationRegistry.all.skip(14)) {
        expect(profile.traits.length, greaterThanOrEqualTo(2));
        for (final trait in profile.traits) {
          expect(trait.topicAffinities, isNotEmpty, reason: trait.id);
          expect(topics, containsAll(trait.topicAffinities), reason: trait.id);
          // A topic is only suggested inside its own section, so the trait has
          // to pull at least one of those sections up.
          expect(
            trait.topicAffinities.any(
              (id) => trait.categoryWeights
                  .containsKey(PracticeCatalog.findTopic(id)!.categoryId),
            ),
            isTrue,
            reason: trait.id,
          );
        }
      }
    });

    test('every group has someone in it', () {
      for (final group in InspirationGroup.values) {
        expect(InspirationRegistry.all.where((p) => p.group == group),
            isNotEmpty, reason: group.label);
      }
    });

    test('search ignores dots and accents', () {
      String only(String query) =>
          InspirationRegistry.search(query).single.displayName;
      expect(only('bb king'), 'B.B. King');
      expect(only('B.B. KING'), 'B.B. King');
      expect(only('paco de lucia'), 'Paco de Lucía');
      expect(only('Lucía'), 'Paco de Lucía');
    });

    test('a typed name picks one guitarist only when it can mean one', () {
      String? match(String typed) =>
          InspirationRegistry.matchTyped(typed)?.displayName;
      expect(match('hendrix'), 'Jimi Hendrix');
      expect(match('  Tom   Quayle '), 'Tom Quayle');
      expect(match('john'), isNull, reason: 'several');
      expect(match('al'), 'Al Di Meola', reason: 'whole words only');
      expect(match('eric clapton'), isNull);
      expect(match('عمر خورشيد'), isNull);
      expect(match(' . '), isNull);
    });
  });

  group('ways to practise', () {
    List<PracticeWay> offered({
      List<String> ids = const [],
      SkillLevel? level,
      bool care = false,
    }) =>
        PracticeWay.offeredTo(
          inspirationIds: ids,
          level: level,
          handsNeedCare: care,
        );

    test('every way names guitarists the app has', () {
      for (final way in PracticeWay.values) {
        expect(way.inspirationIds, isNotEmpty);
        for (final id in way.inspirationIds) {
          expect(InspirationRegistry.find(id), isNotNull, reason: id);
        }
      }
    });

    test('ways of the chosen guitarists come first', () {
      final ways = offered(
        ids: ['inspiration:wayne-krantz', 'inspiration:tom-quayle'],
      );
      expect(ways.take(2), [PracticeWay.smallBox, PracticeWay.timeFirst]);
      expect(ways.toSet(), hasLength(ways.length));
    });

    test('speed bursts need a full checklist and healthy hands', () {
      const bursts = PracticeWay.speedBursts;
      expect(offered(), isNot(contains(bursts)));
      expect(offered(level: SkillLevel.building), isNot(contains(bursts)));
      expect(offered(level: SkillLevel.solid), contains(bursts));
      expect(offered(level: SkillLevel.solid, care: true),
          isNot(contains(bursts)));
    });
  });

  test('the checklist decides the level', () {
    expect(
      [for (var i = 0; i <= 8; i++) SkillLevel.forCount(i)],
      [
        for (var i = 0; i < 3; i++) SkillLevel.starting,
        for (var i = 0; i < 3; i++) SkillLevel.building,
        for (var i = 0; i < 3; i++) SkillLevel.solid,
      ],
    );
  });
}
