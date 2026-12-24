@Tags(['screenshots'])
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/dna/dna_answers.dart';
import 'package:guitar_practice_app/features/dna/dna_controller.dart';
import 'package:guitar_practice_app/features/dna/dna_onboarding_screen.dart';
import 'package:guitar_practice_app/features/dna/dna_result_screen.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_controller.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_screen.dart';
import 'package:guitar_practice_app/features/history/history_screen.dart';
import 'package:guitar_practice_app/features/history/session_review_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/features/routines/catalog_picker.dart';
import 'package:guitar_practice_app/features/routines/routine_list_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_screen.dart';
import 'package:guitar_practice_app/features/settings/system_section.dart';
import 'package:guitar_practice_app/l10n/l10n.dart';
import 'package:guitar_practice_app/runtime/practice_deadline_scheduler.dart';
import 'package:guitar_practice_app/runtime/screen_wake.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

/// Captures the README screenshots from the real application widgets.
///
/// Not a test — nothing here asserts behaviour. It renders the actual screens,
/// with the actual themes and the actual fonts, over deterministic demo
/// content, and writes PNGs. Mockups would be a lie; this is the app.
///
/// Regenerate with:
///   flutter test tool/screenshots_test.dart --update-goldens
///
/// One screen in another language, into docs/screenshots/languages/. SHOT_FONT
/// stands in for the phone's own font where the bundled ones lack the letters:
///   flutter test tool/screenshots_test.dart --update-goldens --name "06" \
///     --dart-define=SHOT_LANG=ar \
///     --dart-define=SHOT_FONT=C:/Windows/Fonts/segoeui.ttf
///
/// Lives outside test/ because a plain `flutter test` would otherwise compare
/// the committed, resized images against fresh ones and fail every time.

/// A phone close to the reference device, used for every capture so the
/// gallery reads as one set rather than a collage.
const _phone = Size(412, 892);

const _language = String.fromEnvironment('SHOT_LANG', defaultValue: 'en');
const _phoneFont = String.fromEnvironment('SHOT_FONT');

/// Demo names as a player of that language would have them.
String _named(String english, [String? catalogName]) =>
    _language == 'en' ? english : currentL10n.term(catalogName ?? english);

final _utc = DateTime.utc(2026, 7, 26, 19, 30);

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => _utc;
  @override
  int get timezoneOffsetMinutes => 0;
}

class _DemoSettings implements SettingsRepository {
  AppSettings stored = const AppSettings();
  @override
  Future<AppSettings> load() async => stored;
  @override
  Future<void> save(AppSettings settings) async => stored = settings;
}

/// Bundled fonts are not registered in the test binding, so text would render
/// as boxes. Loading them is what makes a screenshot look like the app.
Future<void> _loadFonts() async {
  const families = <String, List<String>>{
    'Manrope': ['Manrope[wght].ttf'],
    'Space Grotesk': ['SpaceGrotesk[wght].ttf'],
    'Cormorant': ['Cormorant[wght].ttf'],
    'Orbitron': ['Orbitron[wght].ttf'],
    'Bodoni Moda': ['BodoniModa[opsz,wght].ttf'],
    'Rajdhani': ['Rajdhani-Regular.ttf', 'Rajdhani-SemiBold.ttf'],
    'Press Start 2P': ['PressStart2P-Regular.ttf'],
  };

  for (final entry in families.entries) {
    final loader = FontLoader(entry.key);
    for (final file in entry.value) {
      loader.addFont(
        File(_phoneFont.isEmpty ? 'assets/fonts/$file' : _phoneFont)
            .readAsBytes()
            .then(ByteData.sublistView),
      );
    }
    await loader.load();
  }

  final icons = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? 'C:/src/flutter'}'
    '/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
  );
  if (icons.existsSync()) {
    final loader = FontLoader('MaterialIcons')
      ..addFont(icons.readAsBytes().then(ByteData.sublistView));
    await loader.load();
  }
}

/// The demo library. Deterministic, plausible, and nobody's real practice.
class _Demo {
  _Demo(this.db)
      : content = DriftContentRepository(db),
        catalog = DriftCatalogRepository(db),
        history = DriftHistoryRepository(db),
        notes = DriftNotesRepository(db);

