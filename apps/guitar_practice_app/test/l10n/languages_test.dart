import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/audio/metronome_sound_pack.dart';
import 'package:guitar_practice_app/l10n/l10n.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import '../support/bundled_fonts.dart';
import 'tour.dart';

/// What stays in Latin letters in every language: names, tunings, and a few
/// words of music that Chinese players write that way too.
final _names = RegExp(
  [
    for (final preset in InspirationRegistry.all)
      RegExp.escape(preset.displayName),
    for (final name in kLanguageNames.values) RegExp.escape(name),
    for (final theme in ThemeRegistry.all) RegExp.escape(theme.displayName),
    for (final pack in MetronomeSoundPacks.all) RegExp.escape(pack.displayName),
    'Exercio|Guitar DNA|DNA|BPM',
    '(D )?Standard|Drop D|Open G',
    'USX/DSX|Pat Metheny|Guthrie|Vai|Neo soul|[Jj]am|Shuffle|shuffle',
    'Funk|Chicken picking|Travis|Picado|Rasgueado|comping|Bebop|[Rr]iff',
  ].join('|'),
);

void main() {
  setUpAll(loadBundledFonts);
  tearDown(() => currentL10n = lookupAppLocalizations(const Locale('en')));

  for (final language in ['ar', 'fa', 'ru', 'hi', 'zh', 'ja', 'ko']) {
    testWidgets('no English is left on the screens in $language',
        (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final left = <String>{};
      await openApp(tester, language: language);
      await tour(tester, (screen) async {
        for (final text in tester.widgetList<RichText>(find.byType(RichText))) {
          final shown = text.text.toPlainText();
          if (RegExp('[A-Za-z]{3,}').hasMatch(shown.replaceAll(_names, ''))) {
            left.add(shown);
          }
        }
      });
      expect(left.join('\n'), isEmpty);
    });
  }

  testWidgets('the same answers give the same routine in every language',
      (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // Section lengths and tempos of every routine, without the names.
    Future<List<String>> routines(String language) async {
      final dependencies = await openApp(tester, language: language);
      await tour(tester, (_) async {});
      await tester.pumpWidget(const SizedBox());
      final content = dependencies.content;
      return [
        for (final routine in await content.listSessionTemplates())
          for (final section in await content.listSections(routine.id)) ...[
            '${section.catalogCategoryId} ${section.plannedDuration}',
            for (final slot in await content.listSlots(section.id))
              'slot ${slot.bpmOverride} ${slot.targetBpmOverride} '
                  '${(await content.findExercise(slot.exerciseId))?.defaultBpm} '
                  '${slot.focusTargetDuration}',
          ],
      ];
    }

    final english = await routines('en');
    expect(english.length, greaterThan(10));
    for (final language in ['ar', 'zh']) {
      expect(await routines(language), english, reason: language);
    }
  });

  testWidgets('a language chosen in Settings applies at once and is kept',
      (tester) async {
    final db = PracticeDatabase(NativeDatabase.memory());
    await openApp(tester, database: db);
    await tester.tap(find.byKey(const Key('app.nav.settings')));
    await tester.pumpAndSettle();

    Future<void> choose(String code) async {
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings.language')),
        200,
        scrollable: find.byType(Scrollable).hitTestable().last,
      );
      await tester.tap(find.byKey(const Key('settings.language')));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(Key('language.$code')),
        100,
        scrollable: find.descendant(
          of: find.byKey(const Key('language.list')),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.tap(find.byKey(Key('language.$code')));
      await tester.pumpAndSettle();
    }

    await choose('ar');
    final nav = find.byKey(const Key('app.nav'));
    expect(find.descendant(of: nav, matching: find.text('Settings')),
        findsNothing);
    expect(Directionality.of(tester.element(nav)), TextDirection.rtl);
    expect(currentL10n.localeName, 'ar');
    expect((await DriftSettingsRepository(db).load()).language, 'ar');

    await choose('phone');
    expect(Directionality.of(tester.element(nav)), TextDirection.ltr);
    expect((await DriftSettingsRepository(db).load()).language, isNull);
  });

  testWidgets('the app follows the phone, and falls back to English',
      (tester) async {
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    tester.platformDispatcher.localesTestValue = const [Locale('pt', 'PT')];
    await openApp(tester);
    expect(currentL10n.localeName, 'pt');

    tester.platformDispatcher.localesTestValue = const [Locale('sv', 'SE')];
    await tester.pumpAndSettle();
    expect(currentL10n.localeName, 'en');
  });
}
