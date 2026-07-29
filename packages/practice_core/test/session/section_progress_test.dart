import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

SectionProgress _fresh() => SectionProgress.notStarted(
      sectionTemplateId: 'sec-1',
      name: 'Technique',
      plannedDuration: const Duration(minutes: 30),
      position: 0,
    );

void main() {
  group('before the section is entered', () {
    test('reports no active time', () {
      expect(_fresh().activeAt(const Duration(minutes: 5)), Duration.zero);
    });
  });

  group('while running', () {
    test('active time is derived from the monotonic value, not accumulated', () {
      final progress = _fresh().entered(const Duration(minutes: 2));

      expect(progress.activeAt(const Duration(minutes: 7)),
          const Duration(minutes: 5));
      expect(progress.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 10));
    });

    test('reading the same instant twice yields the same answer', () {
      final progress = _fresh().entered(const Duration(minutes: 2));
      const now = Duration(minutes: 9);

      expect(progress.activeAt(now), progress.activeAt(now));
    });
  });

  group('pausing', () {
    test('freezes active time at the moment of the pause', () {
      final paused =
          _fresh().entered(Duration.zero).paused(const Duration(minutes: 4));

      expect(paused.activeAt(const Duration(minutes: 4)),
          const Duration(minutes: 4));
      expect(
        paused.activeAt(const Duration(minutes: 30)),
        const Duration(minutes: 4),
        reason: 'time spent paused never counts',
      );
    });

    test('resuming excludes the paused span from active time', () {
      final resumed = _fresh()
          .entered(Duration.zero)
          .paused(const Duration(minutes: 4))
          .resumed(const Duration(minutes: 10));

      expect(resumed.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 6));
    });
  });

  group('revisits', () {
    test('accumulate active time across visits', () {
      final firstVisit =
          _fresh().entered(Duration.zero).folded(const Duration(minutes: 8));

      expect(firstVisit.accumulatedActive, const Duration(minutes: 8));
      expect(firstVisit.currentVisitStartedAt, isNull);

      final secondVisit = firstVisit.entered(const Duration(minutes: 20));

      expect(
        secondVisit.activeAt(const Duration(minutes: 25)),
        const Duration(minutes: 13),
        reason: '8 accumulated + 5 in the current visit',
      );
    });

    test('folding clears the visit so a tick cannot double-count it', () {
      final folded =
          _fresh().entered(Duration.zero).folded(const Duration(minutes: 8));

      expect(folded.activeAt(const Duration(minutes: 50)),
          const Duration(minutes: 8));
      expect(folded.currentVisitPaused, Duration.zero);
      expect(folded.pauseStartedAt, isNull);
    });
  });

  group('overrun', () {
    test('is zero before the planned duration is reached', () {
      final progress = _fresh().entered(Duration.zero);
      expect(progress.overrunAt(const Duration(minutes: 10)), Duration.zero);
    });

    test('grows past the planned duration', () {
      final progress = _fresh().entered(Duration.zero);
      expect(progress.overrunAt(const Duration(minutes: 34)),
          const Duration(minutes: 4));
    });

    test('reports when the target has been reached', () {
      final progress = _fresh().entered(Duration.zero);

      expect(progress.hasReachedTargetAt(const Duration(minutes: 29)), isFalse);
      expect(progress.hasReachedTargetAt(const Duration(minutes: 30)), isTrue);
    });
  });

  group('the target cue', () {
    test('is remembered for the lifetime of the run, surviving revisits', () {
      final revisited = _fresh()
          .entered(Duration.zero)
          .withTargetCueEmitted()
          .folded(const Duration(minutes: 31))
          .entered(const Duration(minutes: 40));

      expect(
        revisited.targetCueEmitted,
        isTrue,
        reason: 'a revisited section that already cued must stay silent',
      );
    });
  });

  group('paused accumulation', () {
    test('paused time survives folding, as active time does', () {
      // Regression: folding used to reset currentVisitPaused without
      // accumulating it, silently discarding a pause whenever the user left
      // the section. The figure is persisted to history, so it must survive.
      final folded = _fresh()
          .entered(Duration.zero)
          .paused(const Duration(minutes: 4))
          .resumed(const Duration(minutes: 9))
          .folded(const Duration(minutes: 12));

      expect(folded.accumulatedPaused, const Duration(minutes: 5));
      expect(folded.pausedAt(const Duration(minutes: 30)),
          const Duration(minutes: 5));
    });

    test('accumulates paused time across several visits', () {
      final afterFirst = _fresh()
          .entered(Duration.zero)
          .paused(const Duration(minutes: 2))
          .resumed(const Duration(minutes: 5))
          .folded(const Duration(minutes: 6));

      final afterSecond = afterFirst
          .entered(const Duration(minutes: 10))
          .paused(const Duration(minutes: 12))
          .resumed(const Duration(minutes: 14))
          .folded(const Duration(minutes: 15));

      expect(afterSecond.accumulatedPaused, const Duration(minutes: 5));
    });

    test('an open pause counts toward the total while still paused', () {
      final paused =
          _fresh().entered(Duration.zero).paused(const Duration(minutes: 3));

      expect(paused.pausedAt(const Duration(minutes: 8)),
          const Duration(minutes: 5));
    });

    test('folding does not disturb accumulated active time', () {
      final folded = _fresh()
          .entered(Duration.zero)
          .paused(const Duration(minutes: 4))
          .resumed(const Duration(minutes: 9))
          .folded(const Duration(minutes: 12));

      expect(folded.accumulatedActive, const Duration(minutes: 7));
    });
  });
}
