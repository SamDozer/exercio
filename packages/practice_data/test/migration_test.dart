import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

/// A future schema version, used only to prove the migration mechanism.
///
/// Real version 2 will replace this when there is something to migrate. What
/// matters here is that an upgrade runs, adds structure, and **leaves existing
/// rows untouched** — schema changes must never be resolved by deleting a
/// user's database.
class _V2Database extends PracticeDatabase {
  _V2Database(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await customStatement(
              'ALTER TABLE exercises ADD COLUMN migration_probe TEXT;',
            );
          }
          await createPartialIndexes();
        },
      );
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

    test('reports schema version 1', () async {
      final row =
          await db.customSelect('PRAGMA user_version;').getSingle();
      expect(row.read<int>('user_version'), 1);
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

    test('upgrading v1 to v2 preserves existing data and adds structure',
        () async {
      // 1. A real v1 database on disk, with a row in it.
      final v1 = PracticeDatabase(NativeDatabase(file));
      final content = DriftContentRepository(v1);
      await content.saveExercise(
        testExercise(name: 'Alternate Picking', defaultBpm: 120),
      );
      await content.saveSessionTemplate(testTemplate());
      // Settings are the one row a user notices immediately if it resets.
      await DriftSettingsRepository(v1).save(
        const AppSettings(
          themeId: 'prism_echo',
          sectionCompletionMode: SectionCompletionMode.autoAdvance,
          keepScreenOn: false,
        ),
      );
      expect((await v1.customSelect('PRAGMA user_version;').getSingle())
          .read<int>('user_version'), 1);
      await v1.close();

      // 2. Reopen the same file with a newer schema version.
      final v2 = _V2Database(NativeDatabase(file));
      final version =
          await v2.customSelect('PRAGMA user_version;').getSingle();
      expect(version.read<int>('user_version'), 2, reason: 'upgrade ran');

      // 3. The pre-existing rows survived untouched.
      final exercise = await DriftContentRepository(v2).findExercise('ex-1');
      expect(exercise, isNotNull);
      expect(exercise!.name, 'Alternate Picking');

      final settings = await DriftSettingsRepository(v2).load();
      expect(settings.themeId, 'prism_echo');
      expect(settings.sectionCompletionMode, SectionCompletionMode.autoAdvance);
      expect(settings.keepScreenOn, isFalse);
      expect(exercise.defaultBpm, 120);

      final templates =
          await DriftContentRepository(v2).listSessionTemplates();
      expect(templates, hasLength(1));

      // 4. The new structure is present.
      final columns =
          await v2.customSelect("PRAGMA table_info('exercises');").get();
      expect(
        columns.map((c) => c.read<String>('name')),
        contains('migration_probe'),
      );

      await v2.close();
    });

    test('the database file is never deleted by an upgrade', () async {
      final v1 = PracticeDatabase(NativeDatabase(file));
      await DriftContentRepository(v1).saveExercise(testExercise());
      await v1.close();

      final sizeBefore = await file.length();
      expect(sizeBefore, greaterThan(0));

      final v2 = _V2Database(NativeDatabase(file));
      await v2.customSelect('SELECT 1;').get();
      await v2.close();

      expect(await file.exists(), isTrue);
      final rows = await () async {
        final reopened = _V2Database(NativeDatabase(file));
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
