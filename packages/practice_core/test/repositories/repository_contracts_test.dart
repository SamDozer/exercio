import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

/// A tiny in-memory implementation, proving the interfaces are actually usable
/// before `practice_data` commits to a schema shaped around them.
class _FakeNotes implements NotesRepository {
  final Map<String, AttemptAssessment> _assessments = {};
  final Map<String, PracticeDetail> _details = {};
  final Map<String, Observation> _observations = {};
  final Map<String, SessionNote> _notes = {};
  int _ids = 0;

  String _nextId(String prefix) => '$prefix-${++_ids}';

  @override
  Future<AttemptAssessment?> findAssessment(String exerciseAttemptId) async {
    final found = _assessments[exerciseAttemptId];
    return (found == null || found.lifecycle.isDeleted) ? null : found;
  }

  @override
  Future<void> rateAttempt({
    required String exerciseAttemptId,
    required AttemptOutcome outcome,
    required DateTime nowUtc,
    int? fatigueRating,
    int? qualityScore,
    bool clearRatings = false,
  }) async {
    final existing = _assessments[exerciseAttemptId];

    if (outcome == AttemptOutcome.unrated) {
      if (existing != null) {
        _assessments[exerciseAttemptId] = AttemptAssessment(
          id: existing.id,
          exerciseAttemptId: exerciseAttemptId,
          outcome: existing.outcome,
          lifecycle: existing.lifecycle.deleted(nowUtc),
        );
      }
      return;
    }

    _assessments[exerciseAttemptId] = AttemptAssessment(
      id: existing?.id ?? _nextId('aa'),
      exerciseAttemptId: exerciseAttemptId,
      outcome: outcome,
      lifecycle: existing == null
          ? Lifecycle.initial(nowUtc)
          : existing.lifecycle.touched(nowUtc),
    );
  }

  @override
  Future<PracticeDetail?> findPracticeDetail(String exerciseAttemptId) async =>
      _details[exerciseAttemptId];

  @override
  Future<PracticeDetail> savePracticeDetail(PracticeDetail detail) async {
    _details[detail.exerciseAttemptId] = detail;
    return detail;
  }

  @override
  Future<void> softDeletePracticeDetail(String id, DateTime nowUtc) async {
    _details.removeWhere((_, value) => value.id == id);
  }

  @override
  Future<SessionNote?> findSessionNote(String sessionRunId) async =>
      _notes[sessionRunId];

  @override
  Future<SessionNote> saveSessionNote(SessionNote note) async {
    _notes[note.sessionRunId] = note;
    return note;
  }

  @override
  Future<void> softDeleteSessionNote(String id, DateTime nowUtc) async {
    _notes.removeWhere((_, value) => value.id == id);
  }

  @override
  Future<List<Observation>> listObservationsForExercise(
    String exerciseId,
  ) async =>
      _observations.values.where((o) => o.exerciseId == exerciseId).toList();

  @override
  Future<List<Observation>> listObservationsForRun(String sessionRunId) async =>
      _observations.values
          .where((o) => o.sessionRunId == sessionRunId)
          .toList();

  @override
  Future<Observation> saveObservation(Observation observation) async {
    _observations[observation.id] = observation;
    return observation;
  }

  @override
  Future<void> softDeleteObservation(String id, DateTime nowUtc) async {
    _observations.remove(id);
  }
}

/// Feeds the progression evaluator from stored judgements.
class _FakeProgressionQuery implements ProgressionQuery {
  _FakeProgressionQuery(this._records);

  final Map<String, List<AttemptRecord>> _records;

  @override
  Future<List<AttemptRecord>> attemptsForSlot(
    String exerciseSlotId, {
    int limit = 50,
  }) async =>
      _records[exerciseSlotId] ?? const [];

  @override
  Future<List<AttemptRecord>> attemptsForExercise(
    String exerciseId, {
    int limit = 50,
  }) async =>
      _records[exerciseId] ?? const [];
}

final _now = DateTime.utc(2026, 7, 29, 12);

void main() {
  group('NotesRepository contract', () {
    test('rating an attempt stores a judgement', () async {
      final notes = _FakeNotes();

      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: _now,
      );

      final found = await notes.findAssessment('att-1');
      expect(found!.outcome, AttemptOutcome.clean);
    });

    test('rating unrated removes the assessment, since absence means unrated',
        () async {
      final notes = _FakeNotes();
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.shaky,
        nowUtc: _now,
      );

      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.unrated,
        nowUtc: _now,
      );

      expect(await notes.findAssessment('att-1'), isNull);
    });

    test('re-rating bumps the revision rather than creating a second row',
        () async {
      final notes = _FakeNotes();
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.shaky,
        nowUtc: _now,
      );
      await notes.rateAttempt(
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.clean,
        nowUtc: _now,
      );

      final found = await notes.findAssessment('att-1');
      expect(found!.outcome, AttemptOutcome.clean);
      expect(found.lifecycle.revision, 2);
    });
  });

  group('ProgressionQuery feeds the evaluator', () {
    const policy = TempoProgressionPolicy(
      startBpm: 90,
      targetBpm: 140,
      incrementBpm: 5,
      cleanAttemptsRequired: 3,
    );

    test('slot context and exercise context are independent', () async {
      final query = _FakeProgressionQuery({
        'slot-warmup': const [
          AttemptRecord(bpmUsed: 80, outcome: AttemptOutcome.clean),
        ],
        'ex-1': const [
          AttemptRecord(bpmUsed: 120, outcome: AttemptOutcome.clean),
        ],
      });

      final bySlot = evaluateProgression(
        policy: policy,
        historyOldestFirst: await query.attemptsForSlot('slot-warmup'),
      )!;
      final byExercise = evaluateProgression(
        policy: policy,
        historyOldestFirst: await query.attemptsForExercise('ex-1'),
      )!;

      expect(bySlot.currentBpm, 80);
      expect(byExercise.currentBpm, 120);
    });

    test('three stored clean attempts recommend the next tempo', () async {
      final query = _FakeProgressionQuery({
        'slot-1': const [
          AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
          AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
          AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
        ],
      });

      final state = evaluateProgression(
        policy: policy,
        historyOldestFirst: await query.attemptsForSlot('slot-1'),
      )!;

      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 95);
    });
  });

  group('AppSettings', () {
    test('defaults to manual control and a readable screen', () {
      const settings = AppSettings();

      expect(settings.sectionCompletionMode, SectionCompletionMode.manual);
      expect(settings.keepScreenOn, isTrue);
      expect(settings.themeId, 'default');
    });

    test('compares by value so a save is a no-op when nothing changed', () {
      const a = AppSettings();
      final b = const AppSettings().copyWith(keepScreenOn: true);

      expect(a, equals(b));
    });
  });
}
