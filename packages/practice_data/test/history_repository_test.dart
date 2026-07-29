import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftHistoryRepository history;
  late DriftContentRepository content;

  setUp(() {
    db = newTestDatabase();
    history = DriftHistoryRepository(db);
    content = DriftContentRepository(db);
  });

  tearDown(() => db.close());

  test('a whole session is written and read back', () async {
    await history.appendSessionRun(
      testRun(),
      [testSectionRun()],
      [testAttempt()],
    );

    final run = (await history.findSessionRun('run-1'))!;
    final sections = await history.listSectionRuns('run-1');
    final attempts = await history.listAttemptsForRun('run-1');

    expect(run.templateNameSnapshot, 'Normal Practice');
    expect(run.activeDuration, const Duration(minutes: 70));
    expect(run.completionStatus, SessionCompletionStatus.completed);
    expect(sections.single.sectionNameSnapshot, 'Technique');
    expect(attempts.single.exerciseNameSnapshot, 'Alternate Picking');
  });

  test('an attempt preserves every required snapshot', () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(bpmUsed: 132, tuningSnapshot: 'Drop D'),
    ]);

    final attempt = (await history.listAttemptsForRun('run-1')).single;

    expect(attempt.exerciseNameSnapshot, 'Alternate Picking');
    expect(attempt.exerciseSlotId, 'slot-1', reason: 'progression context');
    expect(attempt.bpmUsed, 132);
    expect(attempt.tuningSnapshot, 'Drop D');
    expect(attempt.targetDuration, const Duration(minutes: 10));
    expect(attempt.overrun, const Duration(minutes: 2));
  });

  test('deleting the exercise leaves its attempts fully readable', () async {
    await content.saveExercise(testExercise());
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(),
    ]);

    await content.softDeleteExercise('ex-1', testNow);

    final attempt = (await history.listAttemptsForRun('run-1')).single;
    expect(attempt.exerciseNameSnapshot, 'Alternate Picking');
    expect(attempt.bpmUsed, 120);
    expect(await content.findExercise('ex-1'), isNull);
  });

  test('attempts for one exercise span every routine, oldest first', () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(id: 'a2', startedAt: testNow.add(const Duration(hours: 1))),
      testAttempt(id: 'a1'),
    ]);

    final attempts = await history.listAttemptsForExercise('ex-1');

    expect(attempts.map((a) => a.id), ['a1', 'a2']);
  });

  test('practice dates are distinct and newest first', () async {
    await history.appendSessionRun(
      testRun(id: 'r1', localDate: DateTime.utc(2026, 7, 27)),
      const [],
      const [],
    );
    await history.appendSessionRun(
      testRun(id: 'r2', localDate: DateTime.utc(2026, 7, 29)),
      const [],
      const [],
    );
    await history.appendSessionRun(
      testRun(id: 'r3', localDate: DateTime.utc(2026, 7, 29)),
      const [],
      const [],
    );

    final dates = await history.listPracticeDates();

    expect(dates, [DateTime.utc(2026, 7, 29), DateTime.utc(2026, 7, 27)]);
  });

  test('history exposes no way to mutate a recorded fact', () {
    // A compile-time guarantee rather than a runtime one: the interface has no
    // update or delete member. This test documents the intent.
    expect(history, isA<HistoryRepository>());
  });

  test('a run with no attempts is valid — simple mode leaves no attempts',
      () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], const []);

    expect(await history.listAttemptsForRun('run-1'), isEmpty);
    expect(await history.listSectionRuns('run-1'), hasLength(1));
  });
}
