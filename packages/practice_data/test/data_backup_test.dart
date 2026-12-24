import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

/// Writes at least one row to every table, so a round trip proves them all.
Future<void> _fill(PracticeDatabase db) async {
  final content = DriftContentRepository(db);
  final notes = DriftNotesRepository(db);
  final catalog = DriftCatalogRepository(db);

  await content.saveExercise(testExercise(defaultBpm: 120));
  await content.saveSessionTemplate(testTemplate(name: 'Mine — "quoted" ♪'));
  await content.saveSection(testSection());
  await content.saveSlot(testSlot(tuningOverride: "Drop D'"));
  await catalog.setTopicsFor('ex-1', ['topic:picking:alternate-picking']);
  await catalog.setTagsFor('ex-1', ['Fusion']);
  await DriftHistoryRepository(db)
      .appendSessionRun(testRun(), [testSectionRun()], [testAttempt()]);
  await notes.rateAttempt(
    exerciseAttemptId: 'att-1',
    outcome: AttemptOutcome.clean,
    nowUtc: testNow,
  );
  await notes.savePracticeDetail(
    PracticeDetail(
      id: 'd-1',
      exerciseAttemptId: 'att-1',
      text: 'Even at 130.',
      lifecycle: testLifecycle(),
    ),
  );
  await notes.saveSessionNote(
    SessionNote(
      id: 'n-1',
      sessionRunId: 'run-1',
      text: 'Good one.',
      lifecycle: testLifecycle(),
    ),
  );
  await notes.saveObservation(
    Observation(
      id: 'o-1',
      sessionRunId: 'run-1',
      exerciseId: 'ex-1',
      exerciseNameSnapshot: 'Alternate Picking',
      practiceLocalDate: DateTime.utc(2026, 7, 29),
      text: 'Wrist relaxed.',
      lifecycle: testLifecycle(),
    ),
  );
  await DriftSettingsRepository(db).save(
    const AppSettings(themeId: 'prism_echo', keepScreenOn: true),
  );
  await DriftDnaRepository(db).save(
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
        InspirationSelection(
          inspirationId: 'inspiration:plini',
          traitIds: ['trait:plini:odd-meters'],
        ),
      ],
      styles: const [MusicalStyle.funk],
      guitar: GuitarType.acoustic,
      cleanSkills: const [CleanSkill.oneScale],
      currentSong: 'Little Wing',
      stretchesBother: true,
    ),
  );
}

Future<Map<String, Object?>> _tables(DriftDataBackup backup) async {
  final json = jsonDecode(
    await backup.exportJson(nowUtc: testNow, appVersion: 'test'),
  ) as Map<String, Object?>;
  return json['tables']! as Map<String, Object?>;
}

