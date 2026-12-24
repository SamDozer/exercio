import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

/// The catalog is authoritative content. This test exists so it cannot be
/// quietly reduced, renamed, merged or deduplicated by a later refactor.
void main() {
  group('the catalog is exactly what was specified', () {
    test('15 categories, 161 topics', () {
      expect(PracticeCatalog.categories, hasLength(15));
      expect(PracticeCatalog.topics, hasLength(161));
      expect(PracticeCatalog.categoryCount, 15);
      expect(PracticeCatalog.topicCount, 161);
    });

    test('the categories are these, in this order', () {
      expect(
        PracticeCatalog.categories.map((c) => c.name),
        [
          'Warm-up',
          'Picking',
          'Legato',
          'Speed Development',
          'Rhythm',
          'Fretboard Knowledge',
          'Ear Training',
          'Improvisation',
          'Technique',
          'Chords',
          'Musical Vocabulary',
          'Creativity',
          'Repertoire',
          'Theory',
          'Musicianship',
        ],
      );
    });

    test('each category holds exactly the specified number of topics', () {
      const expected = {
        'Warm-up': 9,
        'Picking': 11,
        'Legato': 8,
        'Speed Development': 7,
        'Rhythm': 11,
        'Fretboard Knowledge': 18,
        'Ear Training': 7,
        'Improvisation': 10,
        'Technique': 21,
        'Chords': 13,
        'Musical Vocabulary': 12,
        'Creativity': 9,
        'Repertoire': 6,
        'Theory': 9,
        'Musicianship': 10,
      };

      for (final category in PracticeCatalog.categories) {
        expect(
          PracticeCatalog.topicsIn(category.id),
          hasLength(expected[category.name]),
          reason: category.name,
        );
      }
      expect(
        expected.values.reduce((a, b) => a + b),
        161,
        reason: 'the per-category counts must add up',
      );
    });

    test('every topic name is exactly as specified', () {
      const expected = <String, List<String>>{
        'Warm-up': [
          'Chromatics (1-2-3-4, spider)',
          'Permutations (1234, 1324, 2143...)',
          'Finger Independence',
          'Stretching',
          'String Crossing',
          'Synchronization',
          'Rhythmic Warmups',
          'Picking Preparation',
          'Legato Preparation',
        ],
        'Picking': [
          'Alternate Picking',
          'Economy Picking',
          'Sweep Picking',
          'Crosspicking',
          'String Skipping',
          'Outside Picking',
          'Inside Picking',
          'Escape Picking (USX/DSX)',
          'Hybrid Picking',
          'Chicken Picking',
          'Tremolo Picking',
        ],
        'Legato': [
          'Hammer-ons',
          'Pull-offs',
          'Slides',
          'Position Shifts',
          'Three Notes Per String',
          'Wide Stretch Legato',
          'Pentatonic Legato',
          'Intervallic Legato',
        ],
        'Speed Development': [
          'Burst Training',
          'Speed Pyramid',
          'Metronome Ladders',
          'Overspeed Practice',
          'Relaxation Drills',
          'Endurance',
          'Synchronization Speed',
        ],
        'Rhythm': [
          'Subdivisions',
          'Polyrhythms',
          'Odd Time Signatures',
          'Groove',
          'Ghost Notes',
          'Accents',
          'Syncopation',
          'Tuplets',
          'Shuffle',
          'Muted Strumming',
          'Saying Rhythms Aloud',
        ],
        'Fretboard Knowledge': [
          'Notes',
          'Intervals',
          'Octaves',
          'CAGED',
          'Three Notes Per String',
          'Pentatonics',
          'Modes',
          'Scale Sequences',
          'Triads',
          'Triad Inversions',
          'Seventh Chords',
          'Drop 2',
          'Drop 3',
          'Arpeggios',
          'Voice Leading',
          'Double Stops',
          'Chord Tone Mapping',
          'Four Notes Per String',
        ],
        'Ear Training': [
          'Interval Recognition',
          'Chord Recognition',
          'Singing Scales',
          'Singing Arpeggios',
          'Transcription',
          'Call & Response',
          'Relative Pitch',
        ],
        'Improvisation': [
          'Target Notes',
          'Motif Development',
          'Question & Answer',
          'Space',
          'Dynamics',
          'Phrasing',
          'Chord Tone Soloing',
          'Modal Improvisation',
          'Outside Playing',
          'Fusion Vocabulary',
        ],
        'Technique': [
          'Vibrato',
          'Bending',
          'Pre-bends',
          'Wide Vibrato',
          'Artificial Harmonics',
          'Natural Harmonics',
          'Pinch Harmonics',
          'Tapping',
          'Two-Hand Tapping',
          'Slides',
          'Palm Muting',
          'Raking',
          'Pick Slanting',
          'Fingerstyle',
          'Volume Swells',
          'Whammy Bar',
          'Slide Guitar',
          'Travis Picking',
          'Thumb Slap',
          'Picado',
          'Rasgueado',
        ],
        'Chords': [
          'Open Chords',
          'Barre Chords',
          'Triads',
          'Shell Voicings',
          'Quartal Harmony',
          'Extended Chords',
          'Altered Chords',
          'Slash Chords',
          'Chord Melody',
          'Comping',
          'Thumb-Over Chords',
          'Power Chords',
          'Open Tunings',
        ],
        'Musical Vocabulary': [
          'Licks',
          'Sequencing',
          'Enclosures',
          'Bebop Language',
          'Blues Language',
          'Rock Vocabulary',
          'Fusion Vocabulary',
          'Country Vocabulary',
          'Neo Soul Vocabulary',
          'Intervallic Lines',
          'Neoclassical Lines',
          'Arabic Melodies',
        ],
        'Creativity': [
          'Restriction Exercises',
          'One String Improvisation',
          'Motif Development',
          'Random Notes Challenge',
          'Drone Practice',
          'Jam Tracks',
          'Compose a Melody',
          'Compose a Solo',
          'Theme Variation',
        ],
        'Repertoire': [
          'Songs',
          'Solos',
          'Riffs',
          'Transcriptions',
          'Performance Practice',
          'Memorization',
        ],
        'Theory': [
          'Keys',
          'Functional Harmony',
          'Secondary Dominants',
          'Modal Interchange',
          'Tritone Substitution',
          'Diminished Harmony',
          'Negative Harmony',
          'Reharmonization',
          'Chord Scale Theory',
        ],
        'Musicianship': [
          'Dynamics',
          'Timing',
          'Feel',
          'Tone',
          'Recording Yourself',
          'Playing with Backing Tracks',
          'Playing by Ear',
          'Sight Reading',
          'Reading Rhythm',
          'Mental Practice',
        ],
      };

      for (final category in PracticeCatalog.categories) {
        expect(
          PracticeCatalog.topicsIn(category.id).map((t) => t.name).toList(),
          expected[category.name],
          reason: category.name,
        );
      }
    });

    test('the described categories carry their descriptions', () {
      String? descriptionOf(String name) => PracticeCatalog.categories
          .firstWhere((c) => c.name == name)
          .description;

      expect(descriptionOf('Warm-up'),
          'Blood flow, synchronization, relaxation.');
      expect(descriptionOf('Technique'),
          'Mixed section for expressive techniques.');
      expect(descriptionOf('Musical Vocabulary'),
          'Something many practice apps forget.');
      expect(descriptionOf('Creativity'),
          'Inspired by Guthrie, Vai, and Pat Metheny.');
    });
  });

  group('identity', () {
    test('ids are stable, deterministic and namespaced', () {
      expect(
        PracticeCatalog.findCategory('category:picking')?.name,
        'Picking',
      );
      expect(
        PracticeCatalog.findTopic('topic:picking:alternate-picking')?.name,
        'Alternate Picking',
      );
      expect(
        PracticeCatalog.findTopic('topic:warm-up:chromatics')?.name,
        'Chromatics (1-2-3-4, spider)',
      );
    });

    test('every id is unique', () {
      final categoryIds = PracticeCatalog.categories.map((c) => c.id).toSet();
      final topicIds = PracticeCatalog.topics.map((t) => t.id).toSet();

      expect(categoryIds, hasLength(15));
      expect(topicIds, hasLength(161));
      expect(categoryIds.intersection(topicIds), isEmpty);
    });

    test('every topic belongs to a real category', () {
      for (final topic in PracticeCatalog.topics) {
        expect(PracticeCatalog.categoryOf(topic), isNotNull,
            reason: topic.id);
      }
    });

    test('an unknown id resolves to null rather than throwing', () {
      expect(PracticeCatalog.findCategory('category:nope'), isNull);
      expect(PracticeCatalog.findTopic('topic:nope'), isNull);
      expect(PracticeCatalog.findCategory(null), isNull);
      expect(PracticeCatalog.topicsIn('category:nope'), isEmpty);
    });
  });

  group('duplicate names across categories stay distinct', () {
    void expectSharedName(String name, List<String> categories) {
      final matches =
          PracticeCatalog.topics.where((t) => t.name == name).toList();

      expect(matches, hasLength(categories.length), reason: name);
      expect(
        matches
            .map((t) => PracticeCatalog.categoryOf(t)!.name)
            .toList()
          ..sort(),
        categories.toList()..sort(),
        reason: name,
      );
      // Same name, different identity — deduplicating by name would destroy
      // taxonomy the user asked for.
      expect(matches.map((t) => t.id).toSet(), hasLength(categories.length));
    }

    test('the intentionally repeated names are all present', () {
      expectSharedName('Three Notes Per String',
          ['Legato', 'Fretboard Knowledge']);
      expectSharedName('Slides', ['Legato', 'Technique']);
      expectSharedName('Motif Development', ['Improvisation', 'Creativity']);
      expectSharedName(
          'Fusion Vocabulary', ['Improvisation', 'Musical Vocabulary']);
      expectSharedName('Dynamics', ['Improvisation', 'Musicianship']);
      expectSharedName('Triads', ['Fretboard Knowledge', 'Chords']);
    });
  });

  group('search', () {
    test('an empty query offers every category', () {
      final results = CatalogSearch.search('');

      expect(results, hasLength(15));
      expect(results.every((r) => r.kind == CatalogResultKind.category), isTrue);
    });

    test('is case-insensitive and matches partial words', () {
      expect(
        CatalogSearch.search('alt').map((r) => r.name),
        contains('Alternate Picking'),
      );
      expect(
        CatalogSearch.search('ALT').map((r) => r.name),
        contains('Alternate Picking'),
      );
      expect(
        CatalogSearch.search('ear').map((r) => r.name),
        contains('Ear Training'),
      );
    });

    test('finds a topic by name across categories', () {
      final results = CatalogSearch.search('fusion');

      expect(
        results.map((r) => r.name),
        contains('Fusion Vocabulary'),
      );
      // Both of them, with their categories intact.
      expect(
        results.where((r) => r.name == 'Fusion Vocabulary'),
        hasLength(2),
      );
    });

    test('keeps category context on duplicate names', () {
      final results = CatalogSearch.search('triad');
      final triads = results.where((r) => r.name == 'Triads').toList();

      expect(triads, hasLength(2));
      expect(
        triads.map((r) => r.categoryName).toList()..sort(),
        ['Chords', 'Fretboard Knowledge'],
      );
      // And the related one is still found.
      expect(results.map((r) => r.name), contains('Triad Inversions'));
    });

    test('a category match outranks a topic that merely contains the word',
        () {
      final results = CatalogSearch.search('picking');

      expect(results.first.kind, CatalogResultKind.category);
      expect(results.first.name, 'Picking');
    });

    test('nothing matching returns nothing, rather than everything', () {
      expect(CatalogSearch.search('zzzzz'), isEmpty);
    });

    test('topic search can be scoped to one category', () {
      final scoped =
          CatalogSearch.searchTopics('', categoryId: 'category:picking');

      expect(scoped, hasLength(11));
      expect(scoped.every((r) => r.categoryName == 'Picking'), isTrue);
    });

    test('unscoped topic search covers all 161', () {
      expect(CatalogSearch.searchTopics('', limit: 200), hasLength(161));
    });

    test('a scoped search still filters by name', () {
      final scoped = CatalogSearch.searchTopics(
        'sweep',
        categoryId: 'category:picking',
      );

      expect(scoped.map((r) => r.name), ['Sweep Picking']);
    });
  });
}
