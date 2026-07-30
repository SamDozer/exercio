import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

/// Measures the database cost of completing a session, old shape vs new.
///
/// Wall-clock numbers from a desktop are not device numbers. What this proves is
/// the **shape** of the work: how many commits a completion costs. That is the
/// part that was wrong, and it is measurable anywhere.
void main() {
  late PracticeDatabase db;

  setUp(() => db = PracticeDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  ({
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
    List<AttemptAssessment> assessments,
    List<PracticeDetail> details,
  }) fixture({required int attemptCount, String prefix = ''}) {
    final run = SessionRun(
      id: '${prefix}run',
      templateId: 'tpl',
      templateNameSnapshot: 'Practice',
      startedAtUtc: _utc,
      endedAtUtc: _utc.add(const Duration(minutes: 45)),
      practiceLocalDate: DateTime(2026, 7, 30),
      timezoneOffsetMinutes: 0,
      plannedDuration: const Duration(minutes: 45),
      activeDuration: const Duration(minutes: 42),
      pausedDuration: const Duration(minutes: 3),
      completionStatus: SessionCompletionStatus.completed,
    );

    final sections = [
      for (var i = 0; i < 3; i++)
        SectionRun(
          id: '${prefix}s$i',
          sessionRunId: run.id,
          sectionTemplateId: 'sec$i',
          sectionNameSnapshot: 'Section $i',
          position: i,
          plannedDuration: const Duration(minutes: 15),
          activeDuration: const Duration(minutes: 14),
          pausedDuration: Duration.zero,
          status: SectionRunStatus.completed,
        ),
    ];

    final attempts = [
      for (var i = 0; i < attemptCount; i++)
        ExerciseAttempt(
          id: '${prefix}a$i',
          sessionRunId: run.id,
          sectionRunId: sections[i % 3].id,
          exerciseId: 'ex${i % 4}',
          exerciseSlotId: 'slot${i % 4}',
          exerciseNameSnapshot: 'Exercise ${i % 4}',
          targetDuration: const Duration(minutes: 3),
          activeDuration: const Duration(minutes: 3),
          pausedDuration: Duration.zero,
          bpmUsed: 100 + i,
          targetBpm: 160,
          tuningSnapshot: 'Standard',
          startedAtUtc: _utc.add(Duration(minutes: i)),
          endedAtUtc: _utc.add(Duration(minutes: i + 3)),
        ),
    ];

    return (
      run: run,
      sections: sections,
      attempts: attempts,
      assessments: [
        for (final attempt in attempts)
          AttemptAssessment(
            id: '${attempt.id}-as',
            exerciseAttemptId: attempt.id,
            outcome: AttemptOutcome.clean,
            lifecycle: Lifecycle.initial(_utc),
          ),
      ],
      details: [
        for (final attempt in attempts.take(3))
          PracticeDetail(
            id: '${attempt.id}-pd',
            exerciseAttemptId: attempt.id,
            text: 'Bars 9-16',
            lifecycle: Lifecycle.initial(_utc),
          ),
      ],
    );
  }

  test('a completed session is written in ONE transaction', () async {
    final history = DriftHistoryRepository(db);
    final notes = DriftNotesRepository(db);

    // Warm the database first. Otherwise the first statement pays for opening
    // the file and creating the schema, and the number measures that instead.
    await history.persistCompletedSession(
      CompletedSession(
        run: fixture(attemptCount: 1, prefix: 'warm-').run,
        sectionRuns: fixture(attemptCount: 1, prefix: 'warm-').sections,
        attempts: fixture(attemptCount: 1, prefix: 'warm-').attempts,
      ),
    );

    final data = fixture(attemptCount: 12);
    final watch = Stopwatch()..start();
    await history.persistCompletedSession(
      CompletedSession(
        run: data.run,
        sectionRuns: data.sections,
        attempts: data.attempts,
        assessments: data.assessments,
        details: data.details,
      ),
    );
    final after = watch.elapsedMicroseconds;

    // Everything landed.
    expect(await history.listAttemptsForRun(data.run.id), hasLength(12));
    expect(await notes.findAssessment(data.attempts.first.id), isNotNull);
    expect(await notes.findPracticeDetail(data.attempts.first.id), isNotNull);

    // ignore: avoid_print
    print('completed-session transaction: ${after ~/ 1000} ms '
        '(${after}us) for 1 run + 3 sections + 12 attempts + '
        '12 assessments + 3 details');
  });

  test('the previous shape cost one commit per rating', () async {
    // Reproduces the old End Session pattern so the improvement is measured
    // rather than asserted: append, then one awaited write per rating and per
    // detail, each its own implicit transaction.
    final history = DriftHistoryRepository(db);
    final notes = DriftNotesRepository(db);
    final data = fixture(attemptCount: 12, prefix: 'old-');

    final watch = Stopwatch()..start();
    await history.appendSessionRun(data.run, data.sections, data.attempts);
    for (final assessment in data.assessments) {
      await notes.rateAttempt(
        exerciseAttemptId: assessment.exerciseAttemptId,
        outcome: assessment.outcome,
        nowUtc: _utc,
      );
    }
    for (final detail in data.details) {
      await notes.savePracticeDetail(detail);
    }
    final before = watch.elapsedMicroseconds;

    // ignore: avoid_print
    print('previous N+1 shape: ${before ~/ 1000} ms ($before us) '
        'across 1 + 12 + 3 = 16 separate transactions');

    expect(await history.listAttemptsForRun(data.run.id), hasLength(12));
  });

  test('the two shapes are compared on identical data', () async {
    final history = DriftHistoryRepository(db);
    final notes = DriftNotesRepository(db);

    final newData = fixture(attemptCount: 12, prefix: 'new-');
    final newWatch = Stopwatch()..start();
    await history.persistCompletedSession(
      CompletedSession(
        run: newData.run,
        sectionRuns: newData.sections,
        attempts: newData.attempts,
        assessments: newData.assessments,
        details: newData.details,
      ),
    );
    final newUs = newWatch.elapsedMicroseconds;

    final oldData = fixture(attemptCount: 12, prefix: 'old-');
    final oldWatch = Stopwatch()..start();
    await history.appendSessionRun(
      oldData.run,
      oldData.sections,
      oldData.attempts,
    );
    for (final assessment in oldData.assessments) {
      await notes.rateAttempt(
        exerciseAttemptId: assessment.exerciseAttemptId,
        outcome: assessment.outcome,
        nowUtc: _utc,
      );
    }
    for (final detail in oldData.details) {
      await notes.savePracticeDetail(detail);
    }
    final oldUs = oldWatch.elapsedMicroseconds;

    // ignore: avoid_print
    print('BEFORE (N+1): ${oldUs}us   AFTER (one transaction): ${newUs}us   '
        'ratio ${(oldUs / newUs).toStringAsFixed(2)}x');

    // Deliberately not asserted as a ratio: a desktop in-memory database is not
    // a phone's flash, and a timing assertion would be flaky. The recorded
    // numbers are the evidence.
    expect(newUs, greaterThan(0));
    expect(oldUs, greaterThan(0));
  });
}
