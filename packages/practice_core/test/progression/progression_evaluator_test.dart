import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _policy = TempoProgressionPolicy(
  startBpm: 90,
  targetBpm: 140,
  incrementBpm: 5,
  cleanAttemptsRequired: 3,
);

AttemptRecord _at(int bpm, AttemptOutcome outcome) =>
    AttemptRecord(bpmUsed: bpm, outcome: outcome);

void main() {
  test('returns null when no policy resolves', () {
    expect(evaluateProgression(policy: null, historyOldestFirst: []), isNull);
  });

  group('with no history', () {
    test('starts at the policy start tempo with an empty streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: const [],
      )!;

      expect(state.currentBpm, 90);
      expect(state.consecutiveClean, 0);
      expect(state.readyToAdvance, isFalse);
      expect(state.recommendedNextBpm, 90);
      expect(state.atTarget, isFalse);
    });
  });

  group('clean streak', () {
    test('clean attempts increment the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(state.consecutiveClean, 2);
      expect(state.readyToAdvance, isFalse);
      expect(state.recommendedNextBpm, 90);
    });

    test('three separate clean attempts reach the threshold', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(state.consecutiveClean, 3);
      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 95);
    });

    test('shaky resets the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.shaky),
        ],
      )!;

      expect(state.consecutiveClean, 0);
      expect(state.recommendedNextBpm, 90);
    });

    test('failed resets the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.failed),
        ],
      )!;

      expect(state.consecutiveClean, 0);
    });

    test('unrated halts the walk without qualifying or resetting', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.unrated),
        ],
      )!;

      expect(
        state.consecutiveClean,
        0,
        reason: 'the walk stops at the unrated attempt, so nothing qualifies',
      );
      expect(state.readyToAdvance, isFalse);
    });

    test('rating a previously unrated attempt restores the streak', () {
      final before = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.unrated),
        ],
      )!;
      final after = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(before.readyToAdvance, isFalse);
      expect(
        after.readyToAdvance,
        isTrue,
        reason: 'the streak is derived, so retroactive rating just works',
      );
    });
  });

  group('tempo changes', () {
    test('a tempo change starts a fresh streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(95, AttemptOutcome.clean),
        ],
      )!;

      expect(state.currentBpm, 95);
      expect(state.consecutiveClean, 1);
      expect(state.readyToAdvance, isFalse);
    });

    test('current tempo comes from the most recent attempt', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(110, AttemptOutcome.shaky),
        ],
      )!;

      expect(state.currentBpm, 110);
    });

    test('ignores attempts with no recorded tempo when finding current', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: const [
          AttemptRecord(bpmUsed: 100, outcome: AttemptOutcome.clean),
          AttemptRecord(outcome: AttemptOutcome.clean),
        ],
      )!;

      expect(state.currentBpm, 100);
    });
  });

  group('target ceiling', () {
    test('never recommends beyond the target tempo', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(138, AttemptOutcome.clean),
          _at(138, AttemptOutcome.clean),
          _at(138, AttemptOutcome.clean),
        ],
      )!;

      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 140, reason: 'clamped, not 143');
    });

    test('reports atTarget once the target is reached', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [_at(140, AttemptOutcome.clean)],
      )!;

      expect(state.atTarget, isTrue);
      expect(state.recommendedNextBpm, 140);
    });
  });
}
