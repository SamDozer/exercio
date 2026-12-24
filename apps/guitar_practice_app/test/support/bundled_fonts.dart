import 'dart:io';

import 'package:flutter/services.dart';

/// Bundled fonts are not registered in the test binding by default, so text
/// would render as boxes. Loading them makes the artifacts show the real faces.
Future<void> loadBundledFonts() async {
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
