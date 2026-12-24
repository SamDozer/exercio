import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/app/app_shell.dart';
import 'package:guitar_practice_app/app/startup_failure.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/main.dart';
import 'package:guitar_practice_app/runtime/app_system.dart';
import 'package:guitar_practice_app/runtime/rescue_copy.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import 'support/fake_deadline_scheduler.dart';

const _corrupt = 'SqliteException(26): while selecting, file is not a '
    'database, SQL logic error\n  parameters: my private note';

class _FakeSystem implements AppSystem {
  final saved = <String, String>{};

  @override
  Future<AppInfo> appInfo() async => (version: '0.2.1', android: '15');
  @override
  Future<String?> openDocument() async => null;
  @override
  Future<bool> saveDocument({
    required String name,
    required String text,
  }) async {
    saved[name] = text;
    return true;
  }
}

Future<AppDependencies> _open(PracticeDatabase db) => AppDependencies.create(
      databaseOverride: db,
      audioOverride: PracticeAudioBinding(
        metronome: FakeMetronomeController(),
        cuePlayer: FakeCuePlayer(),
      ),
      monotonicOverride: FakeMonotonicClock(),
      deadlineOverride: FakePracticeDeadlineScheduler(),
    );

void main() {
  late _FakeSystem system;
  late Directory folder;

  setUp(() {
    system = _FakeSystem();
    folder = Directory.systemTemp.createTempSync('startup_failure');
  });
  tearDown(() => folder.deleteSync(recursive: true));

  Future<void> show(
    WidgetTester tester,
    Object error, {
    List<Uri>? links,
    double textScale = 1,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      StartupFailureApp(
        error: error,
        onRetry: () async {},
        system: system,
        dataDirectory: () async => folder,
        openLink: (link) async {
          links?.add(link);
          return true;
        },
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a failed start says so, and Try again can recover',
      (tester) async {
    var tries = 0;
    final db = PracticeDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await startApp(
      system: system,
      dataDirectory: () async => folder,
      open: () async {
        if (++tries < 3) throw Exception(_corrupt);
        return _open(db);
      },
    );
    await tester.pumpAndSettle();
    expect(
      find.text("Exercio couldn't open your practice data"),
      findsOneWidget,
    );
    expect(find.textContaining('Nothing has been deleted.'), findsOneWidget);
    expect(find.textContaining('private'), findsNothing);

    // Failing again must leave the buttons usable.
    await tester.tap(find.byKey(const Key('startupFailure.retry')));
    await tester.pumpAndSettle();
    expect(find.byType(StartupFailureApp), findsOneWidget);

    await tester.tap(find.byKey(const Key('startupFailure.retry')));
    await tester.pumpAndSettle();
    expect(tries, 3);
    expect(find.byType(AppShell), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('newer data asks for an update', (tester) async {
    // As it arrives from the database isolate: text, not a type.
    await show(tester, Exception(const NewerDatabaseException().toString()));
    expect(
      find.textContaining(
        'This data was saved by a newer version of Exercio. '
        'Update the app to open it.',
      ),
      findsOneWidget,
    );
  });

  test('a rescue copy holds the exact files, the log included', () async {
    final database = List.generate(3000, (i) => i % 256);
    final log = [1, 0, 255, 13, 10];
    File('${folder.path}/practice.sqlite').writeAsBytesSync(database);
    File('${folder.path}/practice.sqlite-wal').writeAsBytesSync(log);
    File('${folder.path}/something.else').writeAsBytesSync([9]);

    final copy =
        jsonDecode(await buildRescueCopy(folder)) as Map<String, Object?>;
    final files = copy['files']! as Map<String, Object?>;
    expect(files.keys, unorderedEquals([
      'practice.sqlite',
      'practice.sqlite-wal',
    ]));
    expect(base64Decode(files['practice.sqlite']! as String), database);
    expect(base64Decode(files['practice.sqlite-wal']! as String), log);
  });

  testWidgets('Save a copy hands it to the player', (tester) async {
    File('${folder.path}/practice.sqlite').writeAsBytesSync([1, 2, 3]);
    await show(tester, Exception(_corrupt));
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const Key('startupFailure.copy')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();
    expect(system.saved.keys.single, startsWith('exercio-rescue-'));
    expect(system.saved.values.single, contains('practice.sqlite'));
    expect(find.text('A copy of your data was saved.'), findsOneWidget);
  });

  testWidgets('a report carries the error number and nothing else',
      (tester) async {
    final links = <Uri>[];
    await show(tester, Exception(_corrupt), links: links);
    await tester.tap(find.byKey(const Key('startupFailure.report')));
    await tester.pumpAndSettle();

    final sent = links.single.queryParameters;
    expect(sent['extra'], contains('SQLite error 26'));
    expect(sent['version'], '0.2.1');
    expect('${links.single}', isNot(contains('private')));
  });

  testWidgets('fits at the largest text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await show(
      tester,
      Exception(const NewerDatabaseException().toString()),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });

  test('a start that fails lets go of the database', () async {
    final db = PracticeDatabase(NativeDatabase.memory());
    await db.customStatement('DROP TABLE exercise_slots;');
    await expectLater(_open(db), throwsA(anything));
    await expectLater(
      db.customSelect('SELECT 1').get(),
      throwsA(isA<StateError>()),
    );
  });

  test('a really damaged file is recognised, through the isolate', () async {
    final file = File('${folder.path}/practice.sqlite')
      ..writeAsBytesSync(List.filled(4096, 65));
    final db = PracticeDatabase(NativeDatabase.createInBackground(file));
    Object? error;
    try {
      await _open(db);
    } on Object catch (caught) {
      error = caught;
    }
    expect(sqliteErrorCode(error!), '26');
    expect(file.readAsBytesSync(), List.filled(4096, 65));
  });

  test('newer data is recognised, through the isolate', () async {
    final file = File('${folder.path}/practice.sqlite');
    final first = PracticeDatabase(NativeDatabase(file));
    await first.customStatement(
      'PRAGMA user_version = ${first.schemaVersion + 1};',
    );
    await first.close();
    Object? error;
    try {
      await _open(PracticeDatabase(NativeDatabase.createInBackground(file)));
    } on Object catch (caught) {
      error = caught;
    }
    expect('$error', contains(NewerDatabaseException.message));
  });
}
