import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../database/practice_database.dart';

/// Drift-backed tags and catalog associations.
///
/// The catalog itself is bundled code, not rows: only the *links* from a user's
/// exercises to it are stored, which is why there is no `practice_topics`
/// table to keep in step with the app.
class DriftCatalogRepository implements CatalogRepository {
  DriftCatalogRepository(this._db);

  final PracticeDatabase _db;
  static const _uuid = Uuid();

  @override
  Future<List<PracticeTag>> listTags() async {
    final rows = await (_db.select(_db.practiceTags)
          ..orderBy([(t) => OrderingTerm.asc(t.normalizedName)]))
        .get();
    return rows.map(_toTag).toList();
  }

  @override
  Future<PracticeTag> ensureTag(String displayName) async {
    final normalized = PracticeTag.normalize(displayName);
    if (normalized.isEmpty) {
      throw ArgumentError.value(displayName, 'displayName', 'Tag is empty');
    }

    // Matched on the normalised form, so 'Metal', 'metal' and 'METAL' resolve
    // to the one tag rather than three.
    final existing = await (_db.select(_db.practiceTags)
          ..where((t) => t.normalizedName.equals(normalized)))
        .getSingleOrNull();
    if (existing != null) return _toTag(existing);

    final tag = PracticeTagRow(
      id: _uuid.v4(),
      displayName: displayName.trim(),
      normalizedName: normalized,
    );
    await _db.into(_db.practiceTags).insert(tag);
    return _toTag(tag);
  }

  @override
  Future<List<PracticeTag>> tagsFor(String exerciseId) async {
    final rows = await _db.customSelect(
      'SELECT t.* FROM practice_tags t '
      'JOIN exercise_tags x ON x.tag_id = t.id '
      'WHERE x.exercise_id = ? ORDER BY t.normalized_name;',
      variables: [Variable.withString(exerciseId)],
      readsFrom: {_db.practiceTags, _db.exerciseTags},
    ).get();

    return [
      for (final row in rows)
        PracticeTag(
          id: row.read<String>('id'),
          displayName: row.read<String>('display_name'),
        ),
    ];
  }

  @override
  Future<void> setTagsFor(String exerciseId, List<String> displayNames) async {
    // One transaction: a half-applied tag edit would show the user a set they
    // never chose.
    await _db.transaction(() async {
      await (_db.delete(_db.exerciseTags)
            ..where((t) => t.exerciseId.equals(exerciseId)))
          .go();

      final seen = <String>{};
      for (final name in displayNames) {
        final normalized = PracticeTag.normalize(name);
        // Typing 'Metal' and 'metal' into one exercise is one tag, not two.
        if (normalized.isEmpty || !seen.add(normalized)) continue;

        final tag = await ensureTag(name);
        await _db.into(_db.exerciseTags).insert(
              ExerciseTagRow(exerciseId: exerciseId, tagId: tag.id),
              mode: InsertMode.insertOrIgnore,
            );
      }
    });
  }

  @override
  Future<List<String>> topicsFor(String exerciseId) async {
    final rows = await (_db.select(_db.exerciseTopics)
          ..where((t) => t.exerciseId.equals(exerciseId))
          ..orderBy([(t) => OrderingTerm.asc(t.topicId)]))
        .get();
    return rows.map((row) => row.topicId).toList();
  }

  @override
  Future<void> setTopicsFor(String exerciseId, List<String> topicIds) async {
    await _db.transaction(() async {
      await (_db.delete(_db.exerciseTopics)
            ..where((t) => t.exerciseId.equals(exerciseId)))
          .go();

      for (final topicId in topicIds.toSet()) {
        if (topicId.trim().isEmpty) continue;
        await _db.into(_db.exerciseTopics).insert(
              ExerciseTopicRow(exerciseId: exerciseId, topicId: topicId),
              mode: InsertMode.insertOrIgnore,
            );
      }
    });
  }

  @override
  Future<List<String>> exerciseIdsForTopic(String topicId) async {
    final rows = await (_db.select(_db.exerciseTopics)
          ..where((t) => t.topicId.equals(topicId)))
        .get();
    return rows.map((row) => row.exerciseId).toList();
  }

  @override
  Future<List<String>> exerciseIdsForTags(List<String> displayNames) async {
    final normalized = [
      for (final name in displayNames)
        if (PracticeTag.normalize(name).isNotEmpty) PracticeTag.normalize(name),
    ];
    if (normalized.isEmpty) return const [];

    final placeholders = List.filled(normalized.length, '?').join(',');
    final rows = await _db.customSelect(
      'SELECT DISTINCT x.exercise_id AS id FROM exercise_tags x '
      'JOIN practice_tags t ON t.id = x.tag_id '
      'WHERE t.normalized_name IN ($placeholders);',
      variables: [for (final name in normalized) Variable.withString(name)],
      readsFrom: {_db.practiceTags, _db.exerciseTags},
    ).get();

    return rows.map((row) => row.read<String>('id')).toList();
  }

  PracticeTag _toTag(PracticeTagRow row) =>
      PracticeTag(id: row.id, displayName: row.displayName);
}
