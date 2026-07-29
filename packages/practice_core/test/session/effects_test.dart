import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  test('cues are semantic identities, carrying no audio detail', () {
    expect(PracticeCue.values, [
      PracticeCue.sectionTargetReached,
      PracticeCue.exerciseTargetReached,
    ]);
  });

  test('deadlines carry an identity so native delivery can be de-duplicated',
      () {
    const deadline = PracticeDeadline(
      id: 'section:sec-2',
      type: PracticeDeadlineType.sectionTarget,
      atMonotonic: Duration(minutes: 30),
    );

    expect(deadline.id, 'section:sec-2');
    expect(deadline.type, PracticeDeadlineType.sectionTarget);
    expect(deadline.atMonotonic, const Duration(minutes: 30));
  });

  test('effects are exhaustively switchable', () {
    const effects = <SessionEffect>[
      PlayCue(PracticeCue.sectionTargetReached),
      SchedulePracticeDeadline(
        PracticeDeadline(
          id: 'section:sec-1',
          type: PracticeDeadlineType.sectionTarget,
          atMonotonic: Duration(minutes: 20),
        ),
      ),
      CancelPracticeDeadline('section:sec-1'),
    ];

    final labels = effects.map((effect) {
      return switch (effect) {
        PlayCue() => 'cue',
        SchedulePracticeDeadline() => 'schedule',
        CancelPracticeDeadline() => 'cancel',
        RecordAttempt() => 'record',
      };
    }).toList();

    expect(labels, ['cue', 'schedule', 'cancel']);
  });

  test('a completed attempt derives its overrun against the target', () {
    final attempt = CompletedAttempt(
      exerciseNameSnapshot: 'Legato',
      targetDuration: const Duration(minutes: 10),
      activeDuration: const Duration(minutes: 12),
      pausedDuration: Duration.zero,
      startedAtUtc: DateTime.utc(2026, 7, 27, 20),
      endedAtUtc: DateTime.utc(2026, 7, 27, 20, 12),
    );

    expect(attempt.overrunAgainstTarget, const Duration(minutes: 2));
  });
}
