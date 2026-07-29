import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/main.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';

void main() {
  testWidgets('the app boots and renders under the default theme',
      (tester) async {
    await tester.pumpWidget(const GuitarPracticeApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    // Stage 4 boots into the temporary theme harness.
    final context = tester.element(find.byKey(const Key('harness.timer')));
    expect(context.practiceTheme.id, 'studio_dark');
  });
}
