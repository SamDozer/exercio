import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

GuitarDNAProfile profile({
  Mission mission = Mission.techniqueUnreal,
  List<InspirationSelection> inspirations = const [],
  int minutes = 60,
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
      daysPerWeek: 4,
      experience: experience,
      weakness: weakness,
      dreamSkill: dream,
      styles: styles,
    );

void main() {
  group('time allocation', () {
    test('always totals exactly the requested duration', () {
      for (final minutes in [15, 30, 45, 60, 90]) {
        for (final mission in Mission.values) {
          final draft = RoutineGenerator.generate(
            profile(minutes: minutes, mission: mission),
          );
          expect(
            draft.allocatedMinutes,
            minutes,
            reason: '$minutes minutes, $mission',
          );
          expect(draft.totalMinutes, minutes);
        }
      }
    });

    test('uses a sensible number of sections for the length', () {
      const expected = {15: 3, 30: 4, 45: 5, 60: 6, 90: 8};

      expected.forEach((minutes, count) {
        final draft = RoutineGenerator.generate(profile(minutes: minutes));
        expect(draft.sections, hasLength(count), reason: '$minutes minutes');
      });
    });

    test('never produces a section too short to be practice', () {
      for (final minutes in [15, 30, 45, 60, 90]) {
        final draft = RoutineGenerator.generate(profile(minutes: minutes));
        for (final section in draft.sections) {
          expect(
            section.minutes,
            greaterThanOrEqualTo(RoutineGenerator.minimumSectionMinutes),
            reason: '${section.name} in a $minutes-minute routine',
          );
        }
      }
    });

    test('every duration is a whole number of minutes', () {
      final draft = RoutineGenerator.generate(profile(minutes: 45));

      for (final section in draft.sections) {
        expect(section.minutes, isA<int>());
        expect(section.minutes, greaterThan(0));
      }
    });

    test('gives more time to stronger categories', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.fretboardInsideOut,
          dream: DreamSkill.knowTheFretboard,
          weakness: Weakness.theory,
          minutes: 60,
        ),
      );

      final fretboard = draft.sections
          .firstWhere((s) => s.categoryId == 'category:fretboard-knowledge');
      final smallest =
          draft.sections.map((s) => s.minutes).reduce((a, b) => a < b ? a : b);

      expect(fretboard.minutes, greaterThan(smallest));
    });

    test('rounding is deterministic, not arbitrary', () {
      // 45 across 5 sections rarely divides evenly; the leftover must land in
      // the same place every time.
      final first = RoutineGenerator.generate(profile(minutes: 45));
      final second = RoutineGenerator.generate(profile(minutes: 45));

      expect(
        second.sections.map((s) => s.minutes).toList(),
        first.sections.map((s) => s.minutes).toList(),
      );
    });

    test('a very short session carries fewer sections rather than slivers', () {
      final draft = RoutineGenerator.generate(profile(minutes: 15));

      expect(draft.allocatedMinutes, 15);
      expect(draft.sections.length * RoutineGenerator.minimumSectionMinutes,
          lessThanOrEqualTo(15));
    });
  });

  group('the routine is coherent', () {
    test('never repeats a category', () {
      for (final minutes in [15, 30, 45, 60, 90]) {
        final draft = RoutineGenerator.generate(profile(minutes: minutes));
        final ids = draft.sections.map((s) => s.categoryId).toList();
        expect(ids.toSet(), hasLength(ids.length), reason: '$minutes minutes');
      }
    });

    test('every section is a real catalog category', () {
      final draft = RoutineGenerator.generate(profile(minutes: 90));

      for (final section in draft.sections) {
        final category = PracticeCatalog.findCategory(section.categoryId);
        expect(category, isNotNull, reason: section.categoryId);
        expect(section.name, category!.name);
      }
    });

    test('every recommended topic exists in the catalog and belongs to its '
        'section', () {
      for (final minutes in [30, 60, 90]) {
        final draft = RoutineGenerator.generate(profile(minutes: minutes));
        for (final section in draft.sections) {
          for (final topicId in section.topicIds) {
            final topic = PracticeCatalog.findTopic(topicId);
            expect(topic, isNotNull, reason: topicId);
            expect(topic!.categoryId, section.categoryId, reason: topicId);
          }
        }
      }
    });

    test('one strong preference cannot fill the whole routine', () {
      // Everything here screams technique.
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.techniqueUnreal,
          dream: DreamSkill.lightningSpeed,
          weakness: Weakness.speed,
          styles: const [MusicalStyle.metal],
          minutes: 60,
        ),
      );

      const technical = {
        'category:warm-up',
        'category:picking',
        'category:legato',
        'category:speed-development',
        'category:technique',
      };
      final technicalCount = draft.sections
          .where((s) => technical.contains(s.categoryId))
          .length;

      // Strong preferences still dominate — they just cannot take every slot.
      expect(technicalCount, greaterThan(1));
      expect(technicalCount, lessThan(draft.sections.length));
    });

    test('a strong preference still leads', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.techniqueUnreal,
          dream: DreamSkill.lightningSpeed,
          weakness: Weakness.speed,
          minutes: 60,
        ),
      );

      expect(
        draft.sections.first.categoryId,
        anyOf(
          'category:speed-development',
          'category:picking',
          'category:technique',
        ),
      );
    });

    test('sections carry the reasons they were chosen', () {
      final draft = RoutineGenerator.generate(
        profile(weakness: Weakness.rhythm, minutes: 60),
      );

      final rhythm = draft.sections
          .where((s) => s.categoryId == 'category:rhythm')
          .toList();
      expect(rhythm, isNotEmpty);
      expect(
        rhythm.single.reasons.map((r) => r.source),
        contains('Weakness'),
      );
    });
  });

  group('the worked examples', () {
    test('Guthrie + Plini, weak rhythm, dreams of improvising, 60 minutes', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.solosTellStories,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:guthrie-govan',
              traitIds: ['trait:govan:phrasing', 'trait:govan:vocabulary'],
            ),
            InspirationSelection(
              inspirationId: 'inspiration:plini',
              traitIds: ['trait:plini:odd-meters'],
            ),
          ],
          weakness: Weakness.rhythm,
          dream: DreamSkill.improvise,
          minutes: 60,
        ),
      );

      final ids = draft.sections.map((s) => s.categoryId).toSet();
      expect(draft.allocatedMinutes, 60);
      expect(ids, contains('category:rhythm'), reason: 'the stated weakness');
      expect(ids, contains('category:improvisation'), reason: 'the dream');
      expect(ids, contains('category:musical-vocabulary'));
    });

    test('Satriani, phrasing and melodic solos, 30 minutes', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.phrasingGoosebumps,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:joe-satriani',
              traitIds: [
                'trait:satriani:phrasing',
                'trait:satriani:melodic-solos',
              ],
            ),
          ],
          weakness: Weakness.improvisation,
          dream: DreamSkill.playByFeel,
          minutes: 30,
        ),
      );

      final ids = draft.sections.map((s) => s.categoryId).toSet();
      expect(draft.allocatedMinutes, 30);
      expect(
        ids.intersection({
          'category:improvisation',
          'category:musicianship',
          'category:musical-vocabulary',
        }),
        isNotEmpty,
        reason: 'expressive and lead areas',
      );
    });

    test('Tom Quayle, legato and economy picking, 45 minutes', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.techniqueUnreal,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:tom-quayle',
              traitIds: [
                'trait:quayle:legato',
                'trait:quayle:economy-picking',
              ],
            ),
          ],
          weakness: Weakness.speed,
          dream: DreamSkill.lightningSpeed,
          minutes: 45,
        ),
      );

      final ids = draft.sections.map((s) => s.categoryId).toSet();
      expect(draft.allocatedMinutes, 45);
      expect(ids, contains('category:legato'));
      expect(ids, contains('category:picking'));

      // The traits surface the specific topics, not just the categories.
      final picking = draft.sections
          .firstWhere((s) => s.categoryId == 'category:picking');
      expect(picking.topicIds, contains('topic:picking:economy-picking'));
    });

    test('Pat Metheny, jazz harmony and voice leading, 60 minutes', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.improviseOverAnything,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:pat-metheny',
              traitIds: [
                'trait:metheny:jazz-harmony',
                'trait:metheny:voice-leading',
              ],
            ),
          ],
          weakness: Weakness.theory,
          dream: DreamSkill.understandTheory,
          styles: const [MusicalStyle.jazz],
          minutes: 60,
        ),
      );

      final ids = draft.sections.map((s) => s.categoryId).toSet();
      expect(draft.allocatedMinutes, 60);
      expect(
        ids.intersection({
          'category:theory',
          'category:chords',
          'category:fretboard-knowledge',
          'category:improvisation',
        }),
        hasLength(greaterThanOrEqualTo(3)),
        reason: 'harmony, fretboard and improvisation areas',
      );
    });
  });

  group('topic ranking', () {
    test('the dream skill surfaces its topics', () {
      final draft = RoutineGenerator.generate(
        profile(dream: DreamSkill.knowTheFretboard, minutes: 60),
      );

      final fretboard = draft.sections
          .where((s) => s.categoryId == 'category:fretboard-knowledge');
      expect(fretboard, isNotEmpty);
      expect(
        fretboard.single.topicIds,
        contains('topic:fretboard-knowledge:notes'),
      );
    });

    test('the weakness surfaces its topics', () {
      final draft = RoutineGenerator.generate(
        profile(weakness: Weakness.vibrato, minutes: 60),
      );

      final technique =
          draft.sections.where((s) => s.categoryId == 'category:technique');
      expect(technique, isNotEmpty);
      expect(technique.single.topicIds, contains('topic:technique:vibrato'));
    });

    test('an inspiration trait surfaces its topics', () {
      final draft = RoutineGenerator.generate(
        profile(
          mission: Mission.ridiculousGroove,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:plini',
              traitIds: ['trait:plini:odd-meters'],
            ),
          ],
          weakness: Weakness.chords,
          minutes: 60,
        ),
      );

      final rhythm =
          draft.sections.where((s) => s.categoryId == 'category:rhythm');
      expect(rhythm, isNotEmpty);
      expect(
        rhythm.single.topicIds,
        contains('topic:rhythm:odd-time-signatures'),
      );
    });

    test('a section always suggests something', () {
      final draft = RoutineGenerator.generate(profile(minutes: 90));

      for (final section in draft.sections) {
        expect(section.topicIds, isNotEmpty, reason: section.name);
      }
    });
  });
}
