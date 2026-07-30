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

  group('completed session', () {
    CompletedSession bundle({
      List<AttemptAssessment> assessments = const [],
      List<PracticeDetail> details = const [],
    }) =>
        CompletedSession(
          run: testRun(),
          sectionRuns: [testSectionRun()],
          attempts: [testAttempt(id: 'att-1')],
          assessments: assessments,
          details: details,
        );

    test('writes machine history and initial ratings together', () async {
      await history.persistCompletedSession(
        bundle(
          assessments: [
            AttemptAssessment(
              id: 'as-1',
              exerciseAttemptId: 'att-1',
              outcome: AttemptOutcome.clean,
              lifecycle: testLifecycle(),
            ),
          ],
          details: [
            PracticeDetail(
              id: 'pd-1',
              exerciseAttemptId: 'att-1',
              text: 'Bars 9-16',
              lifecycle: testLifecycle(),
            ),
          ],
        ),
      );

      expect((await history.findSessionRun('run-1'))!.templateNameSnapshot,
          'Normal Practice');
      expect(await history.listSectionRuns('run-1'), hasLength(1));
      expect(await history.listAttemptsForRun('run-1'), hasLength(1));

      final notes = DriftNotesRepository(db);
      expect((await notes.findAssessment('att-1'))!.outcome,
          AttemptOutcome.clean);
      expect((await notes.findPracticeDetail('att-1'))!.text, 'Bars 9-16');
    });

    test('a failure part-way through leaves nothing behind', () async {
      // Two attempts sharing one id: the second insert violates the primary
      // key, so the whole completion must roll back.
      final broken = CompletedSession(
        run: testRun(),
        sectionRuns: [testSectionRun()],
        attempts: [testAttempt(id: 'dup'), testAttempt(id: 'dup')],
      );

      await expectLater(
        history.persistCompletedSession(broken),
        throwsA(anything),
      );

      // The alternative — history written, ratings missing — is exactly what
      // one transaction exists to prevent.
      expect(await history.findSessionRun('run-1'), isNull);
      expect(await history.listSectionRuns('run-1'), isEmpty);
      expect(await history.listAttemptsForRun('run-1'), isEmpty);
    });

    test('a session with no ratings is valid', () async {
      await history.persistCompletedSession(bundle());

      expect(await history.listAttemptsForRun('run-1'), hasLength(1));
      expect(
        await DriftNotesRepository(db).findAssessment('att-1'),
        isNull,
      );
    });

    test('ratings saved with the session are still editable afterwards',
        () async {
      await history.persistCompletedSession(
        bundle(
          assessments: [
            AttemptAssessment(
              id: 'as-1',
              exerciseAttemptId: 'att-1',
              outcome: AttemptOutcome.shaky,
              lifecycle: testLifecycle(),
            ),
          ],
        ),
      );

      final notes = DriftNotesRepository(db);
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );

      // The bundle is only the initial save; review still owns the edit.
      expect((await notes.findAssessment('att-1'))!.outcome,
          AttemptOutcome.clean);
    });
  });

  group('summaries', () {
    test('count sections and attempts in SQL, newest first', () async {
      await history.appendSessionRun(
        testRun(id: 'r1', startedAt: testNow),
        [testSectionRun(id: 's1', sessionRunId: 'r1')],
        [testAttempt(id: 'a1', sessionRunId: 'r1', sectionRunId: 's1')],
      );
      await history.appendSessionRun(
        testRun(id: 'r2', startedAt: testNow.add(const Duration(days: 1))),
        [
          testSectionRun(id: 's2', sessionRunId: 'r2'),
          testSectionRun(id: 's3', sessionRunId: 'r2', position: 1),
        ],
        const [],
      );

      final summaries = await history.listSessionSummaries();

      expect(summaries.map((s) => s.id), ['r2', 'r1']);
      expect(summaries.first.sectionCount, 2);
      expect(summaries.first.attemptCount, 0);
      expect(summaries.first.isSectionOnly, isTrue,
          reason: 'a section-only session is a first-class result');
      expect(summaries.last.sectionCount, 1);
      expect(summaries.last.attemptCount, 1);
    });

    test('carry the snapshot name, so history survives a rename', () async {
      await content.saveSessionTemplate(
        SessionTemplate(
          id: 'tpl-1',
          name: 'Renamed Later',
          lifecycle: testLifecycle(),
        ),
      );
      await history.appendSessionRun(testRun(), const [], const []);

      final summary = (await history.listSessionSummaries()).single;
      expect(summary.routineName, 'Normal Practice');
    });

    test('paginate', () async {
      for (var i = 0; i < 5; i++) {
        await history.appendSessionRun(
          testRun(id: 'r$i', startedAt: testNow.add(Duration(days: i))),
          const [],
          const [],
        );
      }

      final page = await history.listSessionSummaries(limit: 2, offset: 1);
      expect(page.map((s) => s.id), ['r3', 'r2']);
    });

    test('totals aggregate every session', () async {
      await history.appendSessionRun(
        testRun(id: 'r1'),
        [testSectionRun(id: 's1', sessionRunId: 'r1')],
        [testAttempt(id: 'a1', sessionRunId: 'r1', sectionRunId: 's1')],
      );
      await history.appendSessionRun(
        testRun(id: 'r2', startedAt: testNow.add(const Duration(days: 1))),
        const [],
        const [],
      );

      final totals = await history.totals();

      expect(totals.sessionCount, 2);
      expect(totals.attemptCount, 1);
      // 70 minutes each, from the fixture.
      expect(totals.activeDuration, const Duration(minutes: 140));
    });

    test('totals on an empty database are zero, not an error', () async {
      final totals = await history.totals();

      expect(totals.isEmpty, isTrue);
      expect(totals.activeDuration, Duration.zero);
    });
  });

  test('attempts for one slot exclude the same exercise elsewhere', () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(id: 'warm', exerciseSlotId: 'slot-warmup'),
      testAttempt(
        id: 'speed',
        exerciseSlotId: 'slot-speed',
        startedAt: testNow.add(const Duration(hours: 1)),
      ),
    ]);

    // Same exercise, two placements. Progression must not merge them.
    final warmUp = await history.listAttemptsForSlot('slot-warmup');
    final speed = await history.listAttemptsForSlot('slot-speed');

    expect(warmUp.map((a) => a.id), ['warm']);
    expect(speed.map((a) => a.id), ['speed']);
    expect(await history.listAttemptsForExercise('ex-1'), hasLength(2));
  });
}
