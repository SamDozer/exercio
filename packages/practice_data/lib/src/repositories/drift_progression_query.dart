import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Supplies the tempo/outcome projection that `evaluateProgression` consumes.
///
/// **Nothing about the streak is stored.** These queries LEFT JOIN attempts to
/// their active assessment; an attempt with no assessment reads as
/// [AttemptOutcome.unrated]. Rating an attempt later therefore changes the
/// evaluator's answer immediately, with no counter to keep in sync and no
/// recalculation job.
class DriftProgressionQuery implements ProgressionQuery {
  DriftProgressionQuery(this._db);

  final PracticeDatabase _db;

  static const _projection = '''
SELECT a.bpm_used AS bpm, COALESCE(s.outcome, 'unrated') AS outcome
FROM exercise_attempts a
LEFT JOIN attempt_assessments s
  ON s.exercise_attempt_id = a.id AND s.deleted_at_utc IS NULL
WHERE {filter}
ORDER BY a.started_at_utc ASC
LIMIT ?;
''';

  @override
  Future<List<AttemptRecord>> attemptsForSlot(
    String exerciseSlotId, {
    int limit = 50,
  }) =>
      _run(
        _projection.replaceFirst('{filter}', 'a.exercise_slot_id = ?'),
        [Variable.withString(exerciseSlotId), Variable.withInt(limit)],
      );

  @override
  Future<List<AttemptRecord>> attemptsForExercise(
    String exerciseId, {
    int limit = 50,
  }) =>
      _run(
        _projection.replaceFirst('{filter}', 'a.exercise_id = ?'),
        [Variable.withString(exerciseId), Variable.withInt(limit)],
      );

  Future<List<AttemptRecord>> _run(
    String sql,
    List<Variable<Object>> variables,
  ) async {
    final rows = await _db.customSelect(sql, variables: variables).get();
    return rows
        .map(
          (row) => AttemptRecord(
            bpmUsed: row.read<int?>('bpm'),
            outcome: outcomeFromName(row.read<String>('outcome')),
          ),
        )
        .toList();
  }
}
