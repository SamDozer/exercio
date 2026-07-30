import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Drift-backed user-authored text and judgement.
///
/// Everything here is editable and soft-deletable, and none of it alters the
/// machine-recorded rows it hangs off.
class DriftNotesRepository implements NotesRepository {
  DriftNotesRepository(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final PracticeDatabase _db;
  final Uuid _uuid;

  String _newId() => _uuid.v4();

  Lifecycle _lifecycle(int created, int updated, int? deleted, int revision) =>
      Lifecycle(
        createdAtUtc: fromStoredTime(created),
        updatedAtUtc: fromStoredTime(updated),
        deletedAtUtc: deleted == null ? null : fromStoredTime(deleted),
        revision: revision,
      );

  // --- session notes -------------------------------------------------------

  @override
  Future<SessionNote?> findSessionNote(String sessionRunId) async {
    final row = await (_db.select(_db.sessionNotes)
          ..where((t) =>
              t.sessionRunId.equals(sessionRunId) & t.deletedAtUtc.isNull()))
        .getSingleOrNull();
    return row == null
        ? null
        : SessionNote(
            id: row.id,
            sessionRunId: row.sessionRunId,
            text: row.body,
            lifecycle: _lifecycle(
              row.createdAtUtc,
              row.updatedAtUtc,
              row.deletedAtUtc,
              row.revision,
            ),
          );
  }

  @override
  Future<SessionNote> saveSessionNote(SessionNote note) async {
    final id = note.id.isEmpty ? _newId() : note.id;
    await _db.into(_db.sessionNotes).insertOnConflictUpdate(
          SessionNotesCompanion.insert(
            id: id,
            sessionRunId: note.sessionRunId,
            body: note.text,
            createdAtUtc: toStoredTime(note.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(note.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              note.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(note.lifecycle.deletedAtUtc!),
            ),
            revision: Value(note.lifecycle.revision),
          ),
        );
    return (await findSessionNote(note.sessionRunId))!;
  }

  @override
  Future<void> softDeleteSessionNote(String id, DateTime nowUtc) =>
      (_db.update(_db.sessionNotes)..where((t) => t.id.equals(id))).write(
        SessionNotesCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  // --- practice details ----------------------------------------------------

  @override
  Future<PracticeDetail?> findPracticeDetail(String exerciseAttemptId) async {
    final row = await (_db.select(_db.practiceDetails)
          ..where((t) =>
              t.exerciseAttemptId.equals(exerciseAttemptId) &
              t.deletedAtUtc.isNull()))
        .getSingleOrNull();
    return row == null
        ? null
        : PracticeDetail(
            id: row.id,
            exerciseAttemptId: row.exerciseAttemptId,
            text: row.body,
            lifecycle: _lifecycle(
              row.createdAtUtc,
              row.updatedAtUtc,
              row.deletedAtUtc,
              row.revision,
            ),
          );
  }

  @override
  Future<PracticeDetail> savePracticeDetail(PracticeDetail detail) async {
    final id = detail.id.isEmpty ? _newId() : detail.id;
    await _db.into(_db.practiceDetails).insertOnConflictUpdate(
          PracticeDetailsCompanion.insert(
            id: id,
            exerciseAttemptId: detail.exerciseAttemptId,
            body: detail.text,
            createdAtUtc: toStoredTime(detail.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(detail.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              detail.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(detail.lifecycle.deletedAtUtc!),
            ),
            revision: Value(detail.lifecycle.revision),
          ),
        );
    return (await findPracticeDetail(detail.exerciseAttemptId))!;
  }

  @override
  Future<void> softDeletePracticeDetail(String id, DateTime nowUtc) =>
      (_db.update(_db.practiceDetails)..where((t) => t.id.equals(id))).write(
        PracticeDetailsCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  // --- assessments ---------------------------------------------------------

  @override
  Future<AttemptAssessment?> findAssessment(String exerciseAttemptId) async {
    final row = await _activeAssessmentRow(exerciseAttemptId);
    return row == null
        ? null
        : AttemptAssessment(
            id: row.id,
            exerciseAttemptId: row.exerciseAttemptId,
            outcome: outcomeFromName(row.outcome),
            fatigueRating: row.fatigueRating,
            qualityScore: row.qualityScore,
            lifecycle: _lifecycle(
              row.createdAtUtc,
              row.updatedAtUtc,
              row.deletedAtUtc,
              row.revision,
            ),
          );
  }

  Future<AttemptAssessmentRow?> _activeAssessmentRow(String attemptId) =>
      (_db.select(_db.attemptAssessments)
            ..where((t) =>
                t.exerciseAttemptId.equals(attemptId) &
                t.deletedAtUtc.isNull()))
          .getSingleOrNull();

  @override
  Future<void> rateAttempt({
    required String exerciseAttemptId,
    required AttemptOutcome outcome,
    required DateTime nowUtc,
    int? fatigueRating,
    int? qualityScore,
    bool clearRatings = false,
  }) async {
    if (!AttemptAssessment.isValidRating(fatigueRating)) {
      throw ArgumentError.value(
        fatigueRating,
        'fatigueRating',
        'Fatigue must be null or 1..5',
      );
    }
    if (!AttemptAssessment.isValidRating(qualityScore)) {
      throw ArgumentError.value(
        qualityScore,
        'qualityScore',
        'Quality must be null or 1..5',
      );
    }

    await _db.transaction(() async {
      final existing = await _activeAssessmentRow(exerciseAttemptId);

      // Absence of an assessment IS `unrated`, so un-rating soft-deletes
      // rather than storing an explicit unrated row.
      if (outcome == AttemptOutcome.unrated) {
        if (existing != null) {
          await (_db.update(_db.attemptAssessments)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            AttemptAssessmentsCompanion(
              deletedAtUtc: Value(toStoredTime(nowUtc)),
              updatedAtUtc: Value(toStoredTime(nowUtc)),
              revision: Value(existing.revision + 1),
            ),
          );
        }
        return;
      }

      if (existing == null) {
        await _db.into(_db.attemptAssessments).insert(
              AttemptAssessmentsCompanion.insert(
                id: _newId(),
                exerciseAttemptId: exerciseAttemptId,
                outcome: outcome.name,
                createdAtUtc: toStoredTime(nowUtc),
                updatedAtUtc: toStoredTime(nowUtc),
                fatigueRating: Value(fatigueRating),
                qualityScore: Value(qualityScore),
              ),
            );
        return;
      }

      await (_db.update(_db.attemptAssessments)
            ..where((t) => t.id.equals(existing.id)))
          .write(
        AttemptAssessmentsCompanion(
          outcome: Value(outcome.name),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
          revision: Value(existing.revision + 1),
          // Absent means "unchanged", not "erase": re-rating an outcome must
          // not throw away a quality score recorded a moment earlier.
          fatigueRating: clearRatings
              ? const Value(null)
              : (fatigueRating == null
                  ? const Value.absent()
                  : Value(fatigueRating)),
          qualityScore: clearRatings
              ? const Value(null)
              : (qualityScore == null
                  ? const Value.absent()
                  : Value(qualityScore)),
        ),
      );
    });
  }

  // --- observations --------------------------------------------------------

  @override
  Future<List<Observation>> listObservationsForExercise(
    String exerciseId,
  ) async {
    final rows = await (_db.select(_db.observations)
          ..where((t) => t.exerciseId.equals(exerciseId) & t.deletedAtUtc.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.practiceLocalDate)]))
        .get();
    return rows.map(_toObservation).toList();
  }

  @override
  Future<List<Observation>> listObservationsForRun(String sessionRunId) async {
    final rows = await (_db.select(_db.observations)
          ..where((t) =>
              t.sessionRunId.equals(sessionRunId) & t.deletedAtUtc.isNull()))
        .get();
    return rows.map(_toObservation).toList();
  }

  @override
  Future<Observation> saveObservation(Observation observation) async {
    final id = observation.id.isEmpty ? _newId() : observation.id;
    await _db.into(_db.observations).insertOnConflictUpdate(
          ObservationsCompanion.insert(
            id: id,
            sessionRunId: observation.sessionRunId,
            exerciseId: Value(observation.exerciseId),
            exerciseAttemptId: Value(observation.exerciseAttemptId),
            exerciseNameSnapshot: observation.exerciseNameSnapshot,
            body: observation.text,
            bpmAtTime: Value(observation.bpmAtTime),
            practiceLocalDate: toDayKey(observation.practiceLocalDate),
            createdAtUtc: toStoredTime(observation.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(observation.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              observation.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(observation.lifecycle.deletedAtUtc!),
            ),
            revision: Value(observation.lifecycle.revision),
          ),
        );
    final saved =
        await (_db.select(_db.observations)..where((t) => t.id.equals(id)))
            .getSingle();
    return _toObservation(saved);
  }

  @override
  Future<void> softDeleteObservation(String id, DateTime nowUtc) =>
      (_db.update(_db.observations)..where((t) => t.id.equals(id))).write(
        ObservationsCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  Observation _toObservation(ObservationRow row) => Observation(
        id: row.id,
        sessionRunId: row.sessionRunId,
        exerciseId: row.exerciseId,
        exerciseAttemptId: row.exerciseAttemptId,
        exerciseNameSnapshot: row.exerciseNameSnapshot,
        text: row.body,
        bpmAtTime: row.bpmAtTime,
        practiceLocalDate: fromDayKey(row.practiceLocalDate),
        lifecycle: _lifecycle(
          row.createdAtUtc,
          row.updatedAtUtc,
          row.deletedAtUtc,
          row.revision,
        ),
      );
}
