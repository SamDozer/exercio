import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/features/settings/about_screens.dart';
import 'package:guitar_practice_app/features/settings/settings_controller.dart';
import 'package:guitar_practice_app/features/settings/system_section.dart';
import 'package:guitar_practice_app/runtime/app_system.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

class _FakeSystem implements AppSystem {
  String? savedName;
  String? savedText;
  bool cancelSave = false;
  String? fileToOpen;
  DocumentException? failure;

  @override
  Future<AppInfo> appInfo() async => (version: '0.2.0', android: '15');

  @override
  Future<bool> saveDocument({
    required String name,
    required String text,
  }) async {
    if (failure case final error?) throw error;
    if (cancelSave) return false;
    savedName = name;
    savedText = text;
    return true;
  }

  @override
  Future<String?> openDocument() async => fileToOpen;
}

void main() {
  late PracticeDatabase db;
  late _FakeSystem system;
  late AppDependencies deps;
  late SettingsController settings;

  setUp(() async {
    db = PracticeDatabase(NativeDatabase.memory());
    system = _FakeSystem();
    deps = await AppDependencies.create(
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: FakeMonotonicClock(),
      deadlineOverride: FakePracticeDeadlineScheduler(),
      systemOverride: system,
    );
    settings = SettingsController(deps.settings);
    await settings.load();
  });
  tearDown(() async {
    settings.dispose();
    await db.close();
  });

  Future<void> addRoutine(String name) => deps.content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: name,
          lifecycle: Lifecycle.initial(DateTime.utc(2026, 12)),
        ),
      );

  Future<List<String>> routineNames() async => [
        for (final t in await deps.content.listSessionTemplates()) t.name,
      ];

  /// The real shell, opened on the Settings tab.
  Future<void> openSettings(WidgetTester tester) async {
    await tester.pumpWidget(
      ListenableBuilder(
        listenable: settings,
        builder: (context, _) => MaterialApp(
          theme: toThemeData(settings.theme),
          home: AppShell(dependencies: deps, settings: settings),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('app.nav.settings')));
    await tester.pumpAndSettle();
  }

  Future<void> tapRow(WidgetTester tester, String key) async {
    final row = find.byKey(Key('settings.system.$key'));
    await tester.scrollUntilVisible(
      row,
      300,
      scrollable: find
          .descendant(
            of: find.byKey(const Key('settings.list')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
  }

  testWidgets('export writes a dated file that can be imported again',
      (tester) async {
    await addRoutine('Mine');
    await openSettings(tester);
    await tapRow(tester, 'export');

    expect(system.savedName,
        matches(RegExp(r'^exercio-backup-\d{4}-\d\d-\d\d\.json$')));
    expect(find.text('Your data was exported.'), findsOneWidget);

    final other = PracticeDatabase(NativeDatabase.memory());
    addTearDown(other.close);
    await DriftDataBackup(other).importJson(system.savedText!);
    final names = [
      for (final t in await DriftContentRepository(other).listSessionTemplates())
        t.name,
    ];
    expect(names, contains('Mine'));
  });

  testWidgets('a cancelled export does not claim success', (tester) async {
    system.cancelSave = true;
    await openSettings(tester);
    await tapRow(tester, 'export');

    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a failed export says so', (tester) async {
    system.failure = const DocumentException("The file couldn't be saved.");
    await openSettings(tester);
    await tapRow(tester, 'export');

    expect(find.text("The file couldn't be saved."), findsOneWidget);
  });

  testWidgets('import replaces the data and every screen shows it',
      (tester) async {
    await addRoutine('From the backup');
    await settings.setThemeId('prism_echo');
    final backup = await deps.backup
        .exportJson(nowUtc: DateTime.utc(2026, 12), appVersion: '0.2.0');
    await deps.backup.deleteEverything();
    await settings.load();
    await addRoutine('Current');
    system.fileToOpen = backup;

    await openSettings(tester);
    await tapRow(tester, 'import');
    await tester.tap(find.text('Replace'));
    await tester.pumpAndSettle();

    expect(await routineNames(), isNot(contains('Current')));
    expect(settings.theme.id, 'prism_echo');

    await tester.tap(find.byKey(const Key('app.nav.practice')));
    await tester.pumpAndSettle();
    expect(find.text('From the backup'), findsOneWidget);
    expect(find.text('Current'), findsNothing);
  });

  testWidgets('import can be called off, and a wrong file changes nothing',
      (tester) async {
    await addRoutine('Current');
    system.fileToOpen = 'not a backup';
    await openSettings(tester);

    await tapRow(tester, 'import');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await routineNames(), contains('Current'));

    await tapRow(tester, 'import');
    await tester.tap(find.text('Replace'));
    await tester.pumpAndSettle();
    expect(find.text("This file isn't an Exercio backup."), findsOneWidget);
    expect(await routineNames(), contains('Current'));
  });

  testWidgets('deleting needs the word, then leaves a fresh app',
      (tester) async {
    await addRoutine('Mine');
    await openSettings(tester);
    await tapRow(tester, 'delete');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final confirm = find.widgetWithText(TextButton, 'Delete everything');
    await tester.enterText(find.byType(TextFormField), 'no');
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(await routineNames(), contains('Mine'));

    await tester.enterText(find.byType(TextFormField), 'delete');
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(await routineNames(), ['30 Minute Practice']);
  });

  testWidgets('links go to the project, and carry the version for a bug',
      (tester) async {
    final opened = <Uri>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: Scaffold(
          body: SingleChildScrollView(
            child: SystemSection(
              backup: deps.backup,
              system: system,
              onDataReplaced: () async {},
              openLink: (link) async {
                opened.add(link);
                return opened.length < 2;
              },
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Report a bug'));
    await tester.pumpAndSettle();
    expect(opened.single.host, 'github.com');
    expect(opened.single.queryParameters, {
      'template': 'bug_report.yml',
      'version': '0.2.0',
      'android': 'Android 15',
    });

    await tester.tap(find.text('Enjoying the app?'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't open the browser."), findsOneWidget);
  });

  testWidgets("About and What's new open under every theme", (tester) async {
    for (final theme in ThemeRegistry.all) {
      await settings.setThemeId(theme.id);
      await openSettings(tester);

      await tapRow(tester, 'about');
      expect(find.text('Version 0.2.0'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tapRow(tester, 'whatsNew');
      expect(find.text('Version ${kReleaseNotes.first.version}'),
          findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: theme.id);
    }
  });
}
