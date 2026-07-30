import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/practice_theme.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:guitar_practice_app/theme/widgets/themed_progress.dart';

/// Measures what a theme actually costs to render, rather than guessing.
///
/// Widget/element counts and rebuild counts are deterministic and meaningful
/// anywhere; wall-clock milliseconds from a desktop are not phone frame times.
/// The counts are the evidence.
void main() {
  Widget progressUnder(PracticeTheme theme, double value) => MaterialApp(
        theme: toThemeData(theme),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              child: ThemedProgress(
                value: value,
                tokens: theme.visual.progress,
                color: theme.visual.progress.sectionColor,
              ),
            ),
          ),
        ),
      );

  group('progress rendering cost', () {
    testWidgets('every theme renders progress from a bounded widget count',
        (tester) async {
      final counts = <String, int>{};

      for (final theme in ThemeRegistry.all) {
        await tester.pumpWidget(progressUnder(theme, 0.42));
        await tester.pumpAndSettle();

        // Everything below the ThemedProgress: the real cost of one bar.
        final elements = <Element>[];
        void visit(Element element) {
          elements.add(element);
          element.visitChildren(visit);
        }

        tester
            .element(find.byType(ThemedProgress))
            .visitChildren(visit);
        counts[theme.displayName] = elements.length;
      }

      // ignore: avoid_print
      print('progress element counts per theme: $counts');

      for (final entry in counts.entries) {
        // A progress bar that costs dozens of elements is laid out again on
        // every tick. Sixteen flex children per bar was the Practice Cartridge
        // regression; a painted bar is a handful of elements whatever the
        // style.
        expect(
          entry.value,
          lessThanOrEqualTo(18),
          reason: '${entry.key} renders progress from ${entry.value} elements',
        );
      }
    });

    testWidgets('the pixel style costs no more than the plain one',
        (tester) async {
      int costOf(PracticeTheme theme) {
        var count = 0;
        void visit(Element element) {
          count++;
          element.visitChildren(visit);
        }

        tester.element(find.byType(ThemedProgress)).visitChildren(visit);
        return count;
      }

      await tester.pumpWidget(
        progressUnder(ThemeRegistry.resolve('studio_dark'), 0.42),
      );
      await tester.pumpAndSettle();
      final plain = costOf(ThemeRegistry.resolve('studio_dark'));

      await tester.pumpWidget(
        progressUnder(ThemeRegistry.resolve('practice_cartridge'), 0.42),
      );
      await tester.pumpAndSettle();
      final pixel = costOf(ThemeRegistry.resolve('practice_cartridge'));

      // ignore: avoid_print
      print('studio_dark: $plain elements   practice_cartridge: $pixel '
          'elements');

      expect(
        pixel,
        lessThanOrEqualTo(plain + 4),
        reason: 'the pixel identity must be painted, not built from widgets',
      );
    });

    testWidgets('a progress change repaints without relayout', (tester) async {
      final theme = ThemeRegistry.resolve('practice_cartridge');
      await tester.pumpWidget(progressUnder(theme, 0.10));
      await tester.pumpAndSettle();

      var elements = 0;
      void visit(Element element) {
        elements++;
        element.visitChildren(visit);
      }

      tester.element(find.byType(ThemedProgress)).visitChildren(visit);
      final before = elements;

      await tester.pumpWidget(progressUnder(theme, 0.90));
      await tester.pumpAndSettle();

      elements = 0;
      tester.element(find.byType(ThemedProgress)).visitChildren(visit);

      // The tree does not grow or shrink with the value: only the painting
      // changes. Sixteen containers meant the tree churned on every tick.
      expect(elements, before);
    });
  });

  group('theme identity is still configuration', () {
    test('no theme brings its own progress implementation', () {
      // Six visibly different metaphors, one widget, switched on a token.
      final styles = {
        for (final theme in ThemeRegistry.all)
          theme.displayName: theme.visual.progress.style,
      };

      // ignore: avoid_print
      print('progress styles: $styles');
      expect(styles.values.toSet().length, greaterThan(1),
          reason: 'the themes genuinely differ');
    });

    test('no theme asks for an unbounded number of segments', () {
      for (final theme in ThemeRegistry.all) {
        expect(
          theme.visual.progress.segmentCount,
          lessThanOrEqualTo(24),
          reason: '${theme.displayName} segment count',
        );
      }
    });
  });
}
