import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;
  late DriftCatalogRepository catalog;
  late DriftNotesRepository notes;
  late DriftHistoryRepository history;
  late DriftProgressQuery progress;

  setUp(() {
    db = newTestDatabase();
    content = DriftContentRepository(db);
    catalog = DriftCatalogRepository(db);
    notes = DriftNotesRepository(db);
    history = DriftHistoryRepository(db);
    progress = DriftProgressQuery(db);
  });

  tearDown(() => db.close());

  Future<Exercise> saveExercise({
    String name = 'Alternate Picking',
    int? difficulty,
    String? videoUrl,
    String? videoLabel,
  }) =>
      content.saveExercise(
        Exercise(
          id: '',
          name: name,
          difficulty: difficulty,
          videoUrl: videoUrl,
          videoLabel: videoLabel,
          lifecycle: testLifecycle(),
        ),
      );

  group('difficulty', () {
    test('is optional and round-trips', () async {
      final none = await saveExercise(name: 'Unrated');
      expect(none.difficulty, isNull);

      for (final value in [1, 2, 3, 4, 5]) {
        final saved = await saveExercise(name: 'Level $value', difficulty: value);
        expect((await content.findExercise(saved.id))!.difficulty, value);
      }
    });

    test('out of range is rejected rather than clamped', () async {
      // Clamping would hide a caller bug behind plausible data.
      for (final value in [0, -1, 6, 99]) {
        await expectLater(
          saveExercise(name: 'Bad $value', difficulty: value),
          throwsArgumentError,
          reason: '$value',
        );
      }
    });

    test('never influences progression', () async {
      // A structural guarantee: difficulty is not part of the policy at all.
      const policy = TempoProgressionPolicy(
        startBpm: 80,
        targetBpm: 120,
        incrementBpm: 10,
        cleanAttemptsRequired: 2,
      );
      final state = evaluateProgression(
        policy: policy,
        historyOldestFirst: const [
          AttemptRecord(outcome: AttemptOutcome.clean, bpmUsed: 80),
          AttemptRecord(outcome: AttemptOutcome.clean, bpmUsed: 80),
        ],
      );

      expect(state!.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 90);
    });
  });

  group('video reference', () {
    test('accepts an https link with a label', () async {
      final saved = await saveExercise(
        videoUrl: 'https://example.com/watch?v=abc',
        videoLabel: 'The lesson',
      );

      final loaded = (await content.findExercise(saved.id))!;
      expect(loaded.videoUrl, 'https://example.com/watch?v=abc');
      expect(loaded.videoLabel, 'The lesson');
    });

    test('rejects anything that is not http(s)', () async {
      // A stored `javascript:` reference must never reach a launcher.
      for (final url in [
        'javascript:alert(1)',
        'file:///etc/passwd',
        'not a url at all',
        'ftp://example.com/x',
      ]) {
        await expectLater(
          saveExercise(name: 'Bad $url', videoUrl: url),
          throwsArgumentError,
          reason: url,
        );
      }
    });

    test('an empty reference is simply absent', () async {
      final saved = await saveExercise(videoUrl: '   ');
      expect(Exercise.isValidVideoUrl(saved.videoUrl), isTrue);
    });
  });

  group('tags', () {
    test('are matched case-insensitively', () async {
      final exercise = await saveExercise();

      await catalog.setTagsFor(exercise.id, ['Metal', 'metal', 'METAL']);

      final tags = await catalog.tagsFor(exercise.id);
      expect(tags, hasLength(1), reason: 'one tag, not three');
      expect(tags.single.displayName, 'Metal');
      expect(await catalog.listTags(), hasLength(1));
    });

    test('several tags attach to one exercise', () async {
      final exercise = await saveExercise();

      await catalog.setTagsFor(exercise.id, ['Rock', 'Speed', 'Fusion']);

      expect(
        (await catalog.tagsFor(exercise.id)).map((t) => t.displayName).toSet(),
        {'Rock', 'Speed', 'Fusion'},
      );
    });

    test('are shared between exercises', () async {
      final first = await saveExercise(name: 'A');
      final second = await saveExercise(name: 'B');

      await catalog.setTagsFor(first.id, ['Fusion']);
      await catalog.setTagsFor(second.id, ['fusion']);

      expect(await catalog.listTags(), hasLength(1));
      expect(
        (await catalog.exerciseIdsForTags(['FUSION'])).toSet(),
        {first.id, second.id},
      );
    });

    test('setting tags replaces the previous set', () async {
      final exercise = await saveExercise();
      await catalog.setTagsFor(exercise.id, ['Rock', 'Speed']);

      await catalog.setTagsFor(exercise.id, ['Jazz']);

      expect(
        (await catalog.tagsFor(exercise.id)).map((t) => t.displayName),
        ['Jazz'],
      );
      // The tag itself survives for other exercises to use.
      expect(await catalog.listTags(), hasLength(3));
    });

    test('blank tags are ignored', () async {
      final exercise = await saveExercise();

      await catalog.setTagsFor(exercise.id, ['  ', '', 'Real']);

      expect(await catalog.tagsFor(exercise.id), hasLength(1));
    });
  });

  group('techniques trained', () {
    test('one exercise links to several catalog topics', () async {
      final exercise = await saveExercise(name: 'Paul Gilbert Sixes');

      await catalog.setTopicsFor(exercise.id, [
        'topic:picking:alternate-picking',
        'topic:warm-up:string-crossing',
        'topic:warm-up:synchronization',
      ]);

      expect(await catalog.topicsFor(exercise.id), hasLength(3));
    });

    test('the link survives renaming the exercise', () async {
      final exercise = await saveExercise(name: 'Alternate Picking');
      await catalog
          .setTopicsFor(exercise.id, ['topic:picking:alternate-picking']);

      await content.saveExercise(
        Exercise(
          id: exercise.id,
          name: 'My picking torture',
          lifecycle: exercise.lifecycle.touched(testNow),
        ),
      );

      // Named by stable id, so the user's rename costs nothing.
      expect(
        await catalog.topicsFor(exercise.id),
        ['topic:picking:alternate-picking'],
      );
      expect((await content.findExercise(exercise.id))!.name,
          'My picking torture');
    });

    test('several exercises may share one topic, when chosen explicitly',
        () async {
      final first = await saveExercise(name: 'Gilbert Sixes');
      final second = await saveExercise(name: 'Slow burn picking');

      await catalog.setTopicsFor(first.id, ['topic:picking:alternate-picking']);
      await catalog.setTopicsFor(second.id, ['topic:picking:alternate-picking']);

      expect(
        (await catalog.exerciseIdsForTopic('topic:picking:alternate-picking'))
            .toSet(),
        {first.id, second.id},
      );
    });

    test('classification is entirely optional', () async {
      final exercise = await saveExercise(name: 'Weird diminished sequence');

      expect(await catalog.topicsFor(exercise.id), isEmpty);
      expect(await catalog.tagsFor(exercise.id), isEmpty);
      expect(exercise.difficulty, isNull);
    });
  });

  group('section catalog provenance', () {
    test('is recorded and optional', () async {
      final template = await content.saveSessionTemplate(testTemplate());

      final classified = await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: template.id,
          name: 'Picking',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
          catalogCategoryId: 'category:picking',
          lifecycle: testLifecycle(),
        ),
      );
      final custom = await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: template.id,
          name: 'Tuesday technique',
          plannedDuration: const Duration(minutes: 10),
          position: 1,
          lifecycle: testLifecycle(),
        ),
      );

      final sections = await content.listSections(template.id);
      expect(
        sections.firstWhere((s) => s.id == classified.id).catalogCategoryId,
        'category:picking',
      );
      expect(
        sections.firstWhere((s) => s.id == custom.id).catalogCategoryId,
        isNull,
        reason: 'a typed name needs no catalog association',
      );
    });
  });

  group('attempt ratings', () {
    Future<String> attemptWith({int? bpm, String id = 'att-1'}) async {
      await history.appendSessionRun(
        testRun(),
        [testSectionRun()],
        [testAttempt(id: id, bpmUsed: bpm)],
      );
      return id;
    }

    test('fatigue and quality are optional and round-trip', () async {
      final id = await attemptWith();

      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
        fatigueRating: 4,
        qualityScore: 5,
      );

      final assessment = (await notes.findAssessment(id))!;
      expect(assessment.fatigueRating, 4);
      expect(assessment.qualityScore, 5);
      expect(assessment.outcome, AttemptOutcome.clean);
    });

    test('an unrated attempt has neither', () async {
      final id = await attemptWith();

      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.shaky,
        nowUtc: testNow,
      );

      final assessment = (await notes.findAssessment(id))!;
      expect(assessment.fatigueRating, isNull);
      expect(assessment.qualityScore, isNull);
    });

    test('out-of-range ratings are rejected', () async {
      final id = await attemptWith();

      for (final value in [0, 6, -3]) {
        await expectLater(
          notes.rateAttempt(
            exerciseAttemptId: id,
            outcome: AttemptOutcome.clean,
            nowUtc: testNow,
            qualityScore: value,
          ),
          throwsArgumentError,
          reason: '$value',
        );
      }
    });

    test('changing the outcome keeps a quality score already given', () async {
      final id = await attemptWith();
      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
        qualityScore: 4,
      );

      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.shaky,
        nowUtc: testNow,
      );

      // Absent means unchanged, not erased.
      expect((await notes.findAssessment(id))!.qualityScore, 4);
      expect((await notes.findAssessment(id))!.outcome, AttemptOutcome.shaky);
    });

    test('quality 5 is not the same claim as Clean', () async {
      final id = await attemptWith();

      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.failed,
        nowUtc: testNow,
        qualityScore: 5,
      );

      final assessment = (await notes.findAssessment(id))!;
      expect(assessment.outcome, AttemptOutcome.failed);
      expect(assessment.qualityScore, 5);
    });

    test('rating never rewrites the machine attempt', () async {
      final id = await attemptWith(bpm: 120);
      final before = (await history.listAttemptsForRun('run-1')).single;

      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.clean,
        nowUtc: testNow.add(const Duration(days: 1)),
        qualityScore: 3,
        fatigueRating: 2,
      );

      final after = (await history.listAttemptsForRun('run-1')).single;
      expect(after.bpmUsed, before.bpmUsed);
      expect(after.startedAtUtc, before.startedAtUtc);
      expect(after.activeDuration, before.activeDuration);
    });
  });

  group('derived statistics', () {
    Future<void> recordAttempts(
      List<({int bpm, AttemptOutcome outcome})> attempts,
    ) async {
      await history.appendSessionRun(
        testRun(),
        [testSectionRun()],
        [
          for (var i = 0; i < attempts.length; i++)
            testAttempt(
              id: 'a$i',
              bpmUsed: attempts[i].bpm,
              startedAt: testNow.add(Duration(minutes: i * 10)),
            ),
        ],
      );
      for (var i = 0; i < attempts.length; i++) {
        if (attempts[i].outcome == AttemptOutcome.unrated) continue;
        await notes.rateAttempt(
          exerciseAttemptId: 'a$i',
          outcome: attempts[i].outcome,
          nowUtc: testNow,
        );
      }
    }

    test('the progress series comes from attempts, oldest first', () async {
      await recordAttempts([
        (bpm: 120, outcome: AttemptOutcome.clean),
        (bpm: 125, outcome: AttemptOutcome.shaky),
        (bpm: 130, outcome: AttemptOutcome.clean),
      ]);

      final summary = await progress.summarise(exerciseSlotId: 'slot-1');

      expect(summary.points.map((p) => p.bpm), [120, 125, 130]);
      expect(summary.points.map((p) => p.outcome), [
        AttemptOutcome.clean,
        AttemptOutcome.shaky,
        AttemptOutcome.clean,
      ]);
      expect(summary.hasGraph, isTrue);
    });

    test('attempts without a tempo are left out of the graph', () async {
      await history.appendSessionRun(testRun(), [testSectionRun()], [
        testAttempt(id: 'a0', bpmUsed: null),
        testAttempt(id: 'a1', bpmUsed: 120, startedAt: testNow.add(
          const Duration(minutes: 10),
        )),
      ]);

      final summary = await progress.summarise(exerciseSlotId: 'slot-1');

      expect(summary.points, hasLength(1));
      expect(summary.hasGraph, isFalse, reason: 'one point is not a graph');
    });

    test('current BPM follows the progression recommendation', () async {
      await recordAttempts([
        (bpm: 120, outcome: AttemptOutcome.clean),
        (bpm: 120, outcome: AttemptOutcome.clean),
      ]);

      final summary = await progress.summarise(
        exerciseSlotId: 'slot-1',
        policy: const TempoProgressionPolicy(
          startBpm: 120,
          targetBpm: 160,
          incrementBpm: 5,
          cleanAttemptsRequired: 2,
        ),
      );

      expect(summary.currentBpm, 125, reason: 'two clean at 120 earns 125');
      expect(summary.targetBpm, 160);
      expect(summary.cleanStreak, 2);
    });

    test('without a policy, current BPM is the last tempo played', () async {
      await recordAttempts([
        (bpm: 100, outcome: AttemptOutcome.clean),
        (bpm: 110, outcome: AttemptOutcome.shaky),
      ]);

      final summary = await progress.summarise(exerciseSlotId: 'slot-1');

      expect(summary.currentBpm, 110);
      // No policy configured means there is no target to show.
      expect(summary.targetBpm, isNull);
    });

    test('editing an old rating recomputes the streak', () async {
      await recordAttempts([
        (bpm: 120, outcome: AttemptOutcome.clean),
        (bpm: 120, outcome: AttemptOutcome.clean),
        (bpm: 120, outcome: AttemptOutcome.clean),
      ]);
      const policy = TempoProgressionPolicy(
        startBpm: 120,
        targetBpm: 160,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      expect(
        (await progress.summarise(exerciseSlotId: 'slot-1', policy: policy))
            .cleanStreak,
        3,
      );

      // The middle attempt was not really clean after all.
      await notes.rateAttempt(
        exerciseAttemptId: 'a1',
        outcome: AttemptOutcome.failed,
        nowUtc: testNow,
      );

      final after =
          await progress.summarise(exerciseSlotId: 'slot-1', policy: policy);
      expect(after.cleanStreak, 1, reason: 'only the last one still counts');
      expect(after.currentBpm, 120, reason: 'no longer ready to advance');
    });

    test('an unrated attempt halts the streak', () async {
      await recordAttempts([
        (bpm: 120, outcome: AttemptOutcome.clean),
        (bpm: 120, outcome: AttemptOutcome.unrated),
        (bpm: 120, outcome: AttemptOutcome.clean),
      ]);

      final summary = await progress.summarise(exerciseSlotId: 'slot-1');

      expect(summary.cleanStreak, 1);
    });

    test('a slot and the exercise everywhere are summarised separately',
        () async {
      await history.appendSessionRun(testRun(), [testSectionRun()], [
        testAttempt(id: 'warm', exerciseSlotId: 'slot-warm', bpmUsed: 90),
        testAttempt(
          id: 'fast',
          exerciseSlotId: 'slot-fast',
          bpmUsed: 150,
          startedAt: testNow.add(const Duration(hours: 1)),
        ),
      ]);

      final warm = await progress.summarise(exerciseSlotId: 'slot-warm');
      final fast = await progress.summarise(exerciseSlotId: 'slot-fast');
      final both = await progress.summarise(exerciseId: 'ex-1');

      expect(warm.currentBpm, 90);
      expect(fast.currentBpm, 150);
      expect(both.points, hasLength(2), reason: 'the exercise everywhere');
    });

    test('no history is an empty summary, not a fabricated one', () async {
      final summary = await progress.summarise(exerciseSlotId: 'slot-1');

      expect(summary.points, isEmpty);
      expect(summary.currentBpm, isNull);
      expect(summary.cleanStreak, 0);
      expect(summary.hasGraph, isFalse);
    });

    test('asking for nothing returns nothing', () async {
      expect(
        (await progress.summarise()).isEmpty,
        isTrue,
      );
    });
  });

  group('practice field visibility', () {
    test('defaults are the shipped set', () async {
      final settings = await DriftSettingsRepository(db).load();

      expect(settings.fields.targetBpm, isTrue);
      expect(settings.fields.currentBpm, isTrue);
      expect(settings.fields.progressGraph, isTrue);
      expect(settings.fields.streak, isTrue);
      expect(settings.fields.difficulty, isTrue);
      expect(settings.fields.tags, isTrue);
      expect(settings.fields.videoReference, isFalse);
      expect(settings.fields.techniquesTrained, isTrue);
      expect(settings.fields.fatigueRating, isFalse);
      expect(settings.fields.qualityScore, isTrue);
      expect(settings.fields.outcomeRating, isTrue);
    });

    test('every toggle persists', () async {
      final repository = DriftSettingsRepository(db);
      final hidden = PracticeFields.defaults.copyWith(
        videoReference: true,
        fatigueRating: true,
        difficulty: false,
        streak: false,
      );

      await repository.save(const AppSettings().copyWith(fields: hidden));

      final loaded = await repository.load();
      expect(loaded.fields.videoReference, isTrue);
      expect(loaded.fields.fatigueRating, isTrue);
      expect(loaded.fields.difficulty, isFalse);
      expect(loaded.fields.streak, isFalse);
    });

    test('hiding a field never touches the data behind it', () async {
      final repository = DriftSettingsRepository(db);
      final exercise = await saveExercise(difficulty: 4);
      await catalog.setTagsFor(exercise.id, ['Fusion']);

      await repository.save(
        const AppSettings().copyWith(
          fields: PracticeFields.defaults
              .copyWith(difficulty: false, tags: false),
        ),
      );

      // The values are still there, waiting for the toggle to come back.
      expect((await content.findExercise(exercise.id))!.difficulty, 4);
      expect(await catalog.tagsFor(exercise.id), hasLength(1));

      await repository.save(
        const AppSettings().copyWith(fields: PracticeFields.defaults),
      );
      expect((await content.findExercise(exercise.id))!.difficulty, 4);
    });

    test('an unsaved value takes the defaults rather than hiding everything',
        () async {
      expect(PracticeFields.fromStorage(null), PracticeFields.defaults);
    });

    test('an explicitly empty selection really is everything off', () async {
      final none = PracticeFields.fromStorage('');

      expect(none.targetBpm, isFalse);
      expect(none.outcomeRating, isFalse);
    });
  });
}
