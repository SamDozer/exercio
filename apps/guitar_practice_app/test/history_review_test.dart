import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/history/history_controller.dart';
import 'package:guitar_practice_app/features/history/history_screen.dart';
import 'package:guitar_practice_app/features/history/session_review_controller.dart';
import 'package:guitar_practice_app/features/history/session_review_screen.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

final _utc = DateTime.utc(2026, 7, 29, 20);

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

/// Wraps a real repository and fails the moment a caller reaches for the rows
/// the list screen is not allowed to need.
class _NoAttemptLoadingHistory implements HistoryRepository {
  _NoAttemptLoadingHistory(this._inner);

  final HistoryRepository _inner;
  int attemptLoads = 0;
  int runLoads = 0;

  @override
  Future<List<SessionRunSummary>> listSessionSummaries({
    int limit = 50,
    int offset = 0,
  }) =>
      _inner.listSessionSummaries(limit: limit, offset: offset);

  @override
  Future<PracticeTotals> totals() => _inner.totals();

  @override
  Future<List<SessionRun>> listSessionRuns({int limit = 50, int offset = 0}) {
    runLoads++;
    return _inner.listSessionRuns(limit: limit, offset: offset);
  }

  @override
  Future<List<ExerciseAttempt>> listAttemptsForRun(String sessionRunId) {
    attemptLoads++;
    return _inner.listAttemptsForRun(sessionRunId);
  }

  @override
  Future<List<SectionRun>> listSectionRuns(String sessionRunId) {
    attemptLoads++;
    return _inner.listSectionRuns(sessionRunId);
  }

  @override
  Future<void> persistCompletedSession(CompletedSession session) =>
      _inner.persistCompletedSession(session);

  @override
  Future<void> appendSessionRun(
    SessionRun run,
    List<SectionRun> sections,
    List<ExerciseAttempt> attempts,
  ) =>
      _inner.appendSessionRun(run, sections, attempts);

  @override
  Future<SessionRun?> findSessionRun(String id) => _inner.findSessionRun(id);

  @override
  Future<List<ExerciseAttempt>> listAttemptsForExercise(String exerciseId) =>
      _inner.listAttemptsForExercise(exerciseId);

  @override
  Future<List<ExerciseAttempt>> listAttemptsForSlot(String slotId) =>
      _inner.listAttemptsForSlot(slotId);

  @override
  Future<List<DateTime>> listPracticeDates({int limit = 400}) =>
      _inner.listPracticeDates(limit: limit);
}

/// Content plus a recorded session, built the way the app builds them.
class _Harness {
  _Harness(this.db)
      : content = DriftContentRepository(db),
        history = DriftHistoryRepository(db),
        notes = DriftNotesRepository(db),
        progression = DriftProgressionQuery(db);

  final PracticeDatabase db;
  final ContentRepository content;
  final HistoryRepository history;
  final NotesRepository notes;
  final ProgressionQuery progression;

  late SessionTemplate template;
  late SectionTemplate section;
  final slots = <String, ExerciseSlot>{};
  final exercises = <String, Exercise>{};

