import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/practice/practice_launcher.dart';
import 'package:guitar_practice_app/features/practice/practice_screen.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/features/settings/settings_screen.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart';
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

const _minute = Duration(minutes: 1);
final _utc = DateTime.utc(2026, 12, 24, 17);
final _line = find.byKey(const Key('practice.break'));

void main() {
  late PracticeDatabase db;
  late FakeMonotonicClock clock;
  late AppDependencies deps;

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    clock = FakeMonotonicClock();
    deps = await AppDependencies.create(
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: clock,
      wallOverride: FakeWallClock(_utc),
      deadlineOverride: FakePracticeDeadlineScheduler(),
    );
  });
  tearDown(() => db.close());

  Widget under(Widget child) => MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: child,
      );

  /// Starts the routine that ships with the app, the way the app does.
  Future<void> practise(
    WidgetTester tester, {
    AppSettings settings = const AppSettings(),
  }) async {
    final routine = (await deps.content.listSessionTemplates()).single;
    await tester.pumpWidget(
      under(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => startPractice(
              context: context,
              dependencies: deps,
              routineId: routine.id,
              settings: settings,
            ),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('overview.start')));
    await tester.pumpAndSettle();
    expect(find.byType(PracticeScreen), findsOneWidget);
  }

  Future<void> pass(WidgetTester tester, Duration time) async {
    clock.advance(time);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  Future<void> saveHands() => deps.dna.save(
        GuitarDNAProfile(
          id: 'dna-1',
          createdAtUtc: _utc,
          updatedAtUtc: _utc,
          mission: Mission.techniqueUnreal,
          sessionDurationMinutes: 60,
          daysPerWeek: 4,
          experience: ExperienceProfile.plateaued,
          weakness: Weakness.speed,
          dreamSkill: DreamSkill.improvise,
          stretchesBother: true,
        ),
      );

  testWidgets('one line after 45 minutes, gone after a rest, and the timer '
      'never stops', (tester) async {
    await practise(tester);
    await pass(tester, const Duration(minutes: 44, seconds: 59));
    expect(_line, findsNothing);
    await pass(tester, const Duration(seconds: 1));
    expect(_line, findsOneWidget);

    String elapsed() => tester
        .widget<Text>(find.byKey(const Key('practice.sectionElapsed')))
        .data!;
    expect(elapsed(), '45:00');
    await pass(tester, _minute);
    expect(elapsed(), '46:00');
    expect(find.byKey(const Key('practice.paused')), findsNothing);

    await tester.tap(find.byKey(const Key('practice.pause')));
    await tester.pumpAndSettle();
    await pass(tester, _minute * 5);
    await tester.tap(find.byKey(const Key('practice.pause')));
    await tester.pumpAndSettle();
    expect(_line, findsNothing);
  });

  testWidgets('comes after 25 minutes when the hands need care',
      (tester) async {
    await saveHands();
    await practise(tester);
    await pass(tester, const Duration(minutes: 24, seconds: 59));
    expect(_line, findsNothing);
    await pass(tester, const Duration(seconds: 1));
    expect(_line, findsOneWidget);
  });

  testWidgets('never comes when it is turned off', (tester) async {
    await saveHands();
    await practise(
      tester,
      settings: const AppSettings(
        fields: PracticeFields(breakReminder: false),
      ),
    );
    await pass(tester, _minute * 90);
    expect(_line, findsNothing);
  });

  testWidgets('a profile that cannot be read does not stop practice',
      (tester) async {
    await db.customStatement(
      'ALTER TABLE guitar_dna_profiles RENAME TO gone;',
    );
    await practise(tester);
    await pass(tester, _minute * 45);
    expect(_line, findsOneWidget);
  });

  testWidgets('Settings turns it off, and it stays off', (tester) async {
    final settings = SettingsController(deps.settings);
    addTearDown(settings.dispose);
    await settings.load();
    await tester.pumpWidget(under(SettingsScreen(controller: settings)));
    await tester.pumpAndSettle();
    final toggle = find.byKey(const Key('settings.breakReminder'));
    await tester.scrollUntilVisible(
      toggle,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(toggle);
    await tester.pumpAndSettle();
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    final stored = (await deps.settings.load()).fields;
    expect(stored.breakReminder, isFalse);
    expect(stored.copyWith(breakReminder: true), PracticeFields.defaults);
  });
}
