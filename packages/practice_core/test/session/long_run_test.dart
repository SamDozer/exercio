import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _minute = Duration(minutes: 1);
const _second = Duration(seconds: 1);

/// 21:00 on the 24th in Cairo, which is UTC+2.
final _start = DateTime.utc(2026, 12, 24, 19);

SectionRun _section(int i, Duration planned, Duration active) => SectionRun(
      id: 'sr-$i',
      sessionRunId: 'run-1',
      sectionNameSnapshot: 'Section $i',
      position: i,
      plannedDuration: planned,
      activeDuration: active,
      pausedDuration: Duration.zero,
      status: SectionRunStatus.completed,
    );

ExerciseAttempt _attempt(String id, int section, Duration active) =>
    ExerciseAttempt(
      id: id,
      sessionRunId: 'run-1',
      sectionRunId: 'sr-$section',
      exerciseNameSnapshot: id,
      activeDuration: active,
      pausedDuration: _minute,
      startedAtUtc: _start,
      endedAtUtc: _start.add(active + _minute),
    );

CompletedSession _session(
  List<SectionRun> sections,
  List<ExerciseAttempt> attempts,
) {
  final active =
      sections.fold(Duration.zero, (total, s) => total + s.activeDuration);
  final end = _start.add(active + _minute * 3);
  final local = end.add(_minute * 120);
  return CompletedSession(
    run: SessionRun(
      id: 'run-1',
      templateNameSnapshot: 'Normal Practice',
      startedAtUtc: _start,
      endedAtUtc: end,
      practiceLocalDate: DateTime.utc(local.year, local.month, local.day),
      timezoneOffsetMinutes: 120,
      plannedDuration: _minute * 30,
      activeDuration: active,
      pausedDuration: _minute * 3,
      completionStatus: SessionCompletionStatus.completed,
    ),
    sectionRuns: sections,
    attempts: attempts,
  );
}

void main() {
  group('a section ran long', () {
    for (final (planned, limit) in [(10, 70), (60, 120), (75, 150)]) {
      test('from $limit minutes when $planned were planned', () {
        final plan = _minute * planned;
        expect(ranLong(active: _minute * limit - _second, planned: plan),
            isFalse);
        expect(ranLong(active: _minute * limit, planned: plan), isTrue);
      });
    }

    test('never when nothing was planned', () {
      expect(ranLong(active: _minute * 900, planned: Duration.zero), isFalse);
    });
  });

  group('trimming', () {
    final overnight = _session(
      [
        _section(0, _minute * 20, _minute * 26),
        _section(1, _minute * 10, _minute * 552),
      ],
      [
        _attempt('first', 0, _minute * 25),
        _attempt('short', 1, _minute * 4),
        _attempt('left running', 1, _minute * 545),
      ],
    );

    test('cuts only the forgotten section', () {
      final kept = overnight.trimmedToPlan();
      expect(overnight.longSections.single.id, 'sr-1');
      expect(
        kept.sectionRuns.map((s) => s.activeDuration),
        [_minute * 26, _minute * 10],
      );
      expect(kept.run.activeDuration, _minute * 36);
    });

    test('fits the exercises by shortening the longest', () {
      final kept = overnight.trimmedToPlan();
      expect(
        {for (final a in kept.attempts) a.id: a.activeDuration},
        {
          'first': _minute * 25,
          'short': _minute * 4,
          'left running': _minute * 6,
        },
      );
      expect(kept.attempts.last.endedAtUtc, _start.add(_minute * 7));
    });

    test('moves the session back to the evening it was played', () {
      expect(overnight.run.practiceLocalDate, DateTime.utc(2026, 12, 25));
      final run = overnight.trimmedToPlan().run;
      expect(run.practiceLocalDate, DateTime.utc(2026, 12, 24));
      expect(run.endedAtUtc, _start.add(_minute * 39));
    });

    test('leaves an ordinary session exactly as it is', () {
      final normal = _session([_section(0, _minute * 20, _minute * 26)], []);
      expect(normal.longSections, isEmpty);
      expect(normal.trimmedToPlan(), same(normal));
    });
  });
}