  Future<void> seedContent({
    String routineName = 'Morning Practice',
    Map<String, TempoProgressionPolicy?> slotPolicies = const {},
    TempoProgressionPolicy? exerciseDefault,
  }) async {
    template = await content.saveSessionTemplate(
      SessionTemplate(
        id: '',
        name: routineName,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    section = await content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: template.id,
        name: 'Triads',
        plannedDuration: const Duration(minutes: 10),
        position: 0,
        lifecycle: Lifecycle.initial(_utc),
      ),
    );

    var position = 0;
    for (final entry in slotPolicies.entries) {
      final exercise = await content.saveExercise(
        Exercise(
          id: '',
          name: entry.key,
          defaultProgression: exerciseDefault,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      exercises[entry.key] = exercise;
      slots[entry.key] = await content.saveSlot(
        ExerciseSlot(
          id: '',
          sectionTemplateId: section.id,
          exerciseId: exercise.id,
          position: position++,
          progressionOverride: entry.value,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
    }
  }

  /// Appends one recorded session. Snapshots are taken now, exactly as the
  /// session controller takes them at the moment of practice.
  Future<String> recordSession({
    required String runId,
    List<String> attemptNames = const [],
    Map<String, int> bpm = const {},
    String? tuning,
    DateTime? localDate,
    Duration active = const Duration(minutes: 12),
    Duration paused = const Duration(minutes: 2),
  }) async {
    final sectionRunId = '$runId-s0';
    final day = localDate ?? DateTime(2026, 7, 29);
    // Two sessions never begin at the same instant, so the fixture must not
    // pretend they do — ordering is by start time.
    final startedAt = DateTime.utc(day.year, day.month, day.day, 20);

    await history.appendSessionRun(
      SessionRun(
        id: runId,
        templateId: template.id,
        templateNameSnapshot: template.name,
        startedAtUtc: startedAt,
        endedAtUtc: startedAt.add(active + paused),
        practiceLocalDate: day,
        timezoneOffsetMinutes: 0,
        plannedDuration: const Duration(minutes: 10),
        activeDuration: active,
        pausedDuration: paused,
        completionStatus: SessionCompletionStatus.completed,
      ),
      [
        SectionRun(
          id: sectionRunId,
          sessionRunId: runId,
          sectionTemplateId: section.id,
          sectionNameSnapshot: section.name,
          position: 0,
          plannedDuration: const Duration(minutes: 10),
          activeDuration: active,
          pausedDuration: paused,
          status: SectionRunStatus.completed,
        ),
      ],
      [
        for (var i = 0; i < attemptNames.length; i++)
          ExerciseAttempt(
            id: '$runId-a$i',
            sessionRunId: runId,
            sectionRunId: sectionRunId,
            exerciseId: exercises[attemptNames[i]]!.id,
            exerciseSlotId: slots[attemptNames[i]]!.id,
            exerciseNameSnapshot: exercises[attemptNames[i]]!.name,
            targetDuration: const Duration(minutes: 3),
            activeDuration: const Duration(minutes: 3),
            pausedDuration: Duration.zero,
            bpmUsed: bpm[attemptNames[i]],
            targetBpm: null,
            tuningSnapshot: tuning,
            startedAtUtc: startedAt.add(Duration(minutes: i)),
            endedAtUtc: startedAt.add(Duration(minutes: i + 3)),
          ),
      ],
    );
    return runId;
  }

  SessionReviewController review(String runId) => SessionReviewController(
        history: history,
        notes: notes,
        content: content,
        progression: progression,
        sessionRunId: runId,
      );
}

void main() {
  late PracticeDatabase db;
  late _Harness h;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    h = _Harness(db);
  });

  tearDown(() => db.close());

  Widget reviewUnder(String themeId, AppDependencies deps, String runId) =>
      MaterialApp(
        theme: toThemeData(ThemeRegistry.resolve(themeId)),
        home: SessionReviewScreen(dependencies: deps, sessionRunId: runId),
      );

  Future<AppDependencies> depsFor() => AppDependencies.create(
        databaseOverride: db,
        audioOverride: PracticeAudioBinding(
          metronome: FakeMetronomeController(),
          cuePlayer: FakeCuePlayer(),
        ),
        monotonicOverride: FakeMonotonicClock(),
        wallOverride: _FixedWallClock(),
        nowUtc: _utc,
      );

  group('history list', () {
    test('summarises sessions newest first without loading attempts',
        () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(
        runId: 'older',
        attemptNames: ['C shape'],
        localDate: DateTime(2026, 7, 20),
      );
      await h.recordSession(
        runId: 'newer',
        attemptNames: ['C shape', 'C shape'],
        localDate: DateTime(2026, 7, 28),
      );

      final spy = _NoAttemptLoadingHistory(h.history);
      final controller = HistoryController(spy);
      await controller.load();

      expect(controller.sessions.map((s) => s.id), ['newer', 'older']);
      expect(controller.sessions.first.attemptCount, 2);
      expect(controller.sessions.first.sectionCount, 1);

      // The counts came from SQL. Loading rows per session is what makes a
      // history list slow, so the list must never do it.
      expect(spy.attemptLoads, 0);
      expect(spy.runLoads, 0);
    });

    test('totals aggregate across sessions', () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'a', attemptNames: ['C shape']);
      await h.recordSession(
        runId: 'b',
        attemptNames: ['C shape', 'C shape'],
        active: const Duration(minutes: 8),
      );

      final controller = HistoryController(h.history);
      await controller.load();

      expect(controller.totals.sessionCount, 2);
      expect(controller.totals.attemptCount, 3);
      expect(controller.totals.activeDuration, const Duration(minutes: 20));
    });

    test('a session with no exercises is a normal result, not empty data',
        () async {
      await h.seedContent();
      await h.recordSession(runId: 'sections-only');

      final controller = HistoryController(h.history);
      await controller.load();

      expect(controller.sessions.single.isSectionOnly, isTrue);
      expect(controller.sessions.single.sectionCount, 1);
    });
  });

  group('history survives content edits', () {
    test('renaming the routine does not rewrite what was practised', () async {
      await h.seedContent(routineName: 'Morning Practice');
      await h.recordSession(runId: 'run1');

      await h.content.saveSessionTemplate(
        SessionTemplate(
          id: h.template.id,
          name: 'Evening Practice',
          lifecycle: h.template.lifecycle.touched(_utc),
        ),
      );

      final controller = HistoryController(h.history);
      await controller.load();

      expect(controller.sessions.single.routineName, 'Morning Practice');
    });

    test('deleting the routine leaves history readable', () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);

      await h.content.softDeleteSessionTemplate(h.template.id, _utc);

      final review = h.review('run1');
      await review.load();

      expect(review.isMissing, isFalse);
      expect(review.run!.templateNameSnapshot, 'Morning Practice');
      expect(review.sections.single.name, 'Triads');
      expect(review.sections.single.attempts.single.name, 'C shape');
    });

    test('deleting the exercise leaves the attempt name intact', () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);

      await h.content.softDeleteExercise(h.exercises['C shape']!.id, _utc);

      final review = h.review('run1');
      await review.load();

      expect(review.sections.single.attempts.single.name, 'C shape');
      // No live policy to evaluate, so nothing is recommended — and nothing
      // breaks.
      expect(review.progressions, isEmpty);
    });
  });

  group('review edits', () {
    test('rating an attempt afterwards changes the recommendation', () async {
      const policy = TempoProgressionPolicy(
        startBpm: 80,
        targetBpm: 120,
        incrementBpm: 10,
        cleanAttemptsRequired: 2,
      );
      await h.seedContent(
        slotPolicies: {'C shape': null},
        exerciseDefault: policy,
      );
      await h.recordSession(
        runId: 'run1',
        attemptNames: ['C shape', 'C shape'],
        bpm: {'C shape': 80},
      );

      final review = h.review('run1');
      await review.load();

      expect(review.progressions.single.state.consecutiveClean, 0);
      expect(review.progressions.single.state.readyToAdvance, isFalse);

      await review.setOutcome('run1-a0', AttemptOutcome.clean, _utc);
      await review.setOutcome('run1-a1', AttemptOutcome.clean, _utc);

      final state = review.progressions.single.state;
      expect(state.consecutiveClean, 2);
      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 90);
    });

    test('unrated is the resting state and never null', () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);

      final review = h.review('run1');
      await review.load();

      expect(
        review.sections.single.attempts.single.outcome,
        AttemptOutcome.unrated,
      );
    });

    test('two placements of one exercise progress independently', () async {
      const warmUp = TempoProgressionPolicy(
        startBpm: 60,
        targetBpm: 100,
        incrementBpm: 10,
        cleanAttemptsRequired: 1,
      );
      const speed = TempoProgressionPolicy(
        startBpm: 120,
        targetBpm: 160,
        incrementBpm: 5,
        cleanAttemptsRequired: 1,
      );

      // Same exercise name in two slots is not the same practice goal.
      await h.seedContent(
        slotPolicies: {'Slow burn': warmUp, 'Speed burn': speed},
      );
      await h.recordSession(
        runId: 'run1',
        attemptNames: ['Slow burn', 'Speed burn'],
        bpm: {'Slow burn': 60, 'Speed burn': 120},
      );

      final review = h.review('run1');
      await review.load();
      await review.setOutcome('run1-a0', AttemptOutcome.clean, _utc);

      final slow = review.progressions
          .firstWhere((p) => p.exerciseName == 'Slow burn');
      final fast = review.progressions
          .firstWhere((p) => p.exerciseName == 'Speed burn');

      expect(slow.isSlotContext, isTrue);
      expect(slow.state.readyToAdvance, isTrue);
      expect(slow.state.recommendedNextBpm, 70);

      // Rating the warm-up placement must not move the speed placement.
      expect(fast.state.consecutiveClean, 0);
      expect(fast.state.readyToAdvance, isFalse);
      expect(fast.state.currentBpm, 120);
    });

    test('session notes and details are editable and soft-deletable',
        () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);

      final review = h.review('run1');
      await review.load();

      await review.setSessionNote('Wrist felt tight', _utc);
      expect(review.note!.text, 'Wrist felt tight');

      await review.setSessionNote('Wrist settled by the end', _utc);
      expect(review.note!.text, 'Wrist settled by the end');

      await review.setSessionNote('', _utc);
      expect(review.note, isNull);

      await review.setPracticeDetail('run1-a0', 'Bars 9-16', _utc);
      expect(review.sections.single.attempts.single.detail!.text, 'Bars 9-16');

      await review.setPracticeDetail('run1-a0', '   ', _utc);
      expect(review.sections.single.attempts.single.detail, isNull);

      // The machine record is untouched by any of that.
      final attempts = await h.history.listAttemptsForRun('run1');
      expect(attempts.single.activeDuration, const Duration(minutes: 3));
    });

    test('observations attach to an attempt and soft-delete', () async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(
        runId: 'run1',
        attemptNames: ['C shape'],
        bpm: {'C shape': 88},
      );

      final review = h.review('run1');
      await review.load();
      final attempt = review.sections.single.attempts.single.attempt;

      await review.addObservation(
        text: 'Buzzing on the B string',
        nowUtc: _utc,
        attempt: attempt,
      );

      expect(review.observations.single.text, 'Buzzing on the B string');
      expect(review.observations.single.bpmAtTime, 88);
      expect(review.observations.single.exerciseNameSnapshot, 'C shape');

      await review.deleteObservation(review.observations.single.id, _utc);
      expect(review.observations, isEmpty);
    });

    test('a missing session reports itself instead of throwing', () async {
      final review = h.review('nope');
      await review.load();

      expect(review.isMissing, isTrue);
      expect(review.sections, isEmpty);
    });
  });

  group('screens', () {
    testWidgets('history shows an empty state before anything is practised',
        (tester) async {
      final deps = await depsFor();
      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve('studio_dark')),
          home: HistoryScreen(dependencies: deps),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('history.empty')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('history lists a recorded session by its snapshot name',
        (tester) async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);
      final deps = await depsFor();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve('studio_dark')),
          home: HistoryScreen(dependencies: deps),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('history.session.run1')), findsOneWidget);
      expect(find.text('Morning Practice'), findsOneWidget);
      expect(find.text('29 Jul 2026'), findsOneWidget);
      expect(find.byKey(const Key('history.totals')), findsOneWidget);
    });

    testWidgets('opening a session shows its sections and attempts',
        (tester) async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(
        runId: 'run1',
        attemptNames: ['C shape'],
        bpm: {'C shape': 92},
        tuning: 'Drop D',
      );
      final deps = await depsFor();

      await tester.pumpWidget(reviewUnder('studio_dark', deps, 'run1'));
      await tester.pumpAndSettle();

      expect(find.text('Triads'), findsOneWidget);
      expect(find.text('C shape'), findsOneWidget);
      expect(find.textContaining('92 BPM'), findsOneWidget);
      expect(find.textContaining('Drop D'), findsOneWidget);
      expect(find.byKey(const Key('review.attempt.run1-a0')), findsOneWidget);
    });

    testWidgets('rating from the review screen persists', (tester) async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);
      final deps = await depsFor();

      await tester.pumpWidget(reviewUnder('studio_dark', deps, 'run1'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const Key('review.attempt.run1-a0.clean')),
      );
      await tester.pumpAndSettle();

      final stored = await h.notes.findAssessment('run1-a0');
      expect(stored!.outcome, AttemptOutcome.clean);
    });

    testWidgets('a section-only session renders without exercise rows',
        (tester) async {
      await h.seedContent();
      await h.recordSession(runId: 'run1');
      final deps = await depsFor();

      await tester.pumpWidget(reviewUnder('studio_dark', deps, 'run1'));
      await tester.pumpAndSettle();

      expect(find.text('Triads'), findsOneWidget);
      expect(find.textContaining('no exercise attempts'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('review renders under every registered theme', (tester) async {
      await h.seedContent(slotPolicies: {'C shape': null});
      await h.recordSession(runId: 'run1', attemptNames: ['C shape']);
      final deps = await depsFor();

      for (final themeId in ThemeRegistry.ids) {
        await tester.pumpWidget(reviewUnder(themeId, deps, 'run1'));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('review.body')), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('the shell moves between Practice and History',
        (tester) async {
      await h.seedContent();
      await h.recordSession(runId: 'run1');
      final deps = await depsFor();
      final settings = SettingsController(deps.settings);
      await settings.load();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve('studio_dark')),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('app.nav')), findsOneWidget);

      await tester.tap(find.byKey(const Key('app.nav.history')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('history.session.run1')), findsOneWidget);

      await tester.tap(find.byKey(const Key('app.nav.practice')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('history.session.run1')), findsNothing);
    });
  });
}
