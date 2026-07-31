import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Recent exercises, computed from history rather than remembered.
///
/// Two statements per call, never one per exercise: the "last practised" times
/// arrive as a single grouped join, and relevance as two EXISTS clauses. A
/// library of a thousand exercises costs the same number of round trips as a
/// library of three.
class DriftRecentExerciseQuery implements RecentExerciseQuery {
  DriftRecentExerciseQuery(this._db);

  final PracticeDatabase _db;

  @override
  Future<RecentExercisePage> recentExercises({
    String? categoryId,
    required int limit,
  }) async {
    if (limit <= 0) {
      return RecentExercisePage(items: const [], total: await _total());
    }

    final items = await _select(
      categoryId: categoryId,
      limit: limit,
      nameLike: null,
    );
    return RecentExercisePage(items: items, total: await _total());
  }

  @override
  Future<List<RecentExercise>> searchExercises(
    String query, {
    String? categoryId,
    int limit = 100,
  }) {
    final needle = query.trim();
    return _select(
      categoryId: categoryId,
      limit: limit,
      // An empty search is the whole library, not nothing: the caller decides
      // whether an empty box means "show everything" or "show nothing".
      nameLike: needle.isEmpty ? null : '%${_escapeLike(needle)}%',
    );
  }

  Future<int> _total() async {
    final row = await _db.customSelect(
      'SELECT COUNT(*) AS c FROM exercises WHERE deleted_at_utc IS NULL;',
      readsFrom: {_db.exercises},
    ).getSingle();
    return row.read<int>('c');
  }

  Future<List<RecentExercise>> _select({
    required String? categoryId,
    required int limit,
    required String? nameLike,
  }) async {
    // The catalog knows which topics belong to a category; the database only
    // stores topic ids. Resolving the membership here keeps the mapping in one
    // place and makes "Triads" under Chords different from "Triads" under
    // Fretboard Knowledge — ids are compared, never names.
    final topicIds = categoryId == null
        ? const <String>[]
        : [for (final topic in PracticeCatalog.topicsIn(categoryId)) topic.id];

    final variables = <Variable<Object>>[];
    final String relevance;

    if (categoryId == null) {
      relevance = '0';
    } else {
      final placeholders = List.filled(topicIds.length, '?').join(', ');
      // Two routes to relevance, both existing Stage 10.5 relationships: the
      // exercise is linked to a topic in this category, or it already sits in
      // a section classified under it.
      relevance = '''
CASE WHEN EXISTS (
       SELECT 1 FROM exercise_topics t
       WHERE t.exercise_id = e.id
         ${topicIds.isEmpty ? 'AND 0' : 'AND t.topic_id IN ($placeholders)'}
     )
     OR EXISTS (
       SELECT 1 FROM exercise_slots s
       JOIN section_templates st ON st.id = s.section_template_id
       WHERE s.exercise_id = e.id
         AND s.deleted_at_utc IS NULL
         AND st.deleted_at_utc IS NULL
         AND st.catalog_category_id = ?
     )
     THEN 1 ELSE 0 END''';
      for (final id in topicIds) {
        variables.add(Variable.withString(id));
      }
      variables.add(Variable.withString(categoryId));
    }

    final nameFilter = nameLike == null ? '' : "AND e.name LIKE ? ESCAPE '\\'";
    if (nameLike != null) variables.add(Variable.withString(nameLike));
    variables.add(Variable.withInt(limit));

    final rows = await _db.customSelect(
      '''
SELECT e.id AS id, e.name AS name, used.last_used AS last_used,
       $relevance AS relevant
FROM exercises e
LEFT JOIN (
  SELECT exercise_id, MAX(started_at_utc) AS last_used
  FROM exercise_attempts
  WHERE exercise_id IS NOT NULL
  GROUP BY exercise_id
) used ON used.exercise_id = e.id
WHERE e.deleted_at_utc IS NULL $nameFilter
-- NULL sorts last under DESC in SQLite, so never-practised exercises fall
-- below practised ones instead of above them.
ORDER BY relevant DESC, last_used DESC, e.name ASC
LIMIT ?;
''',
      variables: variables,
      readsFrom: {
        _db.exercises,
        _db.exerciseAttempts,
        _db.exerciseTopics,
        _db.exerciseSlots,
        _db.sectionTemplates,
      },
    ).get();

    return [
      for (final row in rows)
        RecentExercise(
          id: row.read<String>('id'),
          name: row.read<String>('name'),
          lastUsedAtUtc: switch (row.read<int?>('last_used')) {
            final int stored => fromStoredTime(stored),
            null => null,
          },
          matchesCategory: row.read<int>('relevant') == 1,
        ),
    ];
  }

  /// A name containing `%` or `_` must match itself, not act as a wildcard.
  static String _escapeLike(String value) => value
      .replaceAll('\\', '\\\\')
      .replaceAll('%', '\\%')
      .replaceAll('_', '\\_');
}
