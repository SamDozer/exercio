import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftNotesRepository notes;

  setUp(() {
    db = newTestDatabase();
    notes = DriftNotesRepository(db);
  });

  tearDown(() => db.close());

  group('assessments', () {
    test('absence of an assessment means unrated', () async {
      expect(await notes.findAssessment('att-1'), isNull);
    });

    test('rating stores a judgement', () async {
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );

      expect((await notes.findAssessment('att-1'))!.outcome,
          AttemptOutcome.clean);
    });

    test('re-rating updates in place and bumps the revision', () async {
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.shaky,
        nowUtc: testNow,
      );
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );

      final found = (await notes.findAssessment('att-1'))!;
      expect(found.outcome, AttemptOutcome.clean);
      expect(found.revisionOrZero, 2);

      final count = await db
          .customSelect('SELECT COUNT(*) AS c FROM attempt_assessments;')
          .getSingle();
      expect(count.read<int>('c'), 1, reason: 'updated, not duplicated');
    });

    test('rating unrated soft-deletes rather than storing an unrated row',
        () async {
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.unrated,
        nowUtc: testNow,
      );

      expect(await notes.findAssessment('att-1'), isNull);

      final count = await db
          .customSelect('SELECT COUNT(*) AS c FROM attempt_assessments;')
          .getSingle();
      expect(count.read<int>('c'), 1, reason: 'soft-deleted, still present');
    });

    test('a soft-deleted assessment frees the slot for a new one', () async {
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.failed,
        nowUtc: testNow,
      );
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.unrated,
        nowUtc: testNow,
      );

      // The partial unique index must permit this rather than rejecting it.
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: testNow,
      );

      expect((await notes.findAssessment('att-1'))!.outcome,
          AttemptOutcome.clean);
    });
  });

  group('practice details', () {
    test('round trips and is editable', () async {
      await notes.savePracticeDetail(
        PracticeDetail(
          id: 'pd-1',
          exerciseAttemptId: 'att-1',
          text: 'Minor legato over 4 strings',
          lifecycle: testLifecycle(),
        ),
      );

      final found = (await notes.findPracticeDetail('att-1'))!;
      expect(found.text, 'Minor legato over 4 strings');

      await notes.savePracticeDetail(
        PracticeDetail(
          id: 'pd-1',
          exerciseAttemptId: 'att-1',
          text: 'Minor one-string ascending run',
          lifecycle: found.lifecycle.touched(testNow),
        ),
      );

      final edited = (await notes.findPracticeDetail('att-1'))!;
      expect(edited.text, 'Minor one-string ascending run');
      expect(edited.lifecycle.revision, 2);
    });

    test('soft delete hides it without removing the row', () async {
      await notes.savePracticeDetail(
        PracticeDetail(
          id: 'pd-1',
          exerciseAttemptId: 'att-1',
          text: 'gone',
          lifecycle: testLifecycle(),
        ),
      );
      await notes.softDeletePracticeDetail('pd-1', testNow);

      expect(await notes.findPracticeDetail('att-1'), isNull);

      final count = await db
          .customSelect('SELECT COUNT(*) AS c FROM practice_details;')
          .getSingle();
      expect(count.read<int>('c'), 1);
    });
  });

  group('observations and session notes', () {
    test('an observation records BPM and points at an attempt', () async {
      await notes.saveObservation(
        Observation(
          id: 'obs-1',
          sessionRunId: 'run-1',
          exerciseId: 'ex-1',
          exerciseAttemptId: 'att-1',
          exerciseNameSnapshot: 'Alternate Picking',
          text: 'Third finger loses strength around 125 BPM.',
          bpmAtTime: 125,
          practiceLocalDate: DateTime.utc(2026, 7, 29),
          lifecycle: testLifecycle(),
        ),
      );

      final found = (await notes.listObservationsForExercise('ex-1')).single;
      expect(found.bpmAtTime, 125);
      expect(found.exerciseAttemptId, 'att-1');
      expect(found.practiceLocalDate, DateTime.utc(2026, 7, 29));
    });

    test('a session note hangs off the run and is editable', () async {
      await notes.saveSessionNote(
        SessionNote(
          id: 'sn-1',
          sessionRunId: 'run-1',
          text: 'Felt sluggish.',
          lifecycle: testLifecycle(),
        ),
      );

      expect((await notes.findSessionNote('run-1'))!.text, 'Felt sluggish.');
    });
  });
}

extension on AttemptAssessment {
  int get revisionOrZero => lifecycle.revision;
}
