import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/l10n/l10n.dart';

import '../support/bundled_fonts.dart';
import 'tour.dart';

/// Nothing overflows on the smallest phone, at normal and at double text size.
///
/// Spread over several files because files run at the same time.
void testFits(List<String> languages) {
  setUpAll(loadBundledFonts);
  tearDown(() => currentL10n = lookupAppLocalizations(const Locale('en')));

  for (final language in languages) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('$language fits a small phone at ${scale}x text',
          (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);

        final problems = <String>[];
        var last = '';
        // Names the widget as well: "overflowed by 12 pixels" alone is no help.
        final report = FlutterError.onError!;
        addTearDown(() => FlutterError.onError = report);
        FlutterError.onError = (details) => problems.add(
              'after $last: ${details.exceptionAsString().split('\n').first} '
              '${RegExp(r'\w+\.dart:\d+').firstMatch('$details')?[0]}',
            );
        await openApp(tester, language: language);
        try {
          await tour(tester, (screen) async {
            last = screen;
          });
        } on Object catch (error, stack) {
          problems.add('stopped after $last: $error\n$stack');
        }
        FlutterError.onError = report;
        expect(problems.toSet(), isEmpty);
      });
    }
  }
}
