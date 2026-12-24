import 'package:drift/drift.dart' show Value;
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

ActiveSession _session({int bpm = 100}) => ActiveSession(
      sessionRunId: 'run-1',
      templateId: 'tpl-1',
      routineName: 'Normal Practice',
      startedAtUtc: testNow,
      savedAtUtc: testNow.add(const Duration(minutes: 34)),
      timezoneOffsetMinutes: 120,
      completionMode: SectionCompletionMode.manual,
      currentIndex: 0,
      autoAdvancePending: false,
      metronomeBpm: bpm,
      sections: const [
        ActiveSection(
          sectionRunId: 'sr-1',
          sectionTemplateId: 'sec-1',
          name: 'Technique',
          position: 0,
          plannedDuration: Duration(minutes: 30),
          activeDuration: Duration(minutes: 34),
          pausedDuration: Duration.zero,
          targetCueEmitted: true,
        ),
      ],
      attempts: [testAttempt()],
      outcomes: const {'att-1': AttemptOutcome.clean},
    );

void main() {
  late PracticeDatabase db;
  late DriftActiveSessionRepository active;
  late DriftHistoryRepository history;

  setUp(() {
    db = newTestDatabase();
    active = DriftActiveSessionRepository(db);
    history = DriftHistoryRepository(db);
  });
  tearDown(() => db.close());

  CompletedSession completed() => _session().toCompletedSession(
        endedAtUtc: testNow.add(const Duration(minutes: 34)),
        timezoneOffsetMinutes: 120,
        newId: () => 'as-1',
      );

  test('holds one session, the latest', () async {
    expect(await active.load(), isNull);
    await active.save(_session());
    await active.save(_session(bpm: 120));

    expect((await active.load())!.toJson(), _session(bpm: 120).toJson());
    expect(await db.select(db.activeSessions).get(), hasLength(1));
  });

  test('clearing removes it', () async {
    await active.save(_session());
    await active.clear();
    expect(await active.load(), isNull);
  });

  for (final (name, format, payload) in [
    ('text that is not JSON', 1, 'hello'),
    ('JSON that is not a session', 1, '[]'),
    ('a session with parts missing', 1, '{"runId": "run-1"}'),
    ('a format from the future', 2, '{}'),
  ]) {
    test('reports $name as unreadable', () async {
      await db.into(db.activeSessions).insert(
            ActiveSessionsCompanion.insert(
              id: const Value(1),
              savedAtUtc: 0,
              formatVersion: format,
              payload: payload,
            ),
          );
      await expectLater(active.load(), throwsFormatException);
    });
  }

  test('recording a session removes it from here', () async {
    await active.save(_session());
    await history.persistCompletedSession(completed());

    expect(await active.load(), isNull);
    expect(await history.listSessionRuns(), hasLength(1));
  });

  test('a session that could not be recorded stays', () async {
    await history.persistCompletedSession(completed());
    await active.save(_session());

    // The same run again: the write fails, so nothing may be lost.
    await expectLater(
      history.persistCompletedSession(completed()),
      throwsA(anything),
    );
    expect(await active.load(), isNotNull);
    expect(await history.listSessionRuns(), hasLength(1));
  });
}
