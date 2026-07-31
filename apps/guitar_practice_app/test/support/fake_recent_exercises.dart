import 'package:practice_core/practice_core.dart';

/// A stand-in library, so picker tests are about the picker.
///
/// Counts every call, because "does the collapsed picker avoid loading
/// nineteen rows?" is a question about what was asked for, not about what was
/// drawn.
class FakeRecentExerciseQuery implements RecentExerciseQuery {
  FakeRecentExerciseQuery(this.exercises);

  /// The whole library, already in the order the real query would return it
  /// for an unscoped request.
  final List<RecentExercise> exercises;

  final List<int> requestedLimits = [];
  final List<String?> requestedCategories = [];
  final List<String> searches = [];

  /// Simulates the query layer failing, to prove recents are a convenience.
  bool throwOnLoad = false;

  /// Builds a library of [count] exercises, alternating category relevance.
  factory FakeRecentExerciseQuery.of(int count, {String? matchingCategory}) {
    return FakeRecentExerciseQuery([
      for (var i = 0; i < count; i++)
        RecentExercise(
          id: 'ex-$i',
          name: 'Exercise ${i.toString().padLeft(2, '0')}',
          lastUsedAtUtc: DateTime.utc(2026, 7, 30).subtract(Duration(days: i)),
          matchesCategory: matchingCategory != null && i.isEven,
        ),
    ]);
  }

  @override
  Future<RecentExercisePage> recentExercises({
    String? categoryId,
    required int limit,
  }) async {
    requestedLimits.add(limit);
    requestedCategories.add(categoryId);
    if (throwOnLoad) throw StateError('history unreadable');

    final ordered = categoryId == null
        ? exercises
        : [
            ...exercises.where((e) => e.matchesCategory),
            ...exercises.where((e) => !e.matchesCategory),
          ];
    return RecentExercisePage(
      items: ordered.take(limit).toList(),
      total: exercises.length,
    );
  }

  @override
  Future<List<RecentExercise>> searchExercises(
    String query, {
    String? categoryId,
    int limit = 100,
  }) async {
    searches.add(query);
    final needle = query.trim().toLowerCase();
    return [
      for (final exercise in exercises)
        if (needle.isEmpty || exercise.name.toLowerCase().contains(needle))
          exercise,
    ].take(limit).toList();
  }
}
