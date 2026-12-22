import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

void main() {
  late PracticeDatabase db;
  late AppDependencies deps;
  late SettingsController settings;

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    deps = await AppDependencies.create(
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: FakeMonotonicClock(),
      deadlineOverride: FakePracticeDeadlineScheduler(),
    );
    settings = SettingsController(deps.settings);
    await settings.load();
  });
  tearDown(() async {
    settings.dispose();
    await db.close();
  });

  Future<void> record(int index) {
    final at = DateTime.utc(2026, 1, 1, 18).add(Duration(days: index));
    return deps.history.appendSessionRun(
      SessionRun(
        id: 'run-$index',
        templateId: null,
        templateNameSnapshot: 'Session $index',
        startedAtUtc: at,
        endedAtUtc: at.add(const Duration(minutes: 30)),
        practiceLocalDate: DateTime.utc(at.year, at.month, at.day),
        timezoneOffsetMinutes: 0,
        plannedDuration: const Duration(minutes: 30),
        activeDuration: const Duration(minutes: 30),
        pausedDuration: Duration.zero,
        completionStatus: SessionCompletionStatus.completed,
      ),
      const [],
      const [],
    );
  }

  Future<void> openApp(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: AppShell(dependencies: deps, settings: settings),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a session finished while the app is open appears in History',
      (tester) async {
    await openApp(tester);
    await record(1);

    await tester.tap(find.byKey(const Key('app.nav.history')));
    await tester.pumpAndSettle();

    expect(find.text('Session 1'), findsOneWidget);
  });

  testWidgets('sessions beyond the first fifty can be reached',
      (tester) async {
    for (var i = 0; i < 60; i++) {
      await record(i);
    }
    await openApp(tester);
    await tester.tap(find.byKey(const Key('app.nav.history')));
    await tester.pumpAndSettle();

    final list = find
        .descendant(
          of: find.byKey(const Key('history.list')),
          matching: find.byType(Scrollable),
        )
        .first;
    final more = find.byKey(const Key('history.more'));
    await tester.scrollUntilVisible(more, 600, scrollable: list);
    await tester.tap(more);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Session 0'),
      600,
      scrollable: list,
    );

    expect(find.text('Session 0'), findsOneWidget);
    expect(more, findsNothing);
  });
}
