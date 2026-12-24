import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Drift-backed append-only history.
///
/// There is no update and no delete: these are machine-recorded facts. A whole
/// session is written in one transaction so a crash cannot leave a run without
/// its sections.
class DriftHistoryRepository implements HistoryRepository {
  DriftHistoryRepository(this._db);

  final PracticeDatabase _db;

  @override
  Future<void> persistCompletedSession(CompletedSession session) async {
    // ONE transaction for the whole completion. Two reasons: every extra
    // statement is another commit on a path the user is waiting on, and a
    // process death between statements would leave attempts recorded with
    // their ratings missing.
    await _db.transaction(() async {
      await _insertRun(session.run);
      for (final sectionRun in session.sectionRuns) {
        await _insertSectionRun(sectionRun);
      }
      for (final attempt in session.attempts) {
        await _insertAttempt(attempt);
      }
      for (final assessment in session.assessments) {
        await _db.into(_db.attemptAssessments).insert(
              AttemptAssessmentsCompanion.insert(
                id: assessment.id,
                exerciseAttemptId: assessment.exerciseAttemptId,
                outcome: assessment.outcome.name,
                createdAtUtc: toStoredTime(assessment.lifecycle.createdAtUtc),
                updatedAtUtc: toStoredTime(assessment.lifecycle.updatedAtUtc),
                fatigueRating: Value(assessment.fatigueRating),
                qualityScore: Value(assessment.qualityScore),
              ),
            );
      }
      for (final detail in session.details) {
        await _db.into(_db.practiceDetails).insert(
              PracticeDetailsCompanion.insert(
                id: detail.id,
                exerciseAttemptId: detail.exerciseAttemptId,
                body: detail.text,
                createdAtUtc: toStoredTime(detail.lifecycle.createdAtUtc),
                updatedAtUtc: toStoredTime(detail.lifecycle.updatedAtUtc),
              ),
            );
      }
      // In the same transaction, so a session is never both recorded and
      // offered back as unfinished.
      await _db.delete(_db.activeSessions).go();
    });
  }

  @override
  Future<void> appendSessionRun(
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
  ) async {
    await _db.transaction(() async {
      await _insertRun(run);
      for (final section in sections) {
        await _insertSectionRun(section);
      }
      for (final attempt in attempts) {
        await _insertAttempt(attempt);
      }
    });
  }

  Future<void> _insertRun(SessionRun run) =>
      _db.into(_db.sessionRuns).insert(
            SessionRunsCompanion.insert(
              id: run.id,
              templateId: Value(run.templateId),
              templateNameSnapshot: run.templateNameSnapshot,
              startedAtUtc: toStoredTime(run.startedAtUtc),
              endedAtUtc: toStoredTime(run.endedAtUtc),
              practiceLocalDate: toDayKey(run.practiceLocalDate),
              timezoneOffsetMinutes: run.timezoneOffsetMinutes,
              plannedDurationUs: toStoredDuration(run.plannedDuration),
              activeDurationUs: toStoredDuration(run.activeDuration),
              pausedDurationUs: toStoredDuration(run.pausedDuration),
              completionStatus: run.completionStatus.name,
            ),
          );

  Future<void> _insertSectionRun(SectionRun section) =>
      _db.into(_db.sectionRuns).insert(
            SectionRunsCompanion.insert(
              id: section.id,
              sessionRunId: section.sessionRunId,
              sectionTemplateId: Value(section.sectionTemplateId),
              sectionNameSnapshot: section.sectionNameSnapshot,
              position: section.position,
              plannedDurationUs: toStoredDuration(section.plannedDuration),
              activeDurationUs: toStoredDuration(section.activeDuration),
              pausedDurationUs: toStoredDuration(section.pausedDuration),
              status: section.status.name,
            ),
          );

