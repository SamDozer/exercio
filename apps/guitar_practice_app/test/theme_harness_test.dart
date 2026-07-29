import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/harness/theme_harness.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';

/// Mounts the SAME widget tree under a given theme. There is deliberately no
/// per-theme harness variant — one tree must serve them all.
Widget harnessUnder(String themeId) {
  final theme = ThemeRegistry.resolve(themeId);
  return MaterialApp(
    theme: toThemeData(theme),
    home: ThemeHarnessScreen(
      selectedThemeId: themeId,
      onThemeSelected: (_) {},
    ),
  );
}

const _requiredKeys = <Key>[
  Key('harness.themeSelector'),
  Key('harness.title'),
  Key('harness.timer'),
  Key('harness.bpm'),
  Key('harness.progress.session'),
  Key('harness.progress.section'),
  Key('harness.progress.focus'),
  Key('harness.progress.targetBpm'),
  Key('harness.button.primary'),
  Key('harness.button.secondary'),
  Key('harness.button.destructive'),
  Key('harness.button.disabled'),
  Key('harness.row.selected'),
  Key('harness.row.unselected'),
  Key('harness.input'),
  Key('harness.state.clean'),
  Key('harness.state.shaky'),
  Key('harness.state.failed'),
  Key('harness.state.unrated'),
  Key('harness.nav.selected'),
  Key('harness.nav.unselected'),
];

void main() {
  for (final theme in ThemeRegistry.all) {
    group('${theme.displayName} renders', () {
      testWidgets('without exceptions', (tester) async {
        await tester.pumpWidget(harnessUnder(theme.id));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      });

      testWidgets('with every required control present', (tester) async {
        await tester.pumpWidget(harnessUnder(theme.id));
        await tester.pumpAndSettle();

        for (final key in _requiredKeys) {
          expect(
            find.byKey(key),
            findsOneWidget,
            reason: '$key missing under ${theme.id}',
          );
        }
      });

      testWidgets('showing the timer, BPM and all state labels',
          (tester) async {
        await tester.pumpWidget(harnessUnder(theme.id));
        await tester.pumpAndSettle();

        expect(find.text('42:18'), findsOneWidget);
        expect(find.text('126 BPM'), findsOneWidget);
        // States must be identifiable by text, not colour alone.
        expect(find.text('Clean'), findsOneWidget);
        expect(find.text('Shaky'), findsOneWidget);
        expect(find.text('Failed'), findsOneWidget);
        expect(find.text('Unrated'), findsOneWidget);
      });

      testWidgets('meeting the minimum touch target on primary controls',
          (tester) async {
        await tester.pumpWidget(harnessUnder(theme.id));
        await tester.pumpAndSettle();

        final floor = theme.visual.ergonomics.minTouchTarget;
        for (final key in const [
          Key('harness.button.primary'),
          Key('harness.button.secondary'),
          Key('harness.row.selected'),
          Key('harness.nav.selected'),
        ]) {
          final size = tester.getSize(find.byKey(key));
          expect(
            size.height,
            greaterThanOrEqualTo(floor),
            reason: '$key below the ergonomic floor under ${theme.id}',
          );
        }
      });
    });
  }

  testWidgets('one tree switches through every theme in sequence',
      (tester) async {
    for (final theme in ThemeRegistry.all) {
      await tester.pumpWidget(harnessUnder(theme.id));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('harness.timer')), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('an unknown stored theme still renders, via the fallback',
      (tester) async {
    await tester.pumpWidget(harnessUnder('theme_that_was_deleted'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('harness.timer')), findsOneWidget);
    expect(find.text('Studio Dark'), findsWidgets);
  });

  testWidgets('the selector offers every registered theme', (tester) async {
    await tester.pumpWidget(harnessUnder(ThemeRegistry.defaultThemeId));
    await tester.pumpAndSettle();

    for (final theme in ThemeRegistry.all) {
      expect(find.byKey(Key('harness.theme.${theme.id}')), findsOneWidget);
    }
  });

  testWidgets('switching themes through the app changes the rendered theme',
      (tester) async {
    await tester.pumpWidget(const ThemeHarnessApp());
    await tester.pumpAndSettle();

    final context = tester.element(find.byKey(const Key('harness.timer')));
    expect(context.practiceTheme.id, 'studio_dark');

    await tester.tap(find.byKey(const Key('harness.theme.memento_chrome')));
    await tester.pumpAndSettle();

    final after = tester.element(find.byKey(const Key('harness.timer')));
    expect(after.practiceTheme.id, 'memento_chrome');
    expect(tester.takeException(), isNull);
  });
}
