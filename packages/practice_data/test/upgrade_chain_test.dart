import 'dart:io';

import 'package:drift/native.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/old_schemas.dart';
import 'support/test_database.dart';

/// Everything a real install holds, upgraded through every migration.
///
/// The point is not that the migration statements run — `migration_test.dart`
/// covers that. It is that a database with a full day of practice in it comes
/// out the other side with the same practice in it. A user's history is the
/// one thing an upgrade may never lose.
///
/// Deliberately never deletes and recreates the file: that would test nothing.

final _seeded = DateTime.utc(2026, 5, 12, 19, 30);

/// Writes a routine, a session and every note kind that hangs off them.
Future<void> _seedPractice(PracticeDatabase db, {required bool withCatalog}) async {
  final content = DriftContentRepository(db);
  final history = DriftHistoryRepository(db);
  final notes = DriftNotesRepository(db);

  final exercise = await content.saveExercise(
    Exercise(
      id: 'ex-picking',
      name: 'Alternate Picking',
      defaultBpm: 120,
      targetBpm: 168,
      defaultTuningLabel: 'Drop D',
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );
  final routine = await content.saveSessionTemplate(
    SessionTemplate(
      id: 'tpl-daily',
      name: 'Daily Practice',
      description: 'The one I actually do',
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );
  final section = await content.saveSection(
    SectionTemplate(
      id: 'sec-technique',
      sessionTemplateId: routine.id,
      name: 'Technique',
      plannedDuration: const Duration(minutes: 25),
      position: 0,
      catalogCategoryId: withCatalog ? 'category:picking' : null,
      catalogTopicId: withCatalog ? 'topic:picking:alternate-picking' : null,
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );
  await content.saveSlot(
    ExerciseSlot(
      id: 'slot-1',
      sectionTemplateId: section.id,
      exerciseId: exercise.id,
      position: 0,
      bpmOverride: 132,
      tuningOverride: 'Standard',
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );

  if (withCatalog) {
    final catalog = DriftCatalogRepository(db);
    await catalog.setTopicsFor(exercise.id, ['topic:picking:alternate-picking']);
    await catalog.setTagsFor(exercise.id, ['Fusion']);
  }

  await history.appendSessionRun(
    SessionRun(
      id: 'run-1',
      templateId: routine.id,
      templateNameSnapshot: 'Daily Practice',
      startedAtUtc: _seeded,
      endedAtUtc: _seeded.add(const Duration(minutes: 52)),
      practiceLocalDate: DateTime.utc(2026, 5, 12),
      timezoneOffsetMinutes: 180,
      plannedDuration: const Duration(minutes: 50),
      activeDuration: const Duration(minutes: 48),
      pausedDuration: const Duration(minutes: 4),
      completionStatus: SessionCompletionStatus.completed,
    ),
    [
      SectionRun(
        id: 'sr-1',
        sessionRunId: 'run-1',
        sectionTemplateId: section.id,
        sectionNameSnapshot: 'Technique',
        position: 0,
        plannedDuration: const Duration(minutes: 25),
        activeDuration: const Duration(minutes: 26),
        pausedDuration: Duration.zero,
        status: SectionRunStatus.completed,
      ),
    ],
    [
      ExerciseAttempt(
        id: 'att-1',
        sessionRunId: 'run-1',
        sectionRunId: 'sr-1',
        exerciseId: exercise.id,
        exerciseSlotId: 'slot-1',
        exerciseNameSnapshot: 'Alternate Picking',
        targetDuration: const Duration(minutes: 10),
        activeDuration: const Duration(minutes: 11),
        pausedDuration: Duration.zero,
        bpmUsed: 132,
        targetBpm: 168,
        tuningSnapshot: 'Standard',
        startedAtUtc: _seeded,
        endedAtUtc: _seeded.add(const Duration(minutes: 11)),
      ),
    ],
  );

  await notes.rateAttempt(
    exerciseAttemptId: 'att-1',
    outcome: AttemptOutcome.clean,
    nowUtc: _seeded,
  );
  await notes.savePracticeDetail(
    PracticeDetail(
      id: 'detail-1',
      exerciseAttemptId: 'att-1',
      text: 'Down-up felt even above 130 for the first time.',
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );
  await notes.saveSessionNote(
    SessionNote(
      id: 'note-1',
      sessionRunId: 'run-1',
      text: 'Short session, good one.',
      lifecycle: Lifecycle.initial(_seeded),
    ),
  );

  await DriftSettingsRepository(db).save(
    const AppSettings(
      themeId: 'prism_echo',
      sectionCompletionMode: SectionCompletionMode.autoAdvance,
      keepScreenOn: true,
    ),
  );
}

/// Asserts everything [_seedPractice] wrote is still there.
Future<void> _expectPracticeIntact(
  PracticeDatabase db, {
  required bool withCatalog,
}) async {
  final content = DriftContentRepository(db);
  final history = DriftHistoryRepository(db);
  final notes = DriftNotesRepository(db);

  final exercise = await content.findExercise('ex-picking');
  expect(exercise, isNotNull, reason: 'the exercise survived');
  expect(exercise!.name, 'Alternate Picking');
  expect(exercise.defaultBpm, 120);
  expect(exercise.targetBpm, 168);
  expect(exercise.defaultTuningLabel, 'Drop D');

  final routines = await content.listSessionTemplates();
  expect(routines, hasLength(1));
  expect(routines.single.description, 'The one I actually do');

  final sections = await content.listSections('tpl-daily');
  expect(sections, hasLength(1));
  expect(sections.single.plannedDuration, const Duration(minutes: 25));

  final slots = await content.listSlots('sec-technique');
  expect(slots, hasLength(1));
  expect(slots.single.bpmOverride, 132);
  expect(slots.single.tuningOverride, 'Standard');

  final runs = await history.listSessionRuns();
  expect(runs, hasLength(1));
  expect(runs.single.activeDuration, const Duration(minutes: 48));
  expect(runs.single.completionStatus, SessionCompletionStatus.completed);

  final sectionRuns = await history.listSectionRuns('run-1');
  expect(sectionRuns, hasLength(1));

  final attempts = await history.listAttemptsForRun('run-1');
  expect(attempts, hasLength(1));
  expect(attempts.single.bpmUsed, 132);
  expect(attempts.single.tuningSnapshot, 'Standard');

  final assessment = await notes.findAssessment('att-1');
  expect(assessment, isNotNull);
  expect(assessment!.outcome, AttemptOutcome.clean);

  expect((await notes.findPracticeDetail('att-1'))?.text,
      'Down-up felt even above 130 for the first time.');
  expect((await notes.findSessionNote('run-1'))?.text,
      'Short session, good one.');

  final settings = await DriftSettingsRepository(db).load();
  expect(settings.themeId, 'prism_echo');
  expect(settings.sectionCompletionMode, SectionCompletionMode.autoAdvance);
  expect(settings.keepScreenOn, isTrue);

  if (withCatalog) {
    final catalog = DriftCatalogRepository(db);
    expect(await catalog.topicsFor('ex-picking'),
        ['topic:picking:alternate-picking']);
    expect(
      (await catalog.tagsFor('ex-picking')).map((t) => t.displayName),
      ['Fusion'],
    );
    expect(sections.single.catalogCategoryId, 'category:picking');
  }
}

void main() {
  group('the upgrade chain', () {
    late Directory tempDir;
    late File file;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('practice_upgrade');
      file = File('${tempDir.path}/practice.sqlite');
    });

    tearDown(() async {
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    test('a pre-library database keeps a full day of practice', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await _seedPractice(seed, withCatalog: false);
      await downgradeToV1(seed);
      await seed.close();

      final upgraded = PracticeDatabase(NativeDatabase(file));
      expect(
        (await upgraded.customSelect('PRAGMA user_version;').getSingle())
            .read<int>('user_version'),
        8,
      );
      await _expectPracticeIntact(upgraded, withCatalog: false);

      // The new structure arrived empty rather than invented.
      expect(await DriftDnaRepository(upgraded).load(), isNull);
      expect(await DriftCatalogRepository(upgraded).topicsFor('ex-picking'),
          isEmpty);
      await upgraded.close();
    });

    test('a Stage 10.5 database keeps its catalog links too', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await _seedPractice(seed, withCatalog: true);
      await downgradeToV4(seed);
      await seed.close();

      final upgraded = PracticeDatabase(NativeDatabase(file));
      expect(
        (await upgraded.customSelect('PRAGMA user_version;').getSingle())
            .read<int>('user_version'),
        8,
      );
      await _expectPracticeIntact(upgraded, withCatalog: true);
      expect(await DriftDnaRepository(upgraded).load(), isNull);
      await upgraded.close();
    });

    test('a current database opens unchanged, with its DNA profile', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await _seedPractice(seed, withCatalog: true);
      await DriftDnaRepository(seed).save(
        GuitarDNAProfile(
          id: 'dna-1',
          createdAtUtc: _seeded,
          updatedAtUtc: _seeded,
          mission: Mission.solosTellStories,
          sessionDurationMinutes: 45,
          daysPerWeek: 5,
          experience: ExperienceProfile.plateaued,
          weakness: Weakness.timing,
          dreamSkill: DreamSkill.improvise,
          inspirations: const [
            InspirationSelection(
              inspirationId: 'inspiration:guthrie-govan',
              traitIds: ['trait:govan:phrasing'],
            ),
          ],
          styles: const [MusicalStyle.fusion],
        ),
      );
      await seed.close();

      final reopened = PracticeDatabase(NativeDatabase(file));
      await _expectPracticeIntact(reopened, withCatalog: true);

      final profile = await DriftDnaRepository(reopened).load();
      expect(profile, isNotNull);
      expect(profile!.mission, Mission.solosTellStories);
      expect(profile.inspirations.single.traitIds, ['trait:govan:phrasing']);
      await reopened.close();
    });

    test('a 0.2.1 profile keeps its answers and its routine', () async {
      final profile = GuitarDNAProfile(
        id: 'dna-1',
        createdAtUtc: _seeded,
        updatedAtUtc: _seeded,
        mission: Mission.solosTellStories,
        sessionDurationMinutes: 45,
        daysPerWeek: 5,
        experience: ExperienceProfile.plateaued,
        weakness: Weakness.timing,
        dreamSkill: DreamSkill.improvise,
        inspirations: const [
          InspirationSelection(
            inspirationId: 'inspiration:guthrie-govan',
            traitIds: ['trait:govan:phrasing'],
          ),
        ],
        styles: const [MusicalStyle.fusion],
      );
      final seed = PracticeDatabase(NativeDatabase(file));
      await _seedPractice(seed, withCatalog: true);
      await DriftDnaRepository(seed).save(profile);
      await downgradeToV6(seed);
      await seed.close();

      final upgraded = PracticeDatabase(NativeDatabase(file));
      await _expectPracticeIntact(upgraded, withCatalog: true);
      final loaded = (await DriftDnaRepository(upgraded).load())!;
      expect(loaded.guitar, isNull);
      expect(loaded.cleanSkills, isNull, reason: 'never asked');
      expect(loaded.backAfterBreak, isFalse);
      expect(loaded.practiceWay, isNull);

      String describe(GuitarDNAProfile p) => [
            for (final s in RoutineGenerator.generate(p).sections)
              '${s.name} ${s.minutes} ${s.topicIds}',
          ].join('\n');
      expect(describe(loaded), describe(profile));
      await upgraded.close();
    });

    test('upgrading twice is not a second migration', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await _seedPractice(seed, withCatalog: false);
      await downgradeToV1(seed);
      await seed.close();

      for (var open = 0; open < 3; open++) {
        final db = PracticeDatabase(NativeDatabase(file));
        await _expectPracticeIntact(db, withCatalog: false);
        await db.close();
      }
    });
  });

  group('data the app no longer understands', () {
    late PracticeDatabase db;

    setUp(() => db = newTestDatabase());
    tearDown(() => db.close());

    test('a section classified under a retired category still loads',
        () async {
      final content = DriftContentRepository(db);
      final routine = await content.saveSessionTemplate(testTemplate());
      await content.saveSection(
        SectionTemplate(
          id: 'sec-1',
          sessionTemplateId: routine.id,
          name: 'Something From Before',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
          catalogCategoryId: 'category:retired-someday',
          catalogTopicId: 'topic:retired-someday:gone',
          lifecycle: testLifecycle(),
        ),
      );

      final section = (await content.listSections(routine.id)).single;
      // The provenance is kept verbatim; the catalog simply has no entry.
      expect(section.catalogCategoryId, 'category:retired-someday');
      expect(PracticeCatalog.findCategory(section.catalogCategoryId), isNull);
      expect(PracticeCatalog.findTopic(section.catalogTopicId), isNull);
      expect(section.name, 'Something From Before',
          reason: 'the name is the section, not the classification');
    });

    test('an exercise linked to a retired topic is still an exercise',
        () async {
      final content = DriftContentRepository(db);
      final catalog = DriftCatalogRepository(db);
      final exercise = await content.saveExercise(testExercise());
      await catalog.setTopicsFor(exercise.id, ['topic:retired-someday:gone']);

      expect(await catalog.topicsFor(exercise.id),
          ['topic:retired-someday:gone']);
      expect(await content.findExercise(exercise.id), isNotNull);

      // And it is simply not relevant to any live category, rather than
      // crashing whatever asks.
      final recent = await DriftRecentExerciseQuery(db).recentExercises(
        categoryId: 'category:picking',
        limit: 3,
      );
      expect(recent.items.single.matchesCategory, isFalse);
    });

    test('a retired category asked about returns nothing, not an error',
        () async {
      await DriftContentRepository(db).saveExercise(testExercise());

      final recent = await DriftRecentExerciseQuery(db).recentExercises(
        categoryId: 'category:retired-someday',
        limit: 3,
      );
      expect(recent.items, hasLength(1));
      expect(recent.items.single.matchesCategory, isFalse);
    });

    test('unreadable enums everywhere take safe defaults', () async {
      await DriftSettingsRepository(db).save(const AppSettings());
      await db.customStatement(
        "UPDATE settings_rows SET section_completion_mode = 'nonsense', "
        "theme_id = 'no_such_theme', metronome_sound_pack_id = 'gone';",
      );

      final settings = await DriftSettingsRepository(db).load();
      expect(settings.sectionCompletionMode, SectionCompletionMode.manual,
          reason: 'never automation by accident');
      // Ids are resolved by their registries at the edge, not here, so they
      // are carried through verbatim for those to fall back on.
      expect(settings.themeId, 'no_such_theme');
      expect(settings.metronomeSoundPackId, 'gone');
    });
  });
}
