import 'package:practice_data/practice_data.dart';

/// The shape schema v1 actually had, applied to an open database.
Future<void> downgradeToV1(PracticeDatabase db) async {
  await db.customStatement('DROP TABLE settings_rows;');
  await db.customStatement(
    'CREATE TABLE settings_rows ('
    'id INTEGER NOT NULL, '
    'section_completion_mode TEXT NOT NULL, '
    'theme_id TEXT NOT NULL, '
    'keep_screen_on INTEGER NOT NULL, '
    'PRIMARY KEY (id));',
  );
  for (final drop in [
    'DROP TABLE IF EXISTS active_session;',
    'ALTER TABLE exercises DROP COLUMN difficulty;',
    'ALTER TABLE exercises DROP COLUMN video_url;',
    'ALTER TABLE exercises DROP COLUMN video_label;',
    'ALTER TABLE section_templates DROP COLUMN catalog_category_id;',
    'ALTER TABLE section_templates DROP COLUMN catalog_topic_id;',
    'ALTER TABLE attempt_assessments DROP COLUMN fatigue_rating;',
    'ALTER TABLE attempt_assessments DROP COLUMN quality_score;',
    'DROP TABLE IF EXISTS exercise_topics;',
    'DROP TABLE IF EXISTS exercise_tags;',
    'DROP TABLE IF EXISTS practice_tags;',
    'DROP TABLE IF EXISTS profile_styles;',
    'DROP TABLE IF EXISTS profile_inspiration_traits;',
    'DROP TABLE IF EXISTS profile_inspirations;',
    'DROP TABLE IF EXISTS guitar_dna_profiles;',
  ]) {
    await db.customStatement(drop);
  }
  // Dropping the table took the settings with it, so put a row back in the shape
  // v1 stored it. A real v1 install had this row.
  await db.customStatement(
    'INSERT INTO settings_rows '
    '(id, section_completion_mode, theme_id, keep_screen_on) '
    "VALUES (1, 'autoAdvance', 'prism_echo', 1);",
  );

  await db.customStatement('PRAGMA user_version = 1;');
}

/// Removes only what schema v5 and later added, leaving a Stage 10.5 database.
Future<void> downgradeToV4(PracticeDatabase db) async {
  for (final drop in [
    'DROP TABLE IF EXISTS active_session;',
    'DROP TABLE IF EXISTS profile_styles;',
    'DROP TABLE IF EXISTS profile_inspiration_traits;',
    'DROP TABLE IF EXISTS profile_inspirations;',
    'DROP TABLE IF EXISTS guitar_dna_profiles;',
    'ALTER TABLE settings_rows DROP COLUMN language;',
  ]) {
    await db.customStatement(drop);
  }
  await db.customStatement('PRAGMA user_version = 4;');
}

/// Removes only what schema v8 added: the shape of 0.3.0.
Future<void> downgradeToV7(PracticeDatabase db) async {
  await db.customStatement('ALTER TABLE settings_rows DROP COLUMN language;');
  await db.customStatement('PRAGMA user_version = 7;');
}

/// Removes only what schemas v7 and v8 added: the shape of release 0.2.1.
Future<void> downgradeToV6(PracticeDatabase db) async {
  await downgradeToV7(db);
  for (final column in [
    'guitar',
    'played_with',
    'clean_skills',
    'problem',
    'coming_up',
    'current_song',
    'back_after_break',
    'stretches_bother',
    'practice_way',
  ]) {
    await db.customStatement(
      'ALTER TABLE guitar_dna_profiles DROP COLUMN $column;',
    );
  }
  await db.customStatement('PRAGMA user_version = 6;');
}

/// Removes only what schemas v6 to v8 added: releases 0.1 and 0.2.
Future<void> downgradeToV5(PracticeDatabase db) async {
  await downgradeToV6(db);
  await db.customStatement('DROP TABLE IF EXISTS active_session;');
  await db.customStatement('PRAGMA user_version = 5;');
}
