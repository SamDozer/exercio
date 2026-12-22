import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Derived practice statistics, computed from history on demand.
///
/// **Nothing here is stored.** Current BPM, the streak and the progress series
/// are all recomputed from attempts and their ratings, which is the only way
/// editing an old rating can change them — and it must.
///
/// One query per summary rather than one per figure: drawing an exercise card
/// must not fan out into three round-trips.
class DriftProgressQuery {
  DriftProgressQuery(this._db);

  final PracticeDatabase _db;

  /// Everything an exercise card needs, for one slot or one exercise.
  ///
  /// A slot context is slot-specific: the same exercise in a warm-up slot and a
  /// speed slot are different goals with different current tempos.
  Future<ExerciseProgressSummary> summarise({
    String? exerciseSlotId,
    String? exerciseId,
    TempoProgressionPolicy? policy,
    int limit = 60,
  }) async {
    if (exerciseSlotId == null && exerciseId == null) {
      return ExerciseProgressSummary.empty;
    }

    // Attempts joined to their ACTIVE assessment in one statement. A separate
    // rating lookup per attempt is the N+1 this exists to avoid.
    final where = exerciseSlotId != null
        ? 'a.exercise_slot_id = ?'
        : 'a.exercise_id = ?';
    final rows = await _db.customSelect(
      '''
SELECT at, bpm, outcome FROM (
  SELECT a.started_at_utc AS at, a.bpm_used AS bpm, s.outcome AS outcome
  FROM exercise_attempts a
  LEFT JOIN attempt_assessments s
    ON s.exercise_attempt_id = a.id AND s.deleted_at_utc IS NULL
  WHERE $where
  -- Newest first so the limit keeps recent attempts. Limiting an ascending
  -- query kept the OLDEST ones, which froze the card for good.
  ORDER BY a.started_at_utc DESC
  LIMIT ?
) ORDER BY at ASC;
''',
      variables: [
        Variable.withString(exerciseSlotId ?? exerciseId!),
        Variable.withInt(limit),
      ],
      readsFrom: {_db.exerciseAttempts, _db.attemptAssessments},
    ).get();

    final records = <AttemptRecord>[];
    final points = <ProgressPoint>[];

    for (final row in rows) {
      final outcomeName = row.read<String?>('outcome');
      final outcome = outcomeName == null
          // No assessment IS unrated — the absence is the answer.
          ? AttemptOutcome.unrated
          : outcomeFromName(outcomeName);
      final bpm = row.read<int?>('bpm');

      records.add(AttemptRecord(outcome: outcome, bpmUsed: bpm));
      if (bpm != null) {
        points.add(
          ProgressPoint(
            at: fromStoredTime(row.read<int>('at')),
            bpm: bpm,
            outcome: outcome,
          ),
        );
      }
    }

    // The SAME evaluator progression uses, so the streak on a card and the
    // streak driving a recommendation can never disagree.
    final state = policy == null
        ? null
        : evaluateProgression(policy: policy, historyOldestFirst: records);

    return ExerciseProgressSummary(
      points: points,
      cleanStreak: state?.consecutiveClean ?? _trailingCleanStreak(records),
      // With a policy, the recommendation. Without one, the last tempo that
      // was actually played — there is nothing else honest to show.
      currentBpm: state?.recommendedNextBpm ??
          (points.isEmpty ? null : points.last.bpm),
      targetBpm: policy?.targetBpm,
    );
  }

  /// Consecutive clean attempts at the end of history, at one tempo.
  ///
  /// Used only when no progression policy exists. Mirrors the evaluator's rule:
  /// the walk stops at anything that is not clean, including unrated.
  int _trailingCleanStreak(List<AttemptRecord> records) {
    if (records.isEmpty) return 0;
    final tempo = records.last.bpmUsed;

    var streak = 0;
    for (final record in records.reversed) {
      if (record.outcome != AttemptOutcome.clean) break;
      if (record.bpmUsed != tempo) break;
      streak++;
    }
    return streak;
  }
}