  final PracticeDatabase db;
  final DriftContentRepository content;
  final DriftCatalogRepository catalog;
  final DriftHistoryRepository history;
  final DriftNotesRepository notes;

  late SessionTemplate routine;
  final sections = <String, SectionTemplate>{};
  final slots = <String, ExerciseSlot>{};
  final exercises = <String, Exercise>{};

  static const _plan = <({
    String section,
    String category,
    int minutes,
    String exercise,
    String topic,
    int bpm,
    int target,
  })>[
    (
      section: 'Warm-up',
      category: 'category:warm-up',
      minutes: 5,
      exercise: 'Chromatics',
      topic: 'topic:warm-up:finger-independence',
      bpm: 84,
      target: 110
    ),
    (
      section: 'Picking',
      category: 'category:picking',
      minutes: 10,
      exercise: 'Alternate Picking',
      topic: 'topic:picking:alternate-picking',
      bpm: 132,
      target: 168
    ),
    (
      section: 'Legato',
      category: 'category:legato',
      minutes: 10,
      exercise: 'Intervallic Legato',
      topic: 'topic:legato:legato-runs',
      bpm: 96,
      target: 132
    ),
    (
      section: 'Rhythm',
      category: 'category:rhythm',
      minutes: 10,
      exercise: 'Odd Time Signatures',
      topic: 'topic:rhythm:odd-time-signatures',
      bpm: 76,
      target: 100
    ),
    (
      section: 'Improvisation',
      category: 'category:improvisation',
      minutes: 15,
      exercise: 'Motif Development',
      topic: 'topic:improvisation:motif-development',
      bpm: 92,
      target: 120
    ),
  ];