  Future<void> _insertAttempt(ExerciseAttempt attempt) =>
      _db.into(_db.exerciseAttempts).insert(
            ExerciseAttemptsCompanion.insert(
              id: attempt.id,
              sessionRunId: attempt.sessionRunId,
              sectionRunId: attempt.sectionRunId,
              exerciseId: Value(attempt.exerciseId),
              exerciseSlotId: Value(attempt.exerciseSlotId),
              exerciseNameSnapshot: attempt.exerciseNameSnapshot,
              targetDurationUs: Value(
                attempt.targetDuration == null
                    ? null
                    : toStoredDuration(attempt.targetDuration!),
              ),
              activeDurationUs: toStoredDuration(attempt.activeDuration),
              pausedDurationUs: toStoredDuration(attempt.pausedDuration),
              bpmUsed: Value(attempt.bpmUsed),
              targetBpm: Value(attempt.targetBpm),
              tuningSnapshot: Value(attempt.tuningSnapshot),
              startedAtUtc: toStoredTime(attempt.startedAtUtc),
              endedAtUtc: toStoredTime(attempt.endedAtUtc),
            ),
          );

  @override
  Future<List<SessionRun>> listSessionRuns({
    int limit = 50,
    int offset = 0,
  }) async {
    final rows = await (_db.select(_db.sessionRuns)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAtUtc)])
          ..limit(limit, offset: offset))
        .get();
    return rows.map(_toRun).toList();
  }

  @override
  Future<SessionRun?> findSessionRun(String id) async {
    final row = await (_db.select(_db.sessionRuns)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toRun(row);
  }

  @override
  Future<List<SectionRun>> listSectionRuns(String sessionRunId) async {
    final rows = await (_db.select(_db.sectionRuns)
          ..where((t) => t.sessionRunId.equals(sessionRunId))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
    return rows.map(_toSectionRun).toList();
  }

  @override
  Future<List<ExerciseAttempt>> listAttemptsForRun(String sessionRunId) async {
    final rows = await (_db.select(_db.exerciseAttempts)
          ..where((t) => t.sessionRunId.equals(sessionRunId))
          ..orderBy([(t) => OrderingTerm.asc(t.startedAtUtc)]))
        .get();
    return rows.map(_toAttempt).toList();
  }

  @override
  Future<List<ExerciseAttempt>> listAttemptsForExercise(
    String exerciseId,
  ) async {
    final rows = await (_db.select(_db.exerciseAttempts)
          ..where((t) => t.exerciseId.equals(exerciseId))
          ..orderBy([(t) => OrderingTerm.asc(t.startedAtUtc)]))
        .get();
    return rows.map(_toAttempt).toList();
  }

  @override
  Future<List<DateTime>> listPracticeDates({int limit = 400}) async {
    // Distinct day keys only: streaks and calendars never need whole runs.
    final rows = await _db
        .customSelect(
          'SELECT DISTINCT practice_local_date AS d FROM session_runs '
          'ORDER BY d DESC LIMIT ?;',
          variables: [Variable.withInt(limit)],
        )
        .get();
    return rows.map((row) => fromDayKey(row.read<int>('d'))).toList();
  }


  @override
  Future<List<SessionRunSummary>> listSessionSummaries({
    int limit = 50,
    int offset = 0,
  }) async {
    // Counts come from correlated subqueries, so listing sessions never loads
    // section or attempt rows. Both subqueries hit an index on the run id.
    final rows = await _db.customSelect(
      '''
SELECT r.*,
  (SELECT COUNT(*) FROM section_runs s WHERE s.session_run_id = r.id)
    AS section_count,
  (SELECT COUNT(*) FROM exercise_attempts a WHERE a.session_run_id = r.id)
    AS attempt_count
FROM session_runs r
ORDER BY r.started_at_utc DESC
LIMIT ? OFFSET ?;
''',
      variables: [Variable.withInt(limit), Variable.withInt(offset)],
      readsFrom: {_db.sessionRuns, _db.sectionRuns, _db.exerciseAttempts},
    ).get();

    return rows.map((row) {
      return SessionRunSummary(
        run: SessionRun(
          id: row.read<String>('id'),
          templateId: row.read<String?>('template_id'),
          templateNameSnapshot: row.read<String>('template_name_snapshot'),
          startedAtUtc: fromStoredTime(row.read<int>('started_at_utc')),
          endedAtUtc: fromStoredTime(row.read<int>('ended_at_utc')),
          practiceLocalDate: fromDayKey(row.read<int>('practice_local_date')),
          timezoneOffsetMinutes: row.read<int>('timezone_offset_minutes'),
          plannedDuration:
              fromStoredDuration(row.read<int>('planned_duration_us')),
          activeDuration:
              fromStoredDuration(row.read<int>('active_duration_us')),
          pausedDuration:
              fromStoredDuration(row.read<int>('paused_duration_us')),
          completionStatus:
              sessionStatusFromName(row.read<String>('completion_status')),
        ),
        sectionCount: row.read<int>('section_count'),
        attemptCount: row.read<int>('attempt_count'),
      );
    }).toList();
  }

  @override
  Future<PracticeTotals> totals() async {
    final row = await _db.customSelect(
      '''
SELECT
  (SELECT COUNT(*) FROM session_runs) AS session_count,
  (SELECT COUNT(*) FROM exercise_attempts) AS attempt_count,
  (SELECT COALESCE(SUM(active_duration_us), 0) FROM session_runs)
    AS active_us;
''',
      readsFrom: {_db.sessionRuns, _db.exerciseAttempts},
    ).getSingle();

    return PracticeTotals(
      sessionCount: row.read<int>('session_count'),
      attemptCount: row.read<int>('attempt_count'),
      activeDuration: fromStoredDuration(row.read<int>('active_us')),
    );
  }

  @override
  Future<List<ExerciseAttempt>> listAttemptsForSlot(
    String exerciseSlotId,
  ) async {
    final rows = await (_db.select(_db.exerciseAttempts)
          ..where((t) => t.exerciseSlotId.equals(exerciseSlotId))
          ..orderBy([(t) => OrderingTerm.asc(t.startedAtUtc)]))
        .get();
    return rows.map(_toAttempt).toList();
  }

  SessionRun _toRun(SessionRunRow row) => SessionRun(
        id: row.id,
        templateId: row.templateId,
        templateNameSnapshot: row.templateNameSnapshot,
        startedAtUtc: fromStoredTime(row.startedAtUtc),
        endedAtUtc: fromStoredTime(row.endedAtUtc),
        practiceLocalDate: fromDayKey(row.practiceLocalDate),
        timezoneOffsetMinutes: row.timezoneOffsetMinutes,
        plannedDuration: fromStoredDuration(row.plannedDurationUs),
        activeDuration: fromStoredDuration(row.activeDurationUs),
        pausedDuration: fromStoredDuration(row.pausedDurationUs),
        completionStatus: sessionStatusFromName(row.completionStatus),
      );

  SectionRun _toSectionRun(SectionRunRow row) => SectionRun(
        id: row.id,
        sessionRunId: row.sessionRunId,
        sectionTemplateId: row.sectionTemplateId,
        sectionNameSnapshot: row.sectionNameSnapshot,
        position: row.position,
        plannedDuration: fromStoredDuration(row.plannedDurationUs),
        activeDuration: fromStoredDuration(row.activeDurationUs),
        pausedDuration: fromStoredDuration(row.pausedDurationUs),
        status: sectionStatusFromName(row.status),
      );

  ExerciseAttempt _toAttempt(ExerciseAttemptRow row) => ExerciseAttempt(
        id: row.id,
        sessionRunId: row.sessionRunId,
        sectionRunId: row.sectionRunId,
        exerciseId: row.exerciseId,
        exerciseSlotId: row.exerciseSlotId,
        exerciseNameSnapshot: row.exerciseNameSnapshot,
        targetDuration: row.targetDurationUs == null
            ? null
            : fromStoredDuration(row.targetDurationUs!),
        activeDuration: fromStoredDuration(row.activeDurationUs),
        pausedDuration: fromStoredDuration(row.pausedDurationUs),
        bpmUsed: row.bpmUsed,
        targetBpm: row.targetBpm,
        tuningSnapshot: row.tuningSnapshot,
        startedAtUtc: fromStoredTime(row.startedAtUtc),
        endedAtUtc: fromStoredTime(row.endedAtUtc),
      );
}
