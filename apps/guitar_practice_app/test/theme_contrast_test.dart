import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/contrast.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';

/// Catches obviously unusable palette combinations. Not a full accessibility
/// framework — the point is that no theme can ship near-invisible text.
void main() {
  group('the contrast calculation itself', () {
    test('black on white is the maximum ratio', () {
      final ratio = Contrast.ratio(
        const Color(0xFF000000),
        const Color(0xFFFFFFFF),
      );
      expect(ratio, closeTo(21.0, 0.1));
    });

    test('identical colours have no contrast', () {
      final ratio = Contrast.ratio(
        const Color(0xFF808080),
        const Color(0xFF808080),
      );
      expect(ratio, closeTo(1.0, 0.01));
    });

    test('a translucent foreground is measured as it actually appears', () {
      // Half-transparent white over black should land near mid-grey, not be
      // scored as if it were fully opaque white.
      final translucent = Contrast.ratio(
        const Color(0x80FFFFFF),
        const Color(0xFF000000),
      );
      final opaque = Contrast.ratio(
        const Color(0xFFFFFFFF),
        const Color(0xFF000000),
      );
      expect(translucent, lessThan(opaque));
      expect(translucent, greaterThan(1.0));
    });
  });

  for (final theme in ThemeRegistry.all) {
    final c = theme.visual.colors;

    group('${theme.displayName} contrast', () {
      void check(
        String label,
        Color foreground,
        Color background,
        double minimum,
      ) {
        test(label, () {
          final ratio = Contrast.ratio(foreground, background);
          expect(
            ratio,
            greaterThanOrEqualTo(minimum),
            reason: '${theme.id}: $label is ${ratio.toStringAsFixed(2)}:1, '
                'below the $minimum:1 floor',
          );
        });
      }

      check('textPrimary on canvas', c.textPrimary, c.canvas,
          Contrast.aaNormalText);
      check('textPrimary on surface', c.textPrimary, c.surface,
          Contrast.aaNormalText);
      check('textPrimary on surfaceElevated', c.textPrimary, c.surfaceElevated,
          Contrast.aaNormalText);
      check('textSecondary on canvas', c.textSecondary, c.canvas,
          Contrast.aaLargeText);
      check('textSecondary on surface', c.textSecondary, c.surface,
          Contrast.aaLargeText);
      check('onPrimary on primary', c.onPrimary, c.primary,
          Contrast.aaNormalText);
      check('onSecondary on secondary', c.onSecondary, c.secondary,
          Contrast.aaLargeText);

      test('semantic state colours are legible on surface', () {
        for (final state in theme.visual.states.all) {
          final ratio = Contrast.ratio(state.color, c.surface);
          expect(
            ratio,
            greaterThanOrEqualTo(Contrast.aaLargeText),
            reason: '${theme.id}: ${state.label} at '
                '${ratio.toStringAsFixed(2)}:1 on surface',
          );
        }
      });

      test('states remain distinguishable without colour', () {
        // Colour is never the only signal. Icons and labels must be unique
        // even if every colour were identical.
        final icons = theme.visual.states.all.map((s) => s.icon).toSet();
        final labels = theme.visual.states.all.map((s) => s.label).toSet();

        expect(icons, hasLength(4), reason: 'each state needs its own icon');
        expect(labels, hasLength(4), reason: 'each state needs its own label');
      });

      test('selection is signalled by border weight as well as colour', () {
        expect(
          theme.visual.shapes.selectedBorderWidth,
          greaterThan(theme.visual.shapes.borderWidth),
        );
      });
    });
  }
}
