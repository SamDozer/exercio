import 'dart:convert';

import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _minute = Duration(minutes: 1);
final _start = DateTime.utc(2026, 12, 24, 17, 10);
final _saved = _start.add(_minute * 40);

ActiveSection _section(
  int i, {
  Duration active = Duration.zero,
  Duration paused = Duration.zero,
}) =>
    ActiveSection(
      sectionRunId: 'sr-$i',
      sectionTemplateId: 'sec-$i',
      name: 'Section $i',
      position: i,
      plannedDuration: _minute * 20,
      activeDuration: active,
      pausedDuration: paused,
      targetCueEmitted: i == 0,
    );

final _attempt = ExerciseAttempt(
  id: 'a-1',
  sessionRunId: 'run-1',
  sectionRunId: 'sr-0',
  exerciseId: 'ex-1',
  exerciseSlotId: 'slot-1',
  exerciseNameSnapshot: 'Alternate Picking',
  targetDuration: _minute * 5,
  activeDuration: _minute * 6,
  pausedDuration: _minute,
  bpmUsed: 120,
  targetBpm: 160,
  tuningSnapshot: 'Drop D',
  startedAtUtc: _start,
  endedAtUtc: _start.add(_minute * 7),
);

final _focus = ActiveFocus(
  attemptId: 'a-2',
  exerciseId: 'ex-2',
  slotId: 'slot-2',
  exerciseName: 'Legato',
  startedAtUtc: _start.add(_minute * 25),
  activeDuration: _minute * 8,
  pausedDuration: _minute * 2,
  targetCueEmitted: false,
  targetDuration: _minute * 10,
  targetBpm: 140,
  stagedBpm: 100,
  bpmUsed: 96,
  tuningLabel: 'Standard',
  detail: ' both hands ',
);

ActiveSession _session({
  ActiveFocus? focus,
  List<ActiveSection>? sections,
  List<ExerciseAttempt>? attempts,
  Map<String, AttemptOutcome> outcomes = const {},
  Map<String, int> quality = const {},
  Map<String, int> fatigue = const {},
}) =>
    ActiveSession(
      sessionRunId: 'run-1',
      templateId: 'tpl-1',
      routineName: 'Normal Practice',
      startedAtUtc: _start,
      savedAtUtc: _saved,
      timezoneOffsetMinutes: 120,
      completionMode: SectionCompletionMode.autoAdvance,
      currentIndex: 1,
      autoAdvancePending: true,
      metronomeBpm: 96,
      sections: sections ??
          [
            _section(0, active: _minute * 20, paused: _minute * 3),
            _section(1, active: _minute * 14, paused: _minute * 2),
            _section(2),
          ],
      attempts: attempts ?? [_attempt],
      outcomes: outcomes,
      qualityScores: quality,
      fatigueRatings: fatigue,
      details: const {'a-1': 'Even at 120'},
      focus: focus,
    );

/// Through text, the way it is really stored.
ActiveSession _reload(ActiveSession session) => ActiveSession.fromJson(
      jsonDecode(jsonEncode(session.toJson())) as Map<String, Object?>,
    );

CompletedSession _complete(ActiveSession session) {
  var id = 0;
  return session.toCompletedSession(
    endedAtUtc: _saved,
    timezoneOffsetMinutes: 120,
    newId: () => 'new-${id++}',
  );
}

