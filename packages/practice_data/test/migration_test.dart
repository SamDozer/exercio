import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

/// A future schema version, used only to prove the migration mechanism still
/// works for versions beyond the current one.
class _V6Database extends PracticeDatabase {
  _V6Database(super.e);

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(settingsRows, settingsRows.metronomeBpm);
          }
          if (from < 3) {
            await m.addColumn(settingsRows, settingsRows.metronomeSoundPackId);
          }
          if (from < 4) {
            await m.createTable(practiceTags);
            await m.createTable(exerciseTags);
            await m.createTable(exerciseTopics);
            await m.addColumn(exercises, exercises.difficulty);
            await m.addColumn(exercises, exercises.videoUrl);
            await m.addColumn(exercises, exercises.videoLabel);
            await m.addColumn(
              sectionTemplates,
              sectionTemplates.catalogCategoryId,
            );
            await m.addColumn(
              sectionTemplates,
              sectionTemplates.catalogTopicId,
            );
            await m.addColumn(
              attemptAssessments,
              attemptAssessments.fatigueRating,
            );
            await m.addColumn(
              attemptAssessments,
              attemptAssessments.qualityScore,
            );
            await m.addColumn(settingsRows, settingsRows.practiceFields);
          }
          if (from < 5) {
            await m.createTable(guitarDnaProfiles);
            await m.createTable(profileInspirations);
            await m.createTable(profileInspirationTraits);
            await m.createTable(profileStyles);
          }
          if (from < 6) {
            await customStatement(
              'ALTER TABLE exercises ADD COLUMN migration_probe TEXT;',
            );
          }
          await createPartialIndexes();
        },
      );
}

/// Rewrites an open database into the shape schema v1 actually had.
///
/// The v1 `settings_rows` had no `metronome_bpm`, and drift's `createAll` uses
/// today's table definitions — so a genuine upgrade test has to remove the
/// column by hand rather than trust a subclass to omit it.
Future<void> _downgradeToV1(PracticeDatabase db) async {
  await db.customStatement('DROP TABLE settings_rows;');
  await db.customStatement(
    'CREATE TABLE settings_rows ('
    'id INTEGER NOT NULL, '
    'section_completion_mode TEXT NOT NULL, '
    'theme_id TEXT NOT NULL, '
    'keep_screen_on INTEGER NOT NULL, '
    'PRIMARY KEY (id));',
  );
  // Everything schema v2..v5 added to EXISTING tables has to go too, or the
  // upgrade would try to add a column that is already there.
  for (final drop in [
    'ALTER TABLE exercises DROP COLUMN difficulty;',
    'ALTER TABLE exercises DROP COLUMN video_url;',
    'ALTER TABLE exercises DROP COLUMN video_label;',
    'ALTER TABLE section_templates DROP COLUMN catalog_category_id;',
    'ALTER TABLE section_templates DROP COLUMN catalog_topic_id;',
    'ALTER TABLE attempt_assessments DROP COLUMN fatigue_rating;',
    'ALTER TABLE attempt_assessments DROP COLUMN quality_score;',
    'DROP TABLE IF EXISTS exercise_topics;',
    'DROP TABLE IF EXISTS exercise_tags;',
    'DROP TABLE IF EXISTS practice_tags;',
    'DROP TABLE IF EXISTS profile_styles;',
    'DROP TABLE IF EXISTS profile_inspiration_traits;',
    'DROP TABLE IF EXISTS profile_inspirations;',
    'DROP TABLE IF EXISTS guitar_dna_profiles;',
  ]) {
    await db.customStatement(drop);
  }

  await db.customStatement('PRAGMA user_version = 1;');
}

