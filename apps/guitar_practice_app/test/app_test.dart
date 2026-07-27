import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/main.dart';

void main() {
  testWidgets('app boots and shows its placeholder title', (tester) async {
    await tester.pumpWidget(const GuitarPracticeApp());
    expect(find.text('Guitar Practice'), findsOneWidget);
  });
}