void main() {
  group('storing', () {
    for (final (name, focus) in [
      ('with a running exercise', _focus),
      ('without one', null),
    ]) {
      test('keeps everything $name', () {
        final session = _session(
          focus: focus,
          outcomes: {'a-1': AttemptOutcome.clean},
          quality: {'a-1': 4},
          fatigue: {'a-1': 2},
        );
        final json = session.toJson();
        expect(json['focus'], focus == null ? isNull : isNotNull);
        expect(_reload(session).toJson(), json);
      });
    }

    test('refuses anything it could not have written', () {
      final good = _session().toJson();
      for (final key in good.keys.where((key) => key != 'focus')) {
        expect(
          () => ActiveSession.fromJson({...good}..remove(key)),
          throwsFormatException,
          reason: key,
        );
      }
      expect(
        () => ActiveSession.fromJson({...good, 'index': 3}),
        throwsFormatException,
      );
      expect(
        () => ActiveSession.fromJson({...good, 'sections': <Object?>[]}),
        throwsFormatException,
      );
      expect(
        () => ActiveSession.fromJson({...good, 'attempts': 'none'}),
        throwsFormatException,
      );
    });
  });

  group('continuing', () {
    test('restores the times on a clock that restarted at zero', () {
      final state = _reload(_session(focus: _focus))
          .toSessionState(Duration.zero);

      expect(state.status, SessionStatus.paused);
      expect(state.currentIndex, 1);
      expect(state.activeAt(Duration.zero), _minute * 34);
      expect(state.pausedAt(Duration.zero), _minute * 5);
      expect(state.focus.activeAt(Duration.zero), _minute * 8);
      expect(state.focus.pausedAt(Duration.zero), _minute * 2);
    });

    test('nothing counts until Resume, then everything does', () {
      var state =
          _session(focus: _focus).toSessionState(Duration.zero);
      state = reduce(state, const Tick(), _minute * 5).next;
      expect(state.activeAt(_minute * 5), _minute * 34);

      final resumed = reduce(state, const ResumeSession(), _minute * 5);
      state = reduce(resumed.next, const Tick(), _minute * 6).next;

      expect(state.status, SessionStatus.running);
      expect(state.activeAt(_minute * 6), _minute * 35);
      expect(state.focus.activeAt(_minute * 6), _minute * 9);
      // The target is still two minutes of practice away, not ten.
      final deadline = resumed.effects
          .whereType<SchedulePracticeDeadline>()
          .map((effect) => effect.deadline)
          .singleWhere((d) => d.type == PracticeDeadlineType.exerciseTarget);
      expect(deadline.atMonotonic, _minute * 7);
    });

    test('a target already sounded does not sound again', () {
      final session = _session(
        sections: [_section(0, active: _minute * 25), _section(1), _section(2)],
      );
      final first = ActiveSession.fromJson({...session.toJson(), 'index': 0});
      final resumed = reduce(
        first.toSessionState(Duration.zero),
        const ResumeSession(),
        Duration.zero,
      );
      final ticked = reduce(resumed.next, const Tick(), _minute);
      expect(ticked.effects.whereType<PlayCue>(), isEmpty);
    });
  });

  group('recording', () {
    test('includes the exercise that was running', () {
      final done = _complete(_session(focus: _focus));

      expect(done.run.activeDuration, _minute * 34);
      expect(done.run.pausedDuration, _minute * 5);
      expect(done.run.plannedDuration, _minute * 60);
      expect(done.run.completionStatus, SessionCompletionStatus.partial);
      expect(done.run.practiceLocalDate, DateTime.utc(2026, 12, 24));
      expect(done.sectionRuns.map((s) => s.status), [
        SectionRunStatus.completed,
        SectionRunStatus.partial,
        SectionRunStatus.skipped,
      ]);

      final last = done.attempts.last;
      expect(last.id, 'a-2');
      expect(last.sectionRunId, 'sr-1');
      expect(last.bpmUsed, 96);
      expect(last.activeDuration, _minute * 8);
      expect(last.endedAtUtc, _saved);
      expect(
        {for (final d in done.details) d.exerciseAttemptId: d.text},
        {'a-1': 'Even at 120', 'a-2': 'both hands'},
      );
    });

    test('keeps a fatigue rating given on its own', () {
      final done = _complete(_session(fatigue: {'a-1': 4}));
      final assessment = done.assessments.single;
      expect(assessment.fatigueRating, 4);
      expect(assessment.outcome, AttemptOutcome.unrated);
    });

    test('puts all ratings of one exercise on one assessment', () {
      final done = _complete(
        _session(
          outcomes: {'a-1': AttemptOutcome.clean},
          quality: {'a-1': 5},
          fatigue: {'a-1': 1},
        ),
      );
      final assessment = done.assessments.single;
      expect(assessment.outcome, AttemptOutcome.clean);
      expect(assessment.qualityScore, 5);
      expect(assessment.fatigueRating, 1);
    });
  });

  test('is worth keeping from one minute, or one finished exercise', () {
    ActiveSession after(Duration active, List<ExerciseAttempt> attempts) =>
        _session(
          sections: [_section(0), _section(1, active: active)],
          attempts: attempts,
        );

    expect(after(const Duration(seconds: 59), []).worthKeeping, isFalse);
    expect(after(_minute, []).worthKeeping, isTrue);
    expect(after(Duration.zero, [_attempt]).worthKeeping, isTrue);
  });

  test('counts the running exercise', () {
    expect(_session().exerciseCount, 1);
    expect(_session(focus: _focus).exerciseCount, 2);
  });
}
