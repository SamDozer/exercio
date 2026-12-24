import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

/// Older versions could give two rows one position. They must still come back
/// in the same order every time.
void main() {
  late PracticeDatabase db;
  late DriftContentRepository content;

  setUp(() async {
    db = newTestDatabase();
    content = DriftContentRepository(db);
    await content.saveSessionTemplate(testTemplate());
  });
  tearDown(() => db.close());

  final early = Lifecycle.initial(testNow);
  final late = Lifecycle.initial(testNow.add(const Duration(minutes: 1)));

  test('sections in one place list by age, then id', () async {
    for (final (id, life) in [('a', late), ('c', early), ('b', early)]) {
      await content.saveSection(
        SectionTemplate(
          id: id,
          sessionTemplateId: 'tpl-1',
          name: id,
          plannedDuration: Duration.zero,
          position: 2,
          lifecycle: life,
        ),
      );
    }
    final sections = await content.listSections('tpl-1');
    expect(sections.map((s) => s.id), ['b', 'c', 'a']);
  });

  test('exercises in one place list by age, then id', () async {
    await content.saveSection(testSection());
    await content.saveExercise(testExercise());
    for (final (id, life) in [('a', late), ('c', early), ('b', early)]) {
      await content.saveSlot(
        ExerciseSlot(
          id: id,
          sectionTemplateId: 'sec-1',
          exerciseId: 'ex-1',
          position: 2,
          lifecycle: life,
        ),
      );
    }
    final slots = await content.listSlots('sec-1');
    expect(slots.map((s) => s.id), ['b', 'c', 'a']);
  });
}
