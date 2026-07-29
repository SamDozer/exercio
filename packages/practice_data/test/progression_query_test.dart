import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

const _policy = TempoProgressionPolicy(
  startBpm: 90,
  targetBpm: 140,
  incrementBpm: 5,
  cleanAttemptsRequired: 3,
);

void main() {
  late PracticeDatabase db;
  late DriftHistoryRepository history;
  late DriftNotesRepository notes;
  late DriftProgressionQuery query;

  setUp(() {
    db = newTestDatabase();
    history = DriftHistoryRepository(db);
    notes = DriftNotesRepository(db);
    query = DriftProgressionQuery(db);
  });

  tearDown(() => db.close());

  /// Three separate attempts — three Start Focus/Finish Focus cycles, which is
  /// exactly what "3 clean attempts" means.
  Future<void> seedThreeAttempts({int bpm = 90}) async {
    await history.appendSessionRun(
      testRun(),
      [testSectionRun()],
      [
        testAttempt(id: 'a1', bpmUsed: bpm, startedAt: testNow),
        testAttempt(
          id: 'a2',
          bpmUsed: bpm,
          startedAt: testNow.add(const Duration(minutes: 20)),
        ),
        testAttempt(
          id: 'a3',
          bpmUsed: bpm,
          startedAt: testNow.add(const Duration(minutes: 40)),
        ),
      ],
    );
  }

  test('unrated attempts surface as unrated, not as missing rows', () async {
    await seedThreeAttempts();

    final records = await query.attemptsForSlot('slot-1');

    expect(records, hasLength(3));
    expect(
      records.every((r) => r.outcome == AttemptOutcome.unrated),
      isTrue,
    );
  });

  test('records come back oldest first, as the evaluator expects', () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(id: 'a2', bpmUsed: 100, startedAt: testNow.add(const Duration(hours: 1))),
      testAttempt(id: 'a1', bpmUsed: 90, startedAt: testNow),
    ]);

    final records = await query.attemptsForSlot('slot-1');

    expect(records.map((r) => r.bpmUsed), [90, 100]);
  });

  test('unrated attempts block progression', () async {
    await seedThreeAttempts();

    final state = evaluateProgression(
      policy: _policy,
      historyOldestFirst: await query.attemptsForSlot('slot-1'),
    )!;

    expect(state.consecutiveClean, 0);
    expect(state.readyToAdvance, isFalse);
    expect(state.recommendedNextBpm, 90);
  });

  test('rating three attempts clean recommends the next tempo end to end',
      () async {
    await seedThreeAttempts();

    for (final id in ['a1', 'a2', 'a3']) {
      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );
    }

    final state = evaluateProgression(
      policy: _policy,
      historyOldestFirst: await query.attemptsForSlot('slot-1'),
    )!;

    expect(state.consecutiveClean, 3);
    expect(state.readyToAdvance, isTrue);
    expect(state.recommendedNextBpm, 95);
  });

  test('un-rating one attempt immediately withdraws the recommendation',
      () async {
    await seedThreeAttempts();
    for (final id in ['a1', 'a2', 'a3']) {
      await notes.rateAttempt(
        exerciseAttemptId: id,
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );
    }

    await notes.rateAttempt(
      exerciseAttemptId: 'a3',
      outcome: AttemptOutcome.unrated,
      nowUtc: testNow,
    );

    final state = evaluateProgression(
      policy: _policy,
      historyOldestFirst: await query.attemptsForSlot('slot-1'),
    )!;

    expect(
      state.readyToAdvance,
      isFalse,
      reason: 'the streak is derived, so it reflects the change immediately',
    );
  });

  test('a shaky attempt resets the streak', () async {
    await seedThreeAttempts();
    await notes.rateAttempt(
      exerciseAttemptId: 'a1',
      outcome: AttemptOutcome.clean,
      nowUtc: testNow,
    );
    await notes.rateAttempt(
      exerciseAttemptId: 'a2',
      outcome: AttemptOutcome.clean,
      nowUtc: testNow,
    );
    await notes.rateAttempt(
      exerciseAttemptId: 'a3',
      outcome: AttemptOutcome.shaky,
      nowUtc: testNow,
    );

    final state = evaluateProgression(
      policy: _policy,
      historyOldestFirst: await query.attemptsForSlot('slot-1'),
    )!;

    expect(state.consecutiveClean, 0);
  });

  test('slot context and exercise context are queried independently', () async {
    await history.appendSessionRun(testRun(), [testSectionRun()], [
      testAttempt(id: 'warm', exerciseSlotId: 'slot-warmup', bpmUsed: 80),
      testAttempt(
        id: 'speed',
        exerciseSlotId: 'slot-speed',
        bpmUsed: 130,
        startedAt: testNow.add(const Duration(minutes: 10)),
      ),
    ]);

    final warmUp = await query.attemptsForSlot('slot-warmup');
    final speed = await query.attemptsForSlot('slot-speed');
    final everywhere = await query.attemptsForExercise('ex-1');

    expect(warmUp.map((r) => r.bpmUsed), [80]);
    expect(speed.map((r) => r.bpmUsed), [130]);
    expect(everywhere.map((r) => r.bpmUsed), [80, 130]);
  });

  test('nothing about the streak is stored — no counter column exists',
      () async {
    final columns = await db
        .customSelect("PRAGMA table_info('exercise_attempts');")
        .get();
    final names = columns.map((c) => c.read<String>('name')).toList();

    expect(names, isNot(contains('consecutive_clean')));
    expect(names, isNot(contains('current_bpm')));
    expect(names, isNot(contains('streak')));
  });
}
