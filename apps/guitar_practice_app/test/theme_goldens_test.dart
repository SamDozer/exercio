@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/harness/theme_harness.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';

import 'support/bundled_fonts.dart';

/// Renders the harness for every theme to a PNG, for human visual review.
///
/// Regenerate with:
///   flutter test test/theme_goldens_test.dart --update-goldens
///
/// These are review artifacts rather than strict pixel-regression gates — they
/// exist so font differences, timer readability, progress styling and state
/// distinction can be checked by eye without touching a device.

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadBundledFonts();
  });

  for (final theme in ThemeRegistry.all) {
    testWidgets('${theme.displayName} harness artifact', (tester) async {
      // A phone-sized deterministic surface, close to the reference device.
      // Tall enough to capture the whole harness including the navigation row,
      // so nothing that needs reviewing is cropped out of the artifact.
      await tester.binding.setSurfaceSize(const Size(412, 2000));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: toThemeData(theme),
          home: ThemeHarnessScreen(
            selectedThemeId: theme.id,
            onThemeSelected: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      await expectLater(
        find.byType(ThemeHarnessScreen),
        matchesGoldenFile('goldens/${theme.id}.png'),
      );
    });
  }
}
