import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/old_schemas.dart';
import 'support/test_database.dart';

/// Copies the database files before every statement and every commit.
///
/// Each copy is what a dead battery at that moment would leave on the phone.
class _PowerCuts extends QueryInterceptor {
  _PowerCuts(this.live, this.copies);

  final Directory live;
  final Directory copies;
  int taken = 0;

  void _snap() {
    final target = Directory('${copies.path}/${taken++}')..createSync();
    for (final file in live.listSync().whereType<File>()) {
      file.copySync('${target.path}/${file.uri.pathSegments.last}');
    }
  }

  /// drift hands migrations an executor of their own, so the cuts have to be
  /// applied to that one as well.
  @override
  Future<bool> ensureOpen(QueryExecutor executor, QueryExecutorUser user) =>
      executor.ensureOpen(_CutUser(user, this));

  @override
  Future<void> runCustom(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    _snap();
    return executor.runCustom(statement, args);
  }

  @override
  Future<void> commitTransaction(TransactionExecutor inner) {
    _snap();
    return inner.send();
  }
}

class _CutUser implements QueryExecutorUser {
  _CutUser(this.inner, this.cuts);

  final QueryExecutorUser inner;
  final _PowerCuts cuts;

  @override
  int get schemaVersion => inner.schemaVersion;

  @override
  Future<void> beforeOpen(QueryExecutor executor, OpeningDetails details) =>
      inner.beforeOpen(executor.interceptWith(cuts), details);
}

void main() {
  late Directory root;
  late Directory live;
  late Directory copies;
  late File file;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('power_cut');
    live = await Directory('${root.path}/live').create();
    copies = await Directory('${root.path}/copies').create();
    file = File('${live.path}/practice.sqlite');
  });

  tearDown(() => root.delete(recursive: true));

  Future<int> versionOf(PracticeDatabase db) async =>
      (await db.customSelect('PRAGMA user_version;').getSingle())
          .read<int>('user_version');

  /// Opens the live database with a power cut before every statement.
  Future<int> openWithPowerCuts() async {
    final cuts = _PowerCuts(live, copies);
    final db = PracticeDatabase(NativeDatabase(file).interceptWith(cuts));
    await db.customSelect('SELECT 1;').get();
    await db.close();
    return cuts.taken;
  }

  Future<void> seedPractice(PracticeDatabase db) async {
    final content = DriftContentRepository(db);
    await content.saveExercise(testExercise(defaultBpm: 120));
    await content.saveSessionTemplate(testTemplate());
    await content.saveSection(testSection());
    await content.saveSlot(testSlot());
    await DriftHistoryRepository(db)
        .appendSessionRun(testRun(), [testSectionRun()], [testAttempt()]);
  }

  Future<void> expectEveryCopyOpens(
    int count, {
    required bool withPractice,
  }) async {
    for (var i = 0; i < count; i++) {
      final db = PracticeDatabase(
        NativeDatabase(File('${copies.path}/$i/practice.sqlite')),
      );
      expect(await versionOf(db), 8, reason: 'power cut $i');
      if (withPractice) {
        final content = DriftContentRepository(db);
        final history = DriftHistoryRepository(db);
        expect((await content.findExercise('ex-1'))?.defaultBpm, 120,
            reason: 'power cut $i');
        expect(await content.listSlots('sec-1'), hasLength(1));
        expect(await history.listSessionRuns(), hasLength(1));
        expect(await history.listAttemptsForRun('run-1'), hasLength(1));
      }
      await db.close();
    }
  }

  test('a first launch survives a power cut at every statement', () async {
    final count = await openWithPowerCuts();
    expect(count, greaterThan(20), reason: 'the cuts must cover the creation');
    await expectEveryCopyOpens(count, withPractice: false);
  });

  for (final (from, downgrade) in [
    (1, downgradeToV1),
    (4, downgradeToV4),
    (5, downgradeToV5),
    (6, downgradeToV6),
    (7, downgradeToV7),
  ]) {
    test('an upgrade from version $from survives a power cut at every '
        'statement', () async {
      final seed = PracticeDatabase(NativeDatabase(file));
      await seedPractice(seed);
      await downgrade(seed);
      await seed.close();

      final count = await openWithPowerCuts();
      expect(count, greaterThan(2), reason: 'the cuts must cover the upgrade');
      await expectEveryCopyOpens(count, withPractice: true);
    });
  }

  test('data from a newer app is refused and left alone', () async {
    final seed = PracticeDatabase(NativeDatabase(file));
    await seedPractice(seed);
    await seed.customStatement('PRAGMA user_version = 9;');
    await seed.close();
    final before = await file.readAsBytes();

    final db = PracticeDatabase(NativeDatabase(file));
    await expectLater(
      db.customSelect('SELECT 1;').get(),
      throwsA(isA<NewerDatabaseException>()),
    );
    await db.close();

    expect(await file.readAsBytes(), before);
  });
}
