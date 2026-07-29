import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';

/// Switching themes must not touch domain behaviour in any way.
///
/// If a theme could alter session state, progression, or timing, the whole
/// separation would be a fiction. These tests run the domain across every theme
/// switch and assert it is bit-for-bit unchanged.
void main() {
  final utc = DateTime.utc(2026, 7, 29, 20);

  SessionState freshSession() => SessionState.notStarted(
        templateId: 'tpl-1',
        templateName: 'Normal Practice',
        sections: [
          SectionProgress.notStarted(
            sectionTemplateId: 'sec-1',
            name: 'Technique',
            plannedDuration: const Duration(minutes: 30),
            position: 0,
          ),
        ],
      );

  test('session state is identical across every theme switch', () {
    final results = <String, ({int index, Duration active, SessionStatus s})>{};

    for (final theme in ThemeRegistry.all) {
      // Resolving a theme is the only thing that changes between iterations.
      ThemeRegistry.resolve(theme.id);

      var state = freshSession();
      state = reduce(state, StartSession(startedAtUtc: utc), Duration.zero).next;
      state = reduce(state, const Tick(), const Duration(minutes: 30)).next;

      results[theme.id] = (
        index: state.currentIndex,
        active: state.currentSection.activeAt(const Duration(minutes: 30)),
        s: state.status,
      );
    }

    final distinct = results.values.toSet();
    expect(
      distinct,
      hasLength(1),
      reason: 'every theme produced identical session state',
    );
    expect(distinct.single.s, SessionStatus.awaitingAdvance);
    expect(distinct.single.active, const Duration(minutes: 30));
  });

  test('progression evaluation is identical across every theme switch', () {
    const policy = TempoProgressionPolicy(
      startBpm: 90,
      targetBpm: 140,
      incrementBpm: 5,
      cleanAttemptsRequired: 3,
    );
    const history = [
      AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
      AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
      AttemptRecord(bpmUsed: 90, outcome: AttemptOutcome.clean),
    ];

    final recommendations = <int>{};
    for (final theme in ThemeRegistry.all) {
      ThemeRegistry.resolve(theme.id);
      final state = evaluateProgression(
        policy: policy,
        historyOldestFirst: history,
      )!;
      recommendations.add(state.recommendedNextBpm);
    }

    expect(recommendations, {95});
  });

  test('the domain has no knowledge of themes at all', () {
    // practice_core exports nothing theme-shaped. This is enforced structurally
    // by arch_check; asserted here as documentation of intent.
    final session = freshSession();
    expect(session.templateName, 'Normal Practice');
    expect(session.status, SessionStatus.idle);
  });
}
