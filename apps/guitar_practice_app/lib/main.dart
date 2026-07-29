import 'package:flutter/material.dart';

import 'harness/theme_harness.dart';

void main() {
  runApp(const GuitarPracticeApp());
}

/// Composition root.
///
/// TEMPORARY (Stage 4): the app currently renders the theme harness, which
/// exists only to verify the theme foundation. Real screens replace it from
/// Stage 6 onward, and the harness is deleted then.
class GuitarPracticeApp extends StatelessWidget {
  const GuitarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) => const ThemeHarnessApp();
}
