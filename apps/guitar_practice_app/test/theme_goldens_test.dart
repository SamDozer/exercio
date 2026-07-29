@Tags(['golden'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/harness/theme_harness.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';

/// Renders the harness for every theme to a PNG, for human visual review.
///
/// Regenerate with:
///   flutter test test/theme_goldens_test.dart --update-goldens
///
/// These are review artifacts rather than strict pixel-regression gates — they
/// exist so font differences, timer readability, progress styling and state
/// distinction can be checked by eye without touching a device.

/// Bundled fonts are not registered in the test binding by default, so text
/// would render as boxes. Loading them makes the artifacts show the real faces.
Future<void> _loadBundledFonts() async {
  const families = <String, List<String>>{
    'Manrope': ['Manrope[wght].ttf'],
    'Space Grotesk': ['SpaceGrotesk[wght].ttf'],
    'Cormorant': ['Cormorant[wght].ttf'],
    'Orbitron': ['Orbitron[wght].ttf'],
    'Bodoni Moda': ['BodoniModa[opsz,wght].ttf'],
    'Rajdhani': ['Rajdhani-Regular.ttf', 'Rajdhani-SemiBold.ttf'],
    'Press Start 2P': ['PressStart2P-Regular.ttf'],
  };

  for (final entry in families.entries) {
    final loader = FontLoader(entry.key);
    for (final file in entry.value) {
      final path = 'assets/fonts/$file';
      final bytes = await File(path).readAsBytes();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  // Without this the semantic state icons render as empty boxes, which would
  // hide exactly the icon+label distinction these artifacts exist to verify.
  final iconFile = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? 'C:/src/flutter'}'
    '/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
  );
  if (iconFile.existsSync()) {
    final loader = FontLoader('MaterialIcons')
      ..addFont(
        Future.value(ByteData.sublistView(await iconFile.readAsBytes())),
      );
    await loader.load();
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadBundledFonts();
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
