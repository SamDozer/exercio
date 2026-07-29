import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/app_dependencies.dart';
import 'package:guitar_practice_app/features/routines/routine_list_screen.dart';
import 'package:guitar_practice_app/main.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:practice_data/practice_data.dart';

void main() {
  testWidgets('the app boots into the routine list under the default theme',
      (tester) async {
    final dependencies = await AppDependencies.create(
      nowUtc: DateTime.utc(2026, 7, 29),
      databaseOverride: PracticeDatabase(NativeDatabase.memory()),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(GuitarPracticeApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(RoutineListScreen), findsOneWidget);

    final context = tester.element(find.byType(RoutineListScreen));
    expect(context.practiceTheme.id, 'studio_dark');
  });

  testWidgets('first launch shows the seeded example routine', (tester) async {
    final dependencies = await AppDependencies.create(
      nowUtc: DateTime.utc(2026, 7, 29),
      databaseOverride: PracticeDatabase(NativeDatabase.memory()),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(GuitarPracticeApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    expect(find.text('30 Minute Practice'), findsOneWidget);
  });
}