void main() {
  group('schema v1', () {
    late PracticeDatabase db;

    setUp(() => db = newTestDatabase());
    tearDown(() => db.close());

    test('creates every expected table', () async {
      final rows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type='table' "
            "AND name NOT LIKE 'sqlite_%' ORDER BY name;",
          )
          .get();
      final tables = rows.map((r) => r.read<String>('name')).toList();

      expect(tables, containsAll(<String>[
        'attempt_assessments',
        'exercise_attempts',
        'exercise_slots',
        'exercises',
        'observations',
        'practice_details',
        'section_runs',
        'section_templates',
        'session_notes',
        'session_runs',
        'session_templates',
        'settings_rows',
      ]));
    });

    test('creates the progression query indexes', () async {
      final rows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type='index' ORDER BY name;",
          )
          .get();
      final indexes = rows.map((r) => r.read<String>('name')).toList();

      expect(indexes, containsAll(<String>[
        'idx_attempts_exercise_time',
        'idx_attempts_slot_time',
        'idx_session_runs_date',
        'idx_observations_exercise',
      ]));
    });

    test('creates the partial unique indexes that plain drift cannot', () async {
      final rows = await db
          .customSelect(
            "SELECT name, sql FROM sqlite_master WHERE type='index' "
            "AND name IN ('idx_practice_details_one_active', "
            "'idx_assessments_one_active');",
          )
          .get();

      expect(rows, hasLength(2));
      for (final row in rows) {
        expect(row.read<String>('sql'), contains('deleted_at_utc IS NULL'));
      }
    });

    test('reports the current schema version', () async {
      final row =
          await db.customSelect('PRAGMA user_version;').getSingle();
      expect(row.read<int>('user_version'), 5);
    });

    test('a fresh install gets the metronome defaults', () async {
      final settings = await DriftSettingsRepository(db).load();
      expect(settings.metronomeBpm, MetronomeBpm.defaultBpm);
      expect(settings.metronomeSoundPackId, 'studio_click');
      expect(settings.fields, PracticeFields.defaults);
    });
  });

  group('migration', () {
    late Directory tempDir;
    late File file;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('practice_migration');
      file = File('${tempDir.path}/practice.sqlite');
    });

    tearDown(() async {
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    test('upgrading a real v1 database adds every later column and keeps '
        'every existing setting', () async {
      // 1. A real database on disk, rewritten into the shape v1 actually had.
      final seed = PracticeDatabase(NativeDatabase(file));
      final content = DriftContentRepository(seed);
      await content.saveExercise(
        testExercise(name: 'Alternate Picking', defaultBpm: 120),
      );
      await content.saveSessionTemplate(testTemplate());
      await _downgradeToV1(seed);
      // A v1-shaped settings row: every column except the new one.
      await seed.customStatement(
        "INSERT INTO settings_rows "
        "(id, section_completion_mode, theme_id, keep_screen_on) "
        "VALUES (1, 'autoAdvance', 'prism_echo', 0);",
      );
      expect((await seed.customSelect('PRAGMA user_version;').getSingle())
          .read<int>('user_version'), 1);
      await seed.close();

      // 2. Reopen with the current schema. onUpgrade must run.
      final v2 = PracticeDatabase(NativeDatabase(file));
      final version =
          await v2.customSelect('PRAGMA user_version;').getSingle();
      expect(version.read<int>('user_version'), 5, reason: 'upgrade ran');

      // 3. Every pre-existing setting survived, and the new one defaulted.
      final settings = await DriftSettingsRepository(v2).load();
      expect(settings.themeId, 'prism_echo');
      expect(settings.sectionCompletionMode, SectionCompletionMode.autoAdvance);
      expect(settings.keepScreenOn, isFalse);
      expect(settings.metronomeBpm, MetronomeBpm.defaultBpm,
          reason: 'an upgraded install adopts the default tempo');
      expect(settings.metronomeSoundPackId, 'studio_click',
          reason: 'and the default metronome voice');
      expect(settings.fields, PracticeFields.defaults,
          reason: 'and the shipped practice-field visibility');

      // 4. And nothing else was touched.
      final exercise = await DriftContentRepository(v2).findExercise('ex-1');
      expect(exercise, isNotNull);
      expect(exercise!.name, 'Alternate Picking');
      expect(exercise.defaultBpm, 120);

      final templates =
          await DriftContentRepository(v2).listSessionTemplates();
      expect(templates, hasLength(1));

      // 5. The new structure is present, added rather than recreated.
      final columns =
          await v2.customSelect("PRAGMA table_info('settings_rows');").get();
      expect(
        columns.map((c) => c.read<String>('name')),
        containsAll(<String>[
          'metronome_bpm',
          'metronome_sound_pack_id',
          'practice_fields',
        ]),
      );

      // The practice library's own tables exist, and the columns it adds to
      // existing tables are present and null for pre-existing rows.
      final tables = await v2
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type='table';",
          )
          .get();
      expect(
        tables.map((t) => t.read<String>('name')),
        containsAll(<String>[
          'practice_tags',
          'exercise_tags',
          'exercise_topics',
        ]),
      );

      expect(exercise.difficulty, isNull,
          reason: 'nothing is invented for practice that predates the field');
      expect(exercise.videoUrl, isNull);
      expect(await DriftCatalogRepository(v2).tagsFor('ex-1'), isEmpty);
      expect(await DriftCatalogRepository(v2).topicsFor('ex-1'), isEmpty);

      // Guitar DNA arrived as new tables only, and an existing player has no
      // profile — they are never assumed to have answered anything.
      expect(
        tables.map((t) => t.read<String>('name')),
        containsAll(<String>[
          'guitar_dna_profiles',
          'profile_inspirations',
          'profile_inspiration_traits',
          'profile_styles',
        ]),
      );
      expect(await DriftDnaRepository(v2).load(), isNull);

      await v2.close();
    });

    test('an upgraded install can answer Guitar DNA afterwards', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await DriftContentRepository(seed).saveExercise(testExercise());
      await _downgradeToV1(seed);
      await seed.close();

      final upgraded = PracticeDatabase(NativeDatabase(file));
      final dna = DriftDnaRepository(upgraded);
      expect(await dna.load(), isNull, reason: 'nothing invented on upgrade');

      await dna.save(
        GuitarDNAProfile(
          id: 'dna-1',
          createdAtUtc: testNow,
          updatedAtUtc: testNow,
          mission: Mission.ridiculousGroove,
          sessionDurationMinutes: 30,
          daysPerWeek: 3,
          experience: ExperienceProfile.plateaued,
          weakness: Weakness.timing,
          dreamSkill: DreamSkill.playByFeel,
          inspirations: const [
            InspirationSelection(inspirationId: 'inspiration:plini'),
          ],
          styles: const [MusicalStyle.funk],
        ),
      );

      final loaded = await dna.load();
      expect(loaded, isNotNull);
      expect(loaded!.mission, Mission.ridiculousGroove);
      expect(await DriftContentRepository(upgraded).findExercise('ex-1'),
          isNotNull, reason: 'the old practice is still there');

      await upgraded.close();
    });

    test('the database file is never deleted by an upgrade', () async {
      final v1 = PracticeDatabase(NativeDatabase(file));
      await DriftContentRepository(v1).saveExercise(testExercise());
      await v1.close();

      final sizeBefore = await file.length();
      expect(sizeBefore, greaterThan(0));

      final v2 = _V6Database(NativeDatabase(file));
      await v2.customSelect('SELECT 1;').get();
      await v2.close();

      expect(await file.exists(), isTrue);
      final rows = await () async {
        final reopened = _V6Database(NativeDatabase(file));
        final result = await reopened
            .customSelect('SELECT COUNT(*) AS c FROM exercises;')
            .getSingle();
        await reopened.close();
        return result.read<int>('c');
      }();
      expect(rows, 1, reason: 'data survived, nothing was recreated');
    });
  });
}
