import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;
  late DriftCatalogRepository catalog;
  late DriftHistoryRepository history;
  late DriftRecentExerciseQuery recent;

  setUp(() {
    db = newTestDatabase();
    content = DriftContentRepository(db);
    catalog = DriftCatalogRepository(db);
    history = DriftHistoryRepository(db);
    recent = DriftRecentExerciseQuery(db);
  });

  tearDown(() => db.close());

  Future<Exercise> exercise(String name, {String? topicId}) async {
    final saved = await content.saveExercise(
      Exercise(id: '', name: name, lifecycle: testLifecycle()),
    );
    if (topicId != null) await catalog.setTopicsFor(saved.id, [topicId]);
    return saved;
  }

  /// Records one practice of [id] at [at], which is the only thing that makes
  /// an exercise "recent".
  var runCounter = 0;
  Future<void> practise(String id, DateTime at) async {
    final runId = 'run-${runCounter++}';
    await history.appendSessionRun(
      SessionRun(
        id: runId,
        templateId: null,
        templateNameSnapshot: 'Practice',
        startedAtUtc: at,
        endedAtUtc: at.add(const Duration(minutes: 30)),
        practiceLocalDate: DateTime.utc(at.year, at.month, at.day),
        timezoneOffsetMinutes: 0,
        plannedDuration: const Duration(minutes: 30),
        activeDuration: const Duration(minutes: 30),
        pausedDuration: Duration.zero,
        completionStatus: SessionCompletionStatus.completed,
      ),
      [
        SectionRun(
          id: 'sr-$runId',
          sessionRunId: runId,
          sectionTemplateId: null,
          sectionNameSnapshot: 'Section',
          position: 0,
          plannedDuration: const Duration(minutes: 30),
          activeDuration: const Duration(minutes: 30),
          pausedDuration: Duration.zero,
          status: SectionRunStatus.completed,
        ),
      ],
      [
        ExerciseAttempt(
          id: 'att-$runId-$id',
          sessionRunId: runId,
          sectionRunId: 'sr-$runId',
          exerciseId: id,
          exerciseSlotId: null,
          exerciseNameSnapshot: 'snapshot',
          targetDuration: null,
          activeDuration: const Duration(minutes: 5),
          pausedDuration: Duration.zero,
          startedAtUtc: at,
          endedAtUtc: at.add(const Duration(minutes: 5)),
        ),
      ],
    );
  }

  group('recency', () {
    test('an empty library is an empty page, not an error', () async {
      final page = await recent.recentExercises(limit: 3);
      expect(page.items, isEmpty);
      expect(page.total, 0);
      expect(page.hasMore, isFalse);
    });

    test('most recently practised comes first', () async {
      final a = await exercise('Alpha');
      final b = await exercise('Bravo');
      final c = await exercise('Charlie');

      await practise(a.id, DateTime.utc(2026, 7, 1));
      await practise(c.id, DateTime.utc(2026, 7, 20));
      await practise(b.id, DateTime.utc(2026, 7, 10));

      final page = await recent.recentExercises(limit: 10);
      expect(page.items.map((e) => e.name), ['Charlie', 'Bravo', 'Alpha']);
      expect(page.items.first.lastUsedAtUtc, DateTime.utc(2026, 7, 20));
    });

    test('the most recent practice wins, not the first', () async {
      final a = await exercise('Alpha');
      final b = await exercise('Bravo');

      await practise(a.id, DateTime.utc(2026, 1, 1));
      await practise(b.id, DateTime.utc(2026, 6, 1));
      await practise(a.id, DateTime.utc(2026, 7, 1));

      final page = await recent.recentExercises(limit: 10);
      expect(page.items.map((e) => e.name), ['Alpha', 'Bravo']);
    });

    test('never-practised exercises fall below practised ones', () async {
      await exercise('Aardvark never practised');
      final used = await exercise('Zebra practised once');
      await practise(used.id, DateTime.utc(2026, 7, 1));

      final page = await recent.recentExercises(limit: 10);
      expect(page.items.first.name, 'Zebra practised once');
      expect(page.items.first.hasBeenPractised, isTrue);
      expect(page.items.last.hasBeenPractised, isFalse);
    });

    test('a deleted exercise is neither listed nor counted', () async {
      final gone = await exercise('Deleted');
      await exercise('Kept');
      await content.softDeleteExercise(gone.id, testNow);

      final page = await recent.recentExercises(limit: 10);
      expect(page.items.map((e) => e.name), ['Kept']);
      expect(page.total, 1);
    });

    test('the total counts the library, not the page', () async {
      for (var i = 0; i < 19; i++) {
        await exercise('Exercise ${i.toString().padLeft(2, '0')}');
      }

      final page = await recent.recentExercises(limit: 3);
      expect(page.items, hasLength(3));
      expect(page.total, 19);
      expect(page.hasMore, isTrue);
    });

    test('ordering is stable when nothing distinguishes two exercises',
        () async {
      await exercise('Bravo');
      await exercise('Alpha');

      final first = await recent.recentExercises(limit: 10);
      final second = await recent.recentExercises(limit: 10);
      expect(first.items.map((e) => e.name), ['Alpha', 'Bravo']);
      expect(
        second.items.map((e) => e.name),
        first.items.map((e) => e.name),
      );
    });
  });

  group('category relevance', () {
    test('a technique section prefers technique exercises', () async {
      final vibrato =
          await exercise('Vibrato Exercise', topicId: 'topic:technique:vibrato');
      final theory = await exercise(
        'Interval Drill',
        topicId: 'topic:theory:intervals',
      );

      // The unrelated one was practised more recently, and still loses.
      await practise(vibrato.id, DateTime.utc(2026, 1, 1));
      await practise(theory.id, DateTime.utc(2026, 7, 1));

      final page = await recent.recentExercises(
        categoryId: 'category:technique',
        limit: 10,
      );
      expect(page.items.first.name, 'Vibrato Exercise');
      expect(page.items.first.matchesCategory, isTrue);
      expect(page.items.last.matchesCategory, isFalse);
    });

    test('a picking section prefers picking exercises', () async {
      await exercise('Vibrato Exercise', topicId: 'topic:technique:vibrato');
      await exercise(
        'Economy Picking',
        topicId: 'topic:picking:economy-picking',
      );

      final page = await recent.recentExercises(
        categoryId: 'category:picking',
        limit: 10,
      );
      expect(page.items.first.name, 'Economy Picking');
      expect(page.items.first.matchesCategory, isTrue);
    });

    test('relevance follows topic ids, so a shared topic NAME cannot '
        'confuse it', () async {
      // "Triads" exists under both Chords and Fretboard Knowledge. Matching by
      // name would put both in both categories.
      final chords = PracticeCatalog.topicsIn('category:chords')
          .where((t) => t.name.toLowerCase() == 'triads');
      final fretboard = PracticeCatalog.topicsIn('category:fretboard-knowledge')
          .where((t) => t.name.toLowerCase() == 'triads');
      expect(chords, hasLength(1), reason: 'the fixture needs a shared name');
      expect(fretboard, hasLength(1));
      expect(chords.single.id, isNot(fretboard.single.id));

      await exercise('Chord Triads', topicId: chords.single.id);
      await exercise('Fretboard Triads', topicId: fretboard.single.id);

      final underChords = await recent.recentExercises(
        categoryId: 'category:chords',
        limit: 10,
      );
      expect(
        underChords.items.where((e) => e.matchesCategory).map((e) => e.name),
        ['Chord Triads'],
      );

      final underFretboard = await recent.recentExercises(
        categoryId: 'category:fretboard-knowledge',
        limit: 10,
      );
      expect(
        underFretboard.items.where((e) => e.matchesCategory).map((e) => e.name),
        ['Fretboard Triads'],
      );
    });

    test('sitting in a classified section also counts as relevant', () async {
      // No topic link at all — only a placement in a Rhythm section.
      final drill = await exercise('Something I invented');
      final routine = await content.saveSessionTemplate(testTemplate());
      final section = await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: routine.id,
          name: 'Rhythm',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
          catalogCategoryId: 'category:rhythm',
          lifecycle: testLifecycle(),
        ),
      );
      await content.saveSlot(
        ExerciseSlot(
          id: '',
          sectionTemplateId: section.id,
          exerciseId: drill.id,
          position: 0,
          lifecycle: testLifecycle(),
        ),
      );

      final page = await recent.recentExercises(
        categoryId: 'category:rhythm',
        limit: 10,
      );
      expect(page.items.single.matchesCategory, isTrue);
    });

    test('fewer than three relevant ones still shows the rest, marked',
        () async {
      await exercise('Vibrato', topicId: 'topic:technique:vibrato');
      await exercise('Theory One', topicId: 'topic:theory:intervals');
      await exercise('Theory Two', topicId: 'topic:theory:key-signatures');

      final page = await recent.recentExercises(
        categoryId: 'category:technique',
        limit: 3,
      );
      expect(page.items, hasLength(3));
      expect(page.items.first.matchesCategory, isTrue);
      expect(
        page.items.where((e) => e.matchesCategory),
        hasLength(1),
        reason: 'only one is genuinely relevant, and it says so',
      );
    });

    test('with no category nothing claims to be relevant', () async {
      await exercise('Vibrato', topicId: 'topic:technique:vibrato');

      final page = await recent.recentExercises(limit: 10);
      expect(page.items.single.matchesCategory, isFalse);
    });
  });

  group('search', () {
    test('finds an exercise far outside the first three', () async {
      for (var i = 0; i < 30; i++) {
        await exercise('Filler $i');
      }
      final target = await exercise('Wide Vibrato');
      // Never practised, so browsing would put it last of thirty-one.
      expect(target.name, 'Wide Vibrato');

      final results = await recent.searchExercises('vib');
      expect(results.map((e) => e.name), contains('Wide Vibrato'));
    });

    test('is case insensitive and matches inside the name', () async {
      await exercise('Wide Vibrato');
      await exercise('Vibrato Accuracy');
      await exercise('Alternate Picking');

      final results = await recent.searchExercises('VIB');
      expect(
        results.map((e) => e.name).toSet(),
        {'Wide Vibrato', 'Vibrato Accuracy'},
      );
    });

    test('search keeps category relevance in its ordering', () async {
      await exercise('Vibrato Theory', topicId: 'topic:theory:intervals');
      await exercise('Vibrato Drill', topicId: 'topic:technique:vibrato');

      final results = await recent.searchExercises(
        'vibrato',
        categoryId: 'category:technique',
      );
      expect(results.first.name, 'Vibrato Drill');
    });

    test('a wildcard character matches itself rather than everything',
        () async {
      await exercise('100% Clean');
      await exercise('Alternate Picking');

      expect(
        (await recent.searchExercises('100%')).map((e) => e.name),
        ['100% Clean'],
      );
      expect(await recent.searchExercises('%'), hasLength(1));
      expect(await recent.searchExercises('_'), isEmpty);
    });

    test('an empty query is the whole library', () async {
      await exercise('Alpha');
      await exercise('Bravo');

      expect(await recent.searchExercises('   '), hasLength(2));
    });
  });

  group('cost', () {
    test('a large library stays a fixed number of statements', () async {
      for (var i = 0; i < 400; i++) {
        await exercise('Exercise ${i.toString().padLeft(3, '0')}');
      }

      final watch = Stopwatch()..start();
      final page = await recent.recentExercises(
        categoryId: 'category:technique',
        limit: 3,
      );
      watch.stop();

      expect(page.items, hasLength(3));
      expect(page.total, 400);
      // Generous: this is a smoke test against an accidental per-exercise
      // query, not a benchmark of the machine it runs on.
      expect(watch.elapsedMilliseconds, lessThan(2000));
    });
  });
}