void main() {
  late PracticeDatabase db;
  late DriftDataBackup backup;

  setUp(() async {
    db = newTestDatabase();
    backup = DriftDataBackup(db);
    await _fill(db);
  });
  tearDown(() => db.close());

  Future<String> export() =>
      backup.exportJson(nowUtc: testNow, appVersion: '0.2.0');

  Future<void> expectRefused(String source, String message) async {
    final before = await _tables(backup);
    await expectLater(
      backup.importJson(source),
      throwsA(
        isA<BackupException>()
            .having((e) => e.message, 'message', contains(message)),
      ),
    );
    expect(await _tables(backup), before, reason: 'nothing may change');
  }

  test('every table survives a move to another phone', () async {
    final before = await _tables(backup);
    for (final entry in before.entries) {
      expect(entry.value, isNotEmpty, reason: '${entry.key} is not covered');
    }

    final other = newTestDatabase();
    addTearDown(other.close);
    final otherBackup = DriftDataBackup(other);
    await otherBackup.importJson(await export());

    expect(await _tables(otherBackup), before);
    expect((await DriftSettingsRepository(other).load()).themeId, 'prism_echo');
  });

  test('importing replaces what was there instead of merging', () async {
    final saved = await export();
    await DriftContentRepository(db)
        .saveSessionTemplate(testTemplate(id: 'tpl-2', name: 'Later'));

    await backup.importJson(saved);

    expect(await DriftContentRepository(db).listSessionTemplates(),
        hasLength(1));
  });

  test('deleting everything empties every table', () async {
    await backup.deleteEverything();

    for (final entry in (await _tables(backup)).entries) {
      expect(entry.value, isEmpty, reason: entry.key);
    }
  });

  group('a session in progress', () {
    Future<int> rows() async =>
        (await db.select(db.activeSessions).get()).length;

    setUp(() => db.into(db.activeSessions).insert(
          ActiveSessionsCompanion.insert(
            id: const Value(1),
            savedAtUtc: 0,
            formatVersion: 1,
            payload: '{}',
          ),
        ));

    test('is not part of a backup', () async {
      expect(await _tables(backup), isNot(contains('active_session')));
    });

    test('goes when a backup replaces everything', () async {
      await backup.importJson(await export());
      expect(await rows(), 0);
    });

    test('goes when everything is deleted', () async {
      await backup.deleteEverything();
      expect(await rows(), 0);
    });
  });

  test('a backup from version 0.3.0, before languages, still imports',
      () async {
    final json = jsonDecode(await export()) as Map<String, Object?>;
    json['schemaVersion'] = 7;
    final tables = json['tables']! as Map<String, Object?>;
    for (final row in tables['settings_rows']! as List) {
      expect((row as Map).containsKey('language'), isTrue);
      row.remove('language');
    }
    await backup.importJson(jsonEncode(json));
    expect((await DriftSettingsRepository(db).load()).language, isNull);
  });

  test('a backup from version 0.2.1, before the new questions, still imports',
      () async {
    final json = jsonDecode(await export()) as Map<String, Object?>;
    json['schemaVersion'] = 6;
    final tables = json['tables']! as Map<String, Object?>;
    for (final row in tables['guitar_dna_profiles']! as List) {
      for (final column in [
        'guitar', 'played_with', 'clean_skills', 'problem', 'coming_up',
        'current_song', 'back_after_break', 'stretches_bother',
        'practice_way', //
      ]) {
        expect((row as Map).containsKey(column), isTrue, reason: column);
        row.remove(column);
      }
    }
    await backup.importJson(jsonEncode(json));

    final profile = (await DriftDnaRepository(db).load())!;
    expect(profile.mission, Mission.ridiculousGroove);
    expect(profile.guitar, isNull);
    expect(profile.cleanSkills, isNull);
  });

  test('a backup from version 0.2 still imports', () async {
    final json = jsonDecode(await export()) as Map<String, Object?>;
    json['schemaVersion'] = 5;
    await backup.importJson(jsonEncode(json));
    expect(await DriftHistoryRepository(db).listSessionRuns(), hasLength(1));
  });

  group('a bad file changes nothing', () {
    test('not JSON', () => expectRefused('hello', "isn't an Exercio backup"));

    test('some other JSON',
        () => expectRefused('{"a": 1}', "isn't an Exercio backup"));

    test('from a newer app', () async {
      final json = jsonDecode(await export()) as Map<String, Object?>;
      json['schemaVersion'] = db.schemaVersion + 1;
      await expectRefused(jsonEncode(json), 'newer version');
    });

    test('with its history cut out', () async {
      final json = jsonDecode(await export()) as Map<String, Object?>;
      (json['tables']! as Map).remove('session_runs');
      await expectRefused(jsonEncode(json), 'damaged');
    });

    test('with a column name that carries SQL', () async {
      final json = jsonDecode(await export()) as Map<String, Object?>;
      final rows = (json['tables']! as Map)['exercises'] as List;
      (rows.first as Map)['id") VALUES (1); DROP TABLE exercises; --'] = 1;
      await expectRefused(jsonEncode(json), 'damaged');
    });

    test('with a value of the wrong type', () async {
      final json = jsonDecode(await export()) as Map<String, Object?>;
      final rows = (json['tables']! as Map)['session_runs'] as List;
      (rows.first as Map)['started_at_utc'] = 'yesterday';
      await expectRefused(jsonEncode(json), 'damaged');
    });

    test('that fails partway through writing', () async {
      final json = jsonDecode(await export()) as Map<String, Object?>;
      final rows = (json['tables']! as Map)['exercise_tags'] as List;
      (rows.first as Map)['exercise_id'] = 'no-such-exercise';
      await expectRefused(jsonEncode(json), 'damaged');
    });
  });
}
