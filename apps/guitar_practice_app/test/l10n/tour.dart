import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/audio/practice_audio_binding.dart';
import 'package:guitar_practice_app/l10n/l10n.dart';
import 'package:guitar_practice_app/main.dart';
import 'package:guitar_practice_app/runtime/screen_wake.dart';
import 'package:practice_audio_api/testing.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart' show FakeMonotonicClock;
import 'package:practice_data/practice_data.dart';

import '../support/fake_deadline_scheduler.dart';

class _FixedWallClock implements WallClock {
  @override
  DateTime nowUtc() => DateTime.utc(2026, 7, 29, 20);
  @override
  int get timezoneOffsetMinutes => 0;
}

/// The whole app, opened in [language], or in the phone's when null.
Future<AppDependencies> openApp(
  WidgetTester tester, {
  String? language,
  PracticeDatabase? database,
}) async {
  final db = database ?? PracticeDatabase(NativeDatabase.memory());
  if (language != null) {
    // As on a phone in that language: the example routine is written in it.
    currentL10n = lookupAppLocalizations(Locale(language));
    final settings = DriftSettingsRepository(db);
    await settings
        .save((await settings.load()).copyWith(language: () => language));
  }
  final dependencies = await AppDependencies.create(
    databaseOverride: db,
    audioOverride: PracticeAudioBinding(
      metronome: FakeMetronomeController(),
      cuePlayer: FakeCuePlayer(),
    ),
    monotonicOverride: FakeMonotonicClock(),
    wallOverride: _FixedWallClock(),
    screenWakeOverride: const NoopScreenWake(),
    deadlineOverride: FakePracticeDeadlineScheduler(),
    nowUtc: DateTime.utc(2026, 7, 29, 20),
  );
  addTearDown(dependencies.dispose);
  await tester.pumpWidget(GuitarPracticeApp(dependencies: dependencies));
  await tester.pumpAndSettle();
  return dependencies;
}

/// Walks through every main screen the way a player would, calling [visit] on
/// each part of it that fits the display.
Future<void> tour(
  WidgetTester tester,
  Future<void> Function(String screen) visit,
) async {
  Finder key(String value) => find.byKey(Key(value));
  Finder startsWith(String prefix) => find.byWidgetPredicate(
        (widget) => switch (widget.key) {
          ValueKey<String>(:final value) => value.startsWith(prefix),
          _ => false,
        },
      );

  /// The tallest scrolling part of what is on top, if any.
  ScrollPosition? scroller() {
    final positions = [
      for (final element in find.byType(Scrollable).hitTestable().evaluate())
        ((element as StatefulElement).state as ScrollableState).position,
    ].where((p) => p.axis == Axis.vertical && p.maxScrollExtent > 0).toList()
      ..sort((a, b) => a.viewportDimension.compareTo(b.viewportDimension));
    return positions.lastOrNull;
  }

  Future<bool> scrollOn() async {
    final position = scroller();
    if (position == null || position.pixels >= position.maxScrollExtent) {
      return false;
    }
    position.jumpTo(
      (position.pixels + position.viewportDimension * 0.8)
          .clamp(0, position.maxScrollExtent),
    );
    await tester.pumpAndSettle();
    return true;
  }

  Future<void> tap(Finder finder) async {
    // A long list builds its rows only when they are near.
    while (finder.evaluate().isEmpty && await scrollOn()) {}
    await tester.ensureVisible(finder.first);
    await tester.pumpAndSettle();
    await tester.tap(finder.first);
    await tester.pumpAndSettle();
  }

  Future<void> tapKey(String value) => tap(key(value));

  /// Shows a screen from top to bottom.
  Future<void> look(String screen) async {
    await visit(screen);
    var part = 2;
    while (await scrollOn()) {
      await visit('$screen ${part++}');
    }
    scroller()?.jumpTo(0);
    await tester.pumpAndSettle();
  }

  Future<void> back() async {
    final navigator =
        tester.state<NavigatorState>(find.byType(Navigator).first);
    navigator.pop();
    await tester.pumpAndSettle();
  }

  await look('routines');

  // The editor, the picker and one exercise's settings.
  await tap(startsWith('routine.menu.'));
  await visit('routine menu');
  await back();
  final row = tester.widgetList(startsWith('routine.')).map((w) => w.key).where(
        (k) =>
            !'$k'.contains('routine.menu.') &&
            !'$k'.contains('routine.practise.'),
      );
  await tap(find.byKey(row.first!));
  await look('editor');
  await tapKey('editor.addSection');
  await look('section picker');
  await tapKey('picker.result.category:technique');
  await look('topic picker');
  await tap(startsWith('picker.result.topic:'));
  await look('placement');
  await tapKey('placement.topic');
  await look('section length');
  await back();
  await tap(startsWith('slot.'));
  await look('exercise settings');
  await tapKey('slot.progressionToggle');
  await look('progression settings');
  await back();
  await back();

  // Guitar DNA, from the first question to a saved routine.
  await tapKey('routines.add');
  await look('new routine');
  await tapKey('routines.new.generate');
  Future<void> answer(String value) => tapKey('dna.$value');
  Future<void> next() => tap(key('dna.next'));
  await look('dna mission');
  await answer('mission.${Mission.values.first.name}');
  await next();
  await look('dna guitar');
  await next();
  await look('dna guitarists');
  await answer('inspiration.inspiration:guthrie-govan');
  await next();
  await look('dna traits');
  await tap(startsWith('dna.trait.inspiration:guthrie-govan.trait'));
  await next();
  await look('dna time');
  await answer('duration.45');
  await next();
  await look('dna experience');
  await answer('experience.${ExperienceProfile.values.first.name}');
  await next();
  await look('dna clean');
  await next();
  await look('dna weakness');
  await answer('weakness.${Weakness.values.first.name}');
  await next();
  await look('dna styles');
  await next();
  await look('dna dream');
  await answer('dream.${DreamSkill.values.first.name}');
  await next();
  await look('dna result');
  await tapKey('dna.result.fine-tune');
  await look('fine tune');
  await back();
  await tapKey('dna.result.build');
  await look('draft');
  await tap(startsWith('draft.menu.'));
  await visit('draft menu');
  await tap(find.byType(PopupMenuItem<String>).at(2));
  await visit('draft why');
  await back();
  await tapKey('draft.save');
  await look('saved routine');
  await back();

  // A session, up to its review.
  await tap(startsWith('routine.practise.'));
  await look('overview');
  await tapKey('overview.start');
  await look('practice');
  await tap(startsWith('practice.exercise.'));
  await look('practice exercise');
  await tapKey('practice.startFocus');
  await look('practice focus');
  await tapKey('practice.finishFocus');
  await look('practice rating');
  await tapKey('practice.rate.clean');
  await look('practice rated');
  await tapKey('practice.end');
  await visit('end session');
  await tap(
    find
        .descendant(
          of: find.byType(AlertDialog),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        )
        .last,
  );
  await look('summary');
  await tapKey('summary.done');

  await tap(key('app.nav.history'));
  await look('history');
  await tap(startsWith('history.session.'));
  await look('review');
  await back();

  await tap(key('app.nav.settings'));
  await look('settings');
  await tapKey('settings.language');
  await look('languages');
  await back();
  await tapKey('settings.system.whatsNew');
  await look("what's new");
  await back();
}
