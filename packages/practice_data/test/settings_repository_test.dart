import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftSettingsRepository settings;

  setUp(() {
    db = newTestDatabase();
    settings = DriftSettingsRepository(db);
  });

  tearDown(() => db.close());

  test('a fresh install gets the product defaults', () async {
    final loaded = await settings.load();

    expect(loaded.sectionCompletionMode, SectionCompletionMode.manual);
    expect(loaded.keepScreenOn, isTrue);
    expect(loaded.themeId, 'default');
  });

  test('settings round trip', () async {
    await settings.save(
      const AppSettings(
        sectionCompletionMode: SectionCompletionMode.autoAdvance,
        themeId: 'woodshed',
        keepScreenOn: false,
      ),
    );

    final loaded = await settings.load();

    expect(loaded.sectionCompletionMode, SectionCompletionMode.autoAdvance);
    expect(loaded.themeId, 'woodshed');
    expect(loaded.keepScreenOn, isFalse);
  });

  test('the language is optional and can be cleared again', () async {
    expect((await settings.load()).language, isNull);
    await settings.save(const AppSettings(language: 'ar', themeId: 'a'));
    final saved = await settings.load();
    expect(saved.language, 'ar');
    expect(saved.copyWith(themeId: 'b').language, 'ar');

    await settings.save(saved.copyWith(language: () => null));
    expect((await settings.load()).language, isNull);
    expect((await settings.load()).themeId, 'a');
  });

  test('saving twice updates the single row rather than adding one', () async {
    await settings.save(const AppSettings(themeId: 'a'));
    await settings.save(const AppSettings(themeId: 'b'));

    final count =
        await db.customSelect('SELECT COUNT(*) AS c FROM settings_rows;').getSingle();
    expect(count.read<int>('c'), 1);
    expect((await settings.load()).themeId, 'b');
  });

  test('an unreadable completion mode falls back to manual, never automation',
      () async {
    await settings.save(const AppSettings());
    await db.customStatement(
      "UPDATE settings_rows SET section_completion_mode = 'nonsense';",
    );

    expect((await settings.load()).sectionCompletionMode,
        SectionCompletionMode.manual);
  });
}
