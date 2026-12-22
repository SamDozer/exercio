import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;

  setUp(() async {
    db = newTestDatabase();
    final history = DriftHistoryRepository(db);
    for (var i = 0; i < 70; i++) {
      final at = testNow.add(Duration(days: i));
      await history.appendSessionRun(
        testRun(id: 'run-$i', startedAt: at),
        [testSectionRun(id: 'sr-$i', sessionRunId: 'run-$i')],
        [
          testAttempt(
            id: 'att-$i',
            sessionRunId: 'run-$i',
            sectionRunId: 'sr-$i',
            bpmUsed: 100 + i,
            startedAt: at,
          ),
        ],
      );
    }
  });
  tearDown(() => db.close());

  test('the card follows the newest attempts once history is long', () async {
    final summary =
        await DriftProgressQuery(db).summarise(exerciseSlotId: 'slot-1');

    expect(summary.currentBpm, 169);
    expect(summary.points.last.bpm, 169);
    expect(summary.points.first.at.isBefore(summary.points.last.at), isTrue);
  });

  test('the tempo recommendation follows them too', () async {
    final query = DriftProgressionQuery(db);

    for (final records in [
      await query.attemptsForSlot('slot-1'),
      await query.attemptsForExercise('ex-1'),
    ]) {
      expect(records.last, isA<AttemptRecord>());
      expect(records.last.bpmUsed, 169);
      expect(records.first.bpmUsed, 120, reason: 'the newest 50, oldest first');
    }
  });
}
