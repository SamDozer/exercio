import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_plan.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/practice/practice_session_controller.dart';
import 'package:guitar_practice_app/features/routines/routine_list_screen.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_screen.dart';
import 'package:guitar_practice_app/runtime/screen_wake.dart';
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

/// Records what the practice screen asked of the display.
class _FakeScreenWake implements ScreenWakeService {
  int acquires = 0;
  int releases = 0;
  bool get isHeld => acquires > releases;

  @override
  Future<void> acquire() async => acquires++;

  @override
  Future<void> release() async => releases++;
}

/// A settings store that cannot be read.
class _BrokenSettings implements SettingsRepository {
  @override
  Future<AppSettings> load() async => throw StateError('disk on fire');

  @override
  Future<void> save(AppSettings settings) async {}
}

/// Remembers what was written, and hands it back on the next load — the same
/// thing a reinstall-free app restart does.
class _InMemorySettings implements SettingsRepository {
  _InMemorySettings([this._stored = const AppSettings()]);

  AppSettings _stored;
  int saves = 0;

  @override
  Future<AppSettings> load() async => _stored;

  @override
  Future<void> save(AppSettings settings) async {
    _stored = settings;
    saves++;
  }
}

void main() {
  late PracticeDatabase db;

  setUp(() => db = PracticeDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<AppDependencies> depsFor({ScreenWakeService? wake}) =>
      AppDependencies.create(
        databaseOverride: db,
        audioOverride: PracticeAudioBinding(
          metronome: FakeMetronomeController(),
          cuePlayer: FakeCuePlayer(),
        ),
        monotonicOverride: FakeMonotonicClock(),
        wallOverride: _FixedWallClock(),
        screenWakeOverride: wake ?? const NoopScreenWake(),
        nowUtc: _utc,
      );

  Future<SettingsController> loadedController(
    SettingsRepository repository,
  ) async {
    final controller = SettingsController(repository);
    await controller.load();
    return controller;
  }

  Widget settingsUnder(SettingsController controller) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) => MaterialApp(
          theme: toThemeData(controller.theme),
          home: SettingsScreen(controller: controller),
        ),
      );

  group('settings controller', () {
    test('starts on the documented defaults', () async {
      final controller = await loadedController(_InMemorySettings());

      expect(controller.completionMode, SectionCompletionMode.manual);
      expect(controller.keepScreenOn, isTrue);
      expect(controller.theme.id, ThemeRegistry.defaultThemeId);
    });

    test('persists each setting through the repository', () async {
      final store = _InMemorySettings();
      final controller = await loadedController(store);

      await controller.setThemeId('prism_echo');
      await controller.setCompletionMode(SectionCompletionMode.autoAdvance);
      await controller.setKeepScreenOn(false);

      // A fresh controller over the same store is what a restart looks like.
      final reloaded = await loadedController(store);
      expect(reloaded.theme.id, 'prism_echo');
      expect(reloaded.completionMode, SectionCompletionMode.autoAdvance);
      expect(reloaded.keepScreenOn, isFalse);
    });

    test('an unreadable store falls back to safe defaults, not a crash',
        () async {
      final controller = await loadedController(_BrokenSettings());

      expect(controller.error, isNotNull);
      // Manual is the safe fallback: a corrupt setting must never silently
      // opt someone into automation.
      expect(controller.completionMode, SectionCompletionMode.manual);
      expect(controller.theme.id, ThemeRegistry.defaultThemeId);
    });

    test('a stored theme that no longer exists resolves to the default',
        () async {
      final controller = await loadedController(
        _InMemorySettings(const AppSettings(themeId: 'retired_theme')),
      );

      expect(controller.themeFellBack, isTrue);
      expect(controller.theme.id, ThemeRegistry.defaultThemeId);
    });

    test('writing the same value again does not touch the disk', () async {
      final store = _InMemorySettings();
      final controller = await loadedController(store);

      await controller.setKeepScreenOn(true);
      expect(store.saves, 0);

      await controller.setKeepScreenOn(false);
      expect(store.saves, 1);
    });
  });

  group('settings screen', () {
    testWidgets('renders every registered theme with its description',
        (tester) async {
      final controller = await loadedController(_InMemorySettings());
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      for (final theme in ThemeRegistry.all) {
        expect(
          find.byKey(Key('settings.theme.${theme.id}')),
          findsOneWidget,
          reason: '${theme.displayName} must be offered',
        );
        expect(find.text(theme.branding.shortDescription), findsOneWidget);
      }
    });

    testWidgets('picking a theme persists it and repaints immediately',
        (tester) async {
      final store = _InMemorySettings();
      final controller = await loadedController(store);
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      final before = tester
          .widget<MaterialApp>(find.byType(MaterialApp))
          .theme!
          .scaffoldBackgroundColor;

      await tester.tap(find.byKey(const Key('settings.theme.prism_echo')));
      await tester.pumpAndSettle();

      final after = tester
          .widget<MaterialApp>(find.byType(MaterialApp))
          .theme!
          .scaffoldBackgroundColor;

      // Repainted in place: no restart, and the store already agrees.
      expect(after, isNot(before));
      expect(store._stored.themeId, 'prism_echo');
      expect(controller.theme.id, 'prism_echo');
    });

    testWidgets('changing the theme leaves history untouched', (tester) async {
      final history = DriftHistoryRepository(db);
      await history.appendSessionRun(
        SessionRun(
          id: 'run-1',
          templateId: null,
          templateNameSnapshot: 'Morning Practice',
          startedAtUtc: _utc,
          endedAtUtc: _utc.add(const Duration(minutes: 30)),
          practiceLocalDate: DateTime(2026, 7, 29),
          timezoneOffsetMinutes: 0,
          plannedDuration: const Duration(minutes: 30),
          activeDuration: const Duration(minutes: 28),
          pausedDuration: const Duration(minutes: 2),
          completionStatus: SessionCompletionStatus.completed,
        ),
        const [],
        const [],
      );

      final controller = await loadedController(
        DriftSettingsRepository(db),
      );
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('settings.theme.alien_velocity')));
      await tester.pumpAndSettle();

      // A theme is presentation. It has no path to domain state at all.
      final after = await history.listSessionSummaries();
      expect(after.single.routineName, 'Morning Practice');
      expect(after.single.activeDuration, const Duration(minutes: 28));
      expect(await DriftSettingsRepository(db).load(),
          const AppSettings(themeId: 'alien_velocity'));
    });

    testWidgets('completion mode is manual until explicitly changed',
        (tester) async {
      final store = _InMemorySettings();
      final controller = await loadedController(store);
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      expect(controller.completionMode, SectionCompletionMode.manual);

      // The list builds lazily, so the row must be scrolled into existence
      // before it can be tapped.
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings.completion.autoAdvance')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester
          .tap(find.byKey(const Key('settings.completion.autoAdvance')));
      await tester.pumpAndSettle();

      expect(store._stored.sectionCompletionMode,
          SectionCompletionMode.autoAdvance);
    });

    testWidgets('keep-awake toggles and persists', (tester) async {
      final store = _InMemorySettings();
      final controller = await loadedController(store);
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.byKey(const Key('settings.keepAwake')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('settings.keepAwake')));
      await tester.pumpAndSettle();

      expect(store._stored.keepScreenOn, isFalse);
    });

    testWidgets('a broken store is reported, not swallowed', (tester) async {
      final controller = await loadedController(_BrokenSettings());
      await tester.pumpWidget(settingsUnder(controller));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('settings.error')), findsOneWidget);
      expect(find.text('Settings could not be read.'), findsOneWidget);
      expect(find.textContaining('disk on fire'), findsNothing);
    });

    testWidgets('renders under every registered theme', (tester) async {
      for (final themeId in ThemeRegistry.ids) {
        final controller = await loadedController(
          _InMemorySettings(AppSettings(themeId: themeId)),
        );
        await tester.pumpWidget(settingsUnder(controller));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('settings.list')), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  });

  group('navigation', () {
    testWidgets('offers exactly Practice, History and Settings',
        (tester) async {
      final deps = await depsFor();
      final settings = await loadedController(deps.settings);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('app.nav.practice')), findsOneWidget);
      expect(find.byKey(const Key('app.nav.history')), findsOneWidget);
      expect(find.byKey(const Key('app.nav.settings')), findsOneWidget);

      await tester.tap(find.byKey(const Key('app.nav.settings')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('settings.list')), findsOneWidget);
    });

    testWidgets('marks the selected destination without relying on colour',
        (tester) async {
      final deps = await depsFor();
      final settings = await loadedController(deps.settings);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      IconData iconOf(String key) => tester
          .widget<Icon>(
            find.descendant(
              of: find.byKey(Key('app.nav.$key')),
              matching: find.byType(Icon),
            ),
          )
          .icon!;

      FontWeight weightOf(String key) => tester
          .widget<Text>(
            find.descendant(
              of: find.byKey(Key('app.nav.$key')),
              matching: find.byType(Text),
            ),
          )
          .style!
          .fontWeight!;

      // Selected: a filled icon and a heavier label. Both survive greyscale.
      expect(iconOf('practice'), isNot(iconOf('history')));
      expect(weightOf('practice'), FontWeight.w700);
      expect(weightOf('history'), FontWeight.w400);

      await tester.tap(find.byKey(const Key('app.nav.history')));
      await tester.pumpAndSettle();

      expect(weightOf('history'), FontWeight.w700);
      expect(weightOf('practice'), FontWeight.w400);
    });

    testWidgets('every destination is a full touch target', (tester) async {
      final deps = await depsFor();
      final settings = await loadedController(deps.settings);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      for (final key in ['practice', 'history', 'settings']) {
        expect(
          tester.getSize(find.byKey(Key('app.nav.$key'))).height,
          greaterThanOrEqualTo(48),
        );
      }
    });
  });

  group('section completion mode', () {
    /// Builds a controller over a one-section routine.
    Future<
        ({
          PracticeSessionController controller,
          FakeMonotonicClock clock,
          FakeCuePlayer cues,
        })> session({
      required SectionCompletionMode mode,
      bool withExercise = false,
    }) async {
      final content = DriftContentRepository(db);
      final template = await content.saveSessionTemplate(
        SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
      );
      for (final name in ['First', 'Second']) {
        final section = await content.saveSection(
          SectionTemplate(
            id: '',
            sessionTemplateId: template.id,
            name: name,
            plannedDuration: const Duration(minutes: 10),
            position: name == 'First' ? 0 : 1,
            lifecycle: Lifecycle.initial(_utc),
          ),
        );
        if (withExercise && name == 'First') {
          final exercise = await content.saveExercise(
            Exercise(
              id: '',
              name: 'Picking',
              lifecycle: Lifecycle.initial(_utc),
            ),
          );
          await content.saveSlot(
            ExerciseSlot(
              id: '',
              sectionTemplateId: section.id,
              exerciseId: exercise.id,
              position: 0,
              lifecycle: Lifecycle.initial(_utc),
            ),
          );
        }
      }

      final plan = (await PracticePlan.load(content, template.id))!;
      final clock = FakeMonotonicClock();
      final cues = FakeCuePlayer();

      final controller = PracticeSessionController(
          plan: plan,
          monotonic: clock,
          wall: _FixedWallClock(),
          history: DriftHistoryRepository(db),
          progression: DriftProgressionQuery(db),
          audio: PracticeAudioBinding(
            metronome: FakeMetronomeController(),
            cuePlayer: cues,
          ),
          theme: ThemeRegistry.defaultTheme,
        completionMode: mode,
        tickInterval: const Duration(days: 1),
      );
      addTearDown(controller.dispose);

      return (clock: clock, cues: cues, controller: controller);
    }

    test('manual stays on the section past its target', () async {
      final s = await session(mode: SectionCompletionMode.manual);
      await s.controller.startSession();

      s.clock.advance(const Duration(minutes: 12));
      await s.controller.tick();

      expect(s.controller.view.sectionName, 'First');
      expect(s.controller.view.isOverrunning, isTrue);
      expect(s.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });

    test('auto-advance moves on when no attempt is running', () async {
      final s = await session(mode: SectionCompletionMode.autoAdvance);
      await s.controller.startSession();

      s.clock.advance(const Duration(minutes: 10));
      await s.controller.tick();

      expect(s.controller.view.sectionName, 'Second');
      // The cue still fires exactly once — advancing does not replace it.
      expect(s.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });

    test('auto-advance defers while an attempt is running', () async {
      final s = await session(
        mode: SectionCompletionMode.autoAdvance,
        withExercise: true,
      );
      await s.controller.startSession();
      await s.controller.selectExercise(s.controller.view.exercises.single);
      await s.controller.startFocus();

      s.clock.advance(const Duration(minutes: 10));
      await s.controller.tick();

      // The cue sounded, but the attempt was not interrupted.
      expect(s.cues.playedCues, [AudioCueId.sectionTargetCue]);
      expect(s.controller.view.sectionName, 'First');
      expect(s.controller.view.isFocusActive, isTrue);
      expect(s.controller.state.autoAdvancePending, isTrue);

      s.clock.advance(const Duration(minutes: 2));
      await s.controller.tick();
      expect(s.controller.view.sectionName, 'First',
          reason: 'still practising');

      await s.controller.finishFocus();

      // Finishing the attempt executes the advance that was waiting on it.
      expect(s.controller.view.sectionName, 'Second');
      expect(s.controller.state.autoAdvancePending, isFalse);
      expect(s.cues.playedCues, [AudioCueId.sectionTargetCue]);
    });

    test('manual navigation still works in auto-advance mode', () async {
      final s = await session(mode: SectionCompletionMode.autoAdvance);
      await s.controller.startSession();

      await s.controller.nextSection();
      expect(s.controller.view.sectionName, 'Second');

      await s.controller.previousSection();
      expect(s.controller.view.sectionName, 'First');
    });

    test('the mode reaches the session from settings', () async {
      final settings = await loadedController(
        _InMemorySettings(
          const AppSettings(
            sectionCompletionMode: SectionCompletionMode.autoAdvance,
          ),
        ),
      );
      final s = await session(mode: settings.completionMode);

      expect(s.controller.state.completionMode,
          SectionCompletionMode.autoAdvance);
    });
  });

  group('keep screen awake', () {
    Future<PracticeSessionController> controllerFor() async {
      final content = DriftContentRepository(db);
      final template = await content.saveSessionTemplate(
        SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
      );
      await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: template.id,
          name: 'Warm-up',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      final plan = (await PracticePlan.load(content, template.id))!;

      final controller = PracticeSessionController(
        plan: plan,
        monotonic: FakeMonotonicClock(),
        wall: _FixedWallClock(),
        history: DriftHistoryRepository(db),
        progression: DriftProgressionQuery(db),
        audio: PracticeAudioBinding(
          metronome: FakeMetronomeController(),
          cuePlayer: FakeCuePlayer(),
        ),
        theme: ThemeRegistry.defaultTheme,
        tickInterval: const Duration(days: 1),
      );
      // Not disposed here: PracticeScreen owns the controller it is given.
      return controller;
    }

    testWidgets('is held while practising when the setting is on',
        (tester) async {
      final wake = _FakeScreenWake();
      final controller = await controllerFor();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(
            controller: controller,
            screenWake: wake,
            keepScreenAwake: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(wake.isHeld, isTrue);
    });

    testWidgets('is never taken when the setting is off', (tester) async {
      final wake = _FakeScreenWake();
      final controller = await controllerFor();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(
            controller: controller,
            screenWake: wake,
            keepScreenAwake: false,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(wake.acquires, 0);
      expect(wake.isHeld, isFalse);
    });

    testWidgets('is released when the practice screen goes away',
        (tester) async {
      final wake = _FakeScreenWake();
      final controller = await controllerFor();

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: PracticeScreen(
            controller: controller,
            screenWake: wake,
            keepScreenAwake: true,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(wake.isHeld, isTrue);

      // Whatever replaces the practice screen — the summary, the shell, a
      // crash — the display goes back to normal.
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pumpAndSettle();

      expect(wake.isHeld, isFalse);
      expect(wake.releases, greaterThan(0));
    });

    testWidgets('no other screen can take it', (tester) async {
      final wake = _FakeScreenWake();
      final deps = await depsFor(wake: wake);
      final settings = await loadedController(deps.settings);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      for (final key in ['history', 'settings', 'practice']) {
        await tester.tap(find.byKey(Key('app.nav.$key')));
        await tester.pumpAndSettle();
      }

      // Editing, browsing and configuring are not practising.
      expect(wake.acquires, 0);
    });
  });

  group('practice ergonomics', () {
    Future<({PracticeSessionController controller, String slotId})>
        controllerWithExercise() async {
      final content = DriftContentRepository(db);
      final template = await content.saveSessionTemplate(
        SessionTemplate(id: '', name: 'R', lifecycle: Lifecycle.initial(_utc)),
      );
      final section = await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: template.id,
          name: 'Triads',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      final exercise = await content.saveExercise(
        Exercise(
          id: '',
          name: 'Picking',
          defaultBpm: 90,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );
      final slot = await content.saveSlot(
        ExerciseSlot(
          id: '',
          sectionTemplateId: section.id,
          exerciseId: exercise.id,
          position: 0,
          lifecycle: Lifecycle.initial(_utc),
        ),
      );

      final plan = (await PracticePlan.load(content, template.id))!;
      final controller = PracticeSessionController(
        plan: plan,
        monotonic: FakeMonotonicClock(),
        wall: _FixedWallClock(),
        history: DriftHistoryRepository(db),
        progression: DriftProgressionQuery(db),
        audio: PracticeAudioBinding(
          metronome: FakeMetronomeController(),
          cuePlayer: FakeCuePlayer(),
        ),
        theme: ThemeRegistry.defaultTheme,
        tickInterval: const Duration(days: 1),
      );
      return (controller: controller, slotId: slot.id);
    }

    /// Scrolls a control into view, then taps it.
    ///
    /// The practice screen scrolls, so on a short viewport a control can exist
    /// and still be unreachable — which is exactly what a real thumb hits.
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

    Widget practiceUnder(PracticeSessionController controller, String themeId) =>
        MaterialApp(
          theme: toThemeData(ThemeRegistry.resolve(themeId)),
          home: PracticeScreen(controller: controller),
        );

    testWidgets('every transport control clears 48 logical pixels',
        (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      for (final key in [
        'practice.previous',
        'practice.pause',
        'practice.next',
        'practice.end',
      ]) {
        final size = tester.getSize(find.byKey(Key(key)));
        expect(size.height, greaterThanOrEqualTo(48),
            reason: '$key is used with a guitar in both hands');
        expect(size.width, greaterThanOrEqualTo(48), reason: key);
      }
    });

    testWidgets('focus and tempo controls clear 48 logical pixels',
        (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      await tapKey(tester, 'practice.exercise.${built.slotId}');

      for (final key in ['practice.bpmDown', 'practice.bpmUp']) {
        expect(tester.getSize(find.byKey(Key(key))).height,
            greaterThanOrEqualTo(48));
      }

      await tapKey(tester, 'practice.startFocus');

      expect(
        tester.getSize(find.byKey(const Key('practice.finishFocus'))).height,
        greaterThanOrEqualTo(48),
      );
    });

    testWidgets('BPM steppers are 48 and carry a spoken label',
        (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      await tapKey(tester, 'practice.exercise.${built.slotId}');

      for (final key in ['practice.bpmDown', 'practice.bpmUp']) {
        expect(tester.getSize(find.byKey(Key(key))).height,
            greaterThanOrEqualTo(48));
      }

      // Icon-only controls must still say what they do.
      final handle = tester.ensureSemantics();
      await tester.pumpAndSettle();
      // Two tempos live on this screen; their labels must differ.
      expect(find.bySemanticsLabel('Increase exercise tempo'), findsOneWidget);
      expect(find.bySemanticsLabel('Decrease exercise tempo'), findsOneWidget);
      expect(find.bySemanticsLabel('Increase metronome tempo'), findsOneWidget);
      expect(find.bySemanticsLabel('Decrease metronome tempo'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('outcome controls carry an icon and a label, not just colour',
        (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      await tapKey(tester, 'practice.exercise.${built.slotId}');
      await tapKey(tester, 'practice.startFocus');
      await tapKey(tester, 'practice.finishFocus');

      expect(find.byKey(const Key('practice.ratingPrompt')), findsOneWidget);

      for (final outcome in ['clean', 'shaky', 'failed', 'unrated']) {
        final chip = find.byKey(Key('practice.rate.$outcome'));
        expect(chip, findsOneWidget);
        expect(
          find.descendant(of: chip, matching: find.byType(Icon)),
          findsOneWidget,
          reason: '$outcome needs an icon, not only a colour',
        );
        expect(
          find.descendant(of: chip, matching: find.byType(Text)),
          findsOneWidget,
          reason: '$outcome needs a word',
        );
        expect(tester.getSize(chip).height, greaterThanOrEqualTo(48));
      }
    });

    testWidgets('the timer is announced as words, not digits', (tester) async {
      final handle = tester.ensureSemantics();
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Section time 0 seconds'), findsOneWidget);
      expect(find.bySemanticsLabel('Session progress'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('back does not silently abandon a running session',
        (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      // The system back gesture.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // It asks rather than ending, and the session is still running.
      expect(find.text('End this session?'), findsOneWidget);
      expect(controller.state.status, SessionStatus.running);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(controller.state.status, SessionStatus.running);
    });

    testWidgets('ending asks first, then ends', (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('practice.end')));
      await tester.pumpAndSettle();
      expect(find.text('End this session?'), findsOneWidget);

      await tester.tap(find.text('End session').last);
      await tester.pumpAndSettle();

      expect(controller.state.status, SessionStatus.finished);
    });

    // A small phone, the S20 FE reference, and a large one — expressed as
    // logical constraints, never as hard-coded device pixels. One test per
    // combination, so a failure names the size and theme that broke.
    for (final size in const [Size(320, 640), Size(412, 915), Size(480, 1000)]) {
      for (final themeId in const ['studio_dark', 'practice_cartridge']) {
        testWidgets('lays out without overflow at $size under $themeId',
            (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          final built = await controllerWithExercise();
          await tester.pumpWidget(practiceUnder(built.controller, themeId));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          await tapKey(tester, 'practice.exercise.${built.slotId}');
          await tapKey(tester, 'practice.startFocus');
          await tapKey(tester, 'practice.finishFocus');

          // The rating prompt is the densest thing on the screen.
          expect(find.byKey(const Key('practice.ratingPrompt')), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('survives a landscape window without exploding',
        (tester) async {
      tester.view.physicalSize = const Size(915, 412);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final built = await controllerWithExercise();
      final controller = built.controller;
      await tester.pumpWidget(practiceUnder(controller, 'studio_dark'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('tolerates scaled-up text', (tester) async {
      final built = await controllerWithExercise();
      final controller = built.controller;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
          child: practiceUnder(controller, 'studio_dark'),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  group('empty states', () {
    testWidgets('an empty routine list offers the way out of it',
        (tester) async {
      final content = DriftContentRepository(db);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: RoutineListScreen(
            repositories: RoutineRepositories(
            content: content,
            catalog: DriftCatalogRepository(db),
          ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('routines.empty')), findsOneWidget);
      expect(find.text('New routine'), findsWidgets);
    });

    testWidgets('an empty history says where sessions come from',
        (tester) async {
      final deps = await depsFor();
      final settings = await loadedController(deps.settings);

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('app.nav.history')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('history.empty')), findsOneWidget);
      expect(find.textContaining('Practice tab'), findsOneWidget);
    });
  });

  group('ergonomic floor', () {
    test('no theme may make a control too small to hit', () {
      for (final theme in ThemeRegistry.all) {
        expect(
          theme.visual.ergonomics.minTouchTarget,
          greaterThanOrEqualTo(48),
          reason: '${theme.displayName} must respect the accessible minimum',
        );
        expect(
          theme.visual.ergonomics.primaryControlHeight,
          greaterThanOrEqualTo(theme.visual.ergonomics.minTouchTarget),
          reason: '${theme.displayName}: a primary control is not smaller '
              'than the minimum',
        );
      }
    });
  });
}