  Future<void> build() async {
    routine = await content.saveSessionTemplate(
      SessionTemplate(
        id: 'tpl-fusion',
        name: _language == 'en'
            ? 'Modern Fusion Practice'
            : currentL10n.pathName(profile.generatedPathName!),
        description: 'Technique into phrasing, then play.',
        lifecycle: Lifecycle.initial(_utc),
      ),
    );

    for (var i = 0; i < _plan.length; i++) {
      final step = _plan[i];
      final section = await content.saveSection(
        SectionTemplate(
          id: 'sec-$i',
          sessionTemplateId: routine.id,
          name: _named(step.section),
          plannedDuration: Duration(minutes: step.minutes),
          position: i,
          catalogCategoryId: step.category,
          catalogTopicId:
              PracticeCatalog.findTopic(step.topic) == null ? null : step.topic,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      sections[step.section] = section;

      final exercise = await content.saveExercise(
        Exercise(
          id: 'ex-$i',
          name: _named(
            step.exercise,
            switch (step.exercise) {
              'Chromatics' => 'Chromatic 1-2-3-4',
              'Intervallic Legato' => 'Legato Runs',
              _ => null,
            },
          ),
          defaultBpm: step.bpm,
          targetBpm: step.target,
          difficulty: 3,
          defaultFocusDuration: const Duration(minutes: 5),
          defaultTuningLabel: i == 3 ? 'Drop D' : null,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      exercises[step.exercise] = exercise;
      if (PracticeCatalog.findTopic(step.topic) != null) {
        await catalog.setTopicsFor(exercise.id, [step.topic]);
      }
      await catalog.setTagsFor(exercise.id, ['Fusion']);

      slots[step.section] = await content.saveSlot(
        ExerciseSlot(
          id: 'slot-$i',
          sectionTemplateId: section.id,
          exerciseId: exercise.id,
          position: 0,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
    }

    // A second routine, so the list is a list.
    await content.saveSessionTemplate(
      SessionTemplate(
        id: 'tpl-short',
        name: 'Twenty Minute Reset',
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
    await content.saveSection(
      SectionTemplate(
        id: 'sec-short-0',
        sessionTemplateId: 'tpl-short',
        name: 'Ear Training',
        plannedDuration: const Duration(minutes: 20),
        position: 0,
        catalogCategoryId: 'category:ear-training',
        lifecycle: Lifecycle.initial(_utc),
      ),
    );

    await _seedHistory();
  }

  /// Six sessions of rising tempo, so progress and streaks have something
  /// truthful to show.
  Future<void> _seedHistory() async {
    const outcomes = [
      AttemptOutcome.shaky,
      AttemptOutcome.clean,
      AttemptOutcome.clean,
      AttemptOutcome.shaky,
      AttemptOutcome.clean,
      AttemptOutcome.clean,
    ];

    for (var day = 5; day >= 0; day--) {
      final started = _utc.subtract(Duration(days: day, hours: 1));
      final runId = 'run-${5 - day}';
      final sectionRuns = <SectionRun>[];
      final attempts = <ExerciseAttempt>[];

      for (var i = 0; i < _plan.length; i++) {
        final step = _plan[i];
        sectionRuns.add(
          SectionRun(
            id: '$runId-sr-$i',
            sessionRunId: runId,
            sectionTemplateId: sections[step.section]!.id,
            sectionNameSnapshot: step.section,
            position: i,
            plannedDuration: Duration(minutes: step.minutes),
            activeDuration: Duration(minutes: step.minutes),
            pausedDuration: Duration.zero,
            status: SectionRunStatus.completed,
          ),
        );
        attempts.add(
          ExerciseAttempt(
            id: '$runId-att-$i',
            sessionRunId: runId,
            sectionRunId: '$runId-sr-$i',
            exerciseId: exercises[step.exercise]!.id,
            exerciseSlotId: slots[step.section]!.id,
            exerciseNameSnapshot: step.exercise,
            targetDuration: const Duration(minutes: 5),
            activeDuration: const Duration(minutes: 5),
            pausedDuration: Duration.zero,
            // Rising a little each session: a graph with a shape.
            bpmUsed: step.bpm - (day * 4),
            targetBpm: step.target,
            tuningSnapshot: i == 3 ? 'Drop D' : null,
            startedAtUtc: started.add(Duration(minutes: i * 8)),
            endedAtUtc: started.add(Duration(minutes: i * 8 + 5)),
          ),
        );
      }

      await history.appendSessionRun(
        SessionRun(
          id: runId,
          templateId: routine.id,
          templateNameSnapshot: routine.name,
          startedAtUtc: started,
          endedAtUtc: started.add(const Duration(minutes: 52)),
          practiceLocalDate:
              DateTime.utc(started.year, started.month, started.day),
          timezoneOffsetMinutes: 0,
          plannedDuration: const Duration(minutes: 50),
          activeDuration: const Duration(minutes: 48),
          pausedDuration: const Duration(minutes: 4),
          completionStatus: SessionCompletionStatus.completed,
        ),
        sectionRuns,
        attempts,
      );

      for (var i = 0; i < attempts.length; i++) {
        await notes.rateAttempt(
          exerciseAttemptId: attempts[i].id,
          outcome: outcomes[(5 - day + i) % outcomes.length],
          fatigueRating: i >= 3 ? 3 : 2,
          qualityScore: i.isEven ? 4 : 3,
          nowUtc: started,
        );
      }
      await notes.savePracticeDetail(
        PracticeDetail(
          id: '$runId-detail',
          exerciseAttemptId: attempts[1].id,
          text: 'Down-up stayed even past 130 for the first time.',
          lifecycle: Lifecycle.initial(started),
        ),
      );
    }

    await notes.saveSessionNote(
      SessionNote(
        id: 'note-latest',
        sessionRunId: 'run-5',
        text: 'Best picking day yet. Legato still fades after four minutes.',
        lifecycle: Lifecycle.initial(_utc),
      ),
    );
  }

  GuitarDNAProfile get profile {
    final base = GuitarDNAProfile(
      id: 'dna-demo',
      createdAtUtc: _utc,
      updatedAtUtc: _utc,
      mission: Mission.solosTellStories,
      sessionDurationMinutes: 45,
      daysPerWeek: 5,
      experience: ExperienceProfile.repetitiveImproviser,
      weakness: Weakness.rhythm,
      dreamSkill: DreamSkill.improvise,
      inspirations: const [
        InspirationSelection(
          inspirationId: 'inspiration:guthrie-govan',
          traitIds: ['trait:govan:phrasing', 'trait:govan:vocabulary'],
        ),
        InspirationSelection(
          inspirationId: 'inspiration:plini',
          traitIds: ['trait:plini:odd-meters'],
        ),
      ],
      styles: const [MusicalStyle.fusion, MusicalStyle.progressive],
    );
    final result = DnaEngine.compute(base);
    return base.copyWith(
      computedCategoryWeights: result.categoryScores,
      generatedPathName: result.pathName,
      generatedSummary: result.summary,
    );
  }
}

void main() {
  late PracticeDatabase db;
  late _Demo demo;
  late AppDependencies deps;
  late RoutineRepositories repositories;
  late DnaController dna;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    currentL10n = lookupAppLocalizations(const Locale(_language));
    await _loadFonts();
  });

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    demo = _Demo(db);
    await demo.build();

    deps = await AppDependencies.create(
      nowUtc: _utc,
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: FakeMonotonicClock(),
      wallOverride: _FixedWallClock(),
      screenWakeOverride: _NoScreenWake(),
      deadlineOverride: _NoDeadlines(),
    );
    repositories = deps.routines;

    dna = DnaController(repository: DriftDnaRepository(db));
    await DriftDnaRepository(db).save(demo.profile);
    await dna.load();
  });

  tearDown(() async {
    dna.dispose();
    await db.close();
  });

  /// Renders [child] at phone size and writes it to docs/screenshots.
  Future<void> capture(
    WidgetTester tester,
    String name,
    Widget child, {
    String themeId = 'studio_dark',
    Future<void> Function(WidgetTester tester)? after,
    String directory = '',
    bool fromTop = true,
  }) async {
    await tester.binding.setSurfaceSize(_phone);
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale(_language),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: toThemeData(ThemeRegistry.resolve(themeId)),
        home: child,
      ),
    );
    await tester.pumpAndSettle();
    if (after != null) {
      await after(tester);
      await tester.pumpAndSettle();
      // Reaching a control may have scrolled the page. A screenshot should
      // show the top of the screen, not wherever the last tap left it.
      final scrollables = find.byType(Scrollable);
      if (fromTop && scrollables.evaluate().isNotEmpty) {
        tester.state<ScrollableState>(scrollables.first).position.jumpTo(0);
      }
    }
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(
        _language == 'en'
            ? '../../../docs/screenshots/$directory$name.png'
            : '../../../docs/screenshots/languages/$_language-$name.png',
      ),
    );
  }

  /// A running session on the FIRST section, which is where practice starts.
  ///
  /// `practise` moves the session clock on, so the timers show a session in
  /// progress.
  Future<
      ({
        PracticeSessionController controller,
        String slotId,
        Future<void> Function(Duration) practise,
      })> practiceController({String themeId = 'studio_dark'}) async {
    final plan = (await PracticePlan.load(deps.content, demo.routine.id))!;
    final clock = FakeMonotonicClock();
    final controller = PracticeSessionController(
      plan: plan,
      monotonic: clock,
      wall: _FixedWallClock(),
      history: deps.history,
      progression: deps.progression,
      audio: deps.audio,
      theme: ThemeRegistry.resolve(themeId),
      tickInterval: const Duration(days: 1),
    );
    return (
      controller: controller,
      slotId: demo.slots['Warm-up']!.id,
      practise: (Duration time) {
        clock.advance(time);
        return controller.tick();
      },
    );
  }

  /// Scrolls a control into view, then taps it.
  Future<void> tapKey(WidgetTester tester, String key) async {
    final finder = find.byKey(Key(key));
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('01 home', (tester) async {
    await capture(
      tester,
      '01-home',
      RoutineListScreen(
        repositories: repositories,
        dependencies: deps,
        dna: DnaController(repository: _EmptyDna()),
      ),
    );
  });

  testWidgets('02 practice library', (tester) async {
    await capture(
      tester,
      '02-practice-library',
      Scaffold(
        body: CatalogPickerSheet(
          title: 'Add exercise',
          topicsOnly: true,
          scopeCategoryId: 'category:picking',
          recentQuery: deps.routines.recent,
        ),
      ),
    );
  });

  testWidgets('03 guitar dna question', (tester) async {
    final answers = DnaAnswers()..mission = Mission.solosTellStories;
    await capture(
      tester,
      '03-guitar-dna-question',
      DnaOnboardingScreen(initial: answers),
    );
  });

  testWidgets('04 guitar dna result', (tester) async {
    final profile = demo.profile;
    await capture(
      tester,
      '04-guitar-dna-result',
      DnaResultScreen(
        profile: profile,
        result: DnaEngine.compute(profile),
        onBuildRoutine: () {},
        onFineTune: () {},
      ),
    );
  });

  testWidgets('05 generated routine', (tester) async {
    await capture(
      tester,
      '05-generated-routine',
      RoutineDraftScreen(
        controller: RoutineDraftController(
          repositories: repositories,
          profile: demo.profile,
          now: () => _utc,
        ),
      ),
    );
  });

  testWidgets('06 practice mode', (tester) async {
    final built = await practiceController();
    await capture(
      tester,
      '06-practice-mode',
      PracticeScreen(controller: built.controller),
      after: (tester) async {
        await tapKey(tester, 'practice.exercise.${built.slotId}');
        await built.practise(const Duration(minutes: 3, seconds: 12));
      },
    );
  });

  testWidgets('07 focus mode', (tester) async {
    final built = await practiceController();
    await capture(
      tester,
      '07-focus-mode',
      PracticeScreen(controller: built.controller),
      after: (tester) async {
        await tapKey(tester, 'practice.exercise.${built.slotId}');
        await built.practise(const Duration(seconds: 40));
        await tapKey(tester, 'practice.startFocus');
        await built.practise(const Duration(minutes: 2, seconds: 25));
      },
    );
  });

  testWidgets('08 history', (tester) async {
    await capture(tester, '08-history', HistoryScreen(dependencies: deps));
  });

  testWidgets('09 session review', (tester) async {
    await capture(
      tester,
      '09-session-review',
      SessionReviewScreen(dependencies: deps, sessionRunId: 'run-5'),
    );
  });

  testWidgets('10 settings', (tester) async {
    final controller = SettingsController(_DemoSettings());
    await controller.load();
    addTearDown(controller.dispose);

    await capture(
      tester,
      '10-settings',
      SettingsScreen(
        controller: controller,
        dna: dna,
        repositories: repositories,
      ),
    );
  });

  testWidgets('11 settings, system section', (tester) async {
    final controller = SettingsController(_DemoSettings());
    await controller.load();
    addTearDown(controller.dispose);

    await capture(
      tester,
      '11-settings-system',
      SettingsScreen(
        controller: controller,
        dna: dna,
        repositories: repositories,
        system: SystemSection(
          backup: deps.backup,
          system: deps.system,
          onDataReplaced: () async {},
        ),
      ),
      fromTop: false,
      after: (tester) => tester.scrollUntilVisible(
        find.byKey(const Key('settings.system.delete')),
        400,
        scrollable: find.byType(Scrollable).first,
      ),
    );
  });

  // The same practice state under every theme. Only the theme changes: same
  // routine, same section, same exercise, same tempo, same progress.
  for (final theme in ThemeRegistry.all) {
    testWidgets('theme ${theme.id}', (tester) async {
      final built = await practiceController(themeId: theme.id);
      await capture(
        tester,
        'theme-${theme.id.replaceAll('_', '-')}',
        PracticeScreen(controller: built.controller),
        themeId: theme.id,
        directory: 'themes/',
        after: (tester) async {
          await tapKey(tester, 'practice.exercise.${built.slotId}');
          await built.practise(const Duration(minutes: 3, seconds: 12));
        },
      );
    });
  }
}

class _EmptyDna implements DnaRepository {
  @override
  Future<GuitarDNAProfile?> load() async => null;
  @override
  Future<void> save(GuitarDNAProfile profile) async {}
  @override
  Future<void> clear() async {}
}

class _NoScreenWake implements ScreenWakeService {
  @override
  Future<void> acquire() async {}
  @override
  Future<void> release() async {}
}

class _NoDeadlines implements PracticeDeadlineScheduler {
  @override
  Future<DeadlineCapability> capability() async => DeadlineCapability.available;
  @override
  Future<DeadlineScheduleResult> schedule(ScheduledDeadline deadline) async =>
      const DeadlineScheduleResult(
        scheduled: true,
        capability: DeadlineCapability.available,
      );
  @override
  Future<void> cancel(String id) async {}
  @override
  Future<void> cancelAll() async {}
  @override
  Future<Set<String>> takeDelivered() async => const {};
  @override
  Future<void> openSystemSettings() async {}
}
