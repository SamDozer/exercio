import 'package:meta/meta.dart';

/// One of the user's own exercises, as a picker shows it.
///
/// [lastUsedAtUtc] is **derived** from attempt history, never stored on the
/// exercise. An exercise has no `lastUsedAt` column precisely because deleting
/// a session would then leave a lie behind.
@immutable
class RecentExercise {
  const RecentExercise({
    required this.id,
    required this.name,
    this.lastUsedAtUtc,
    this.matchesCategory = false,
  });

  final String id;
  final String name;

  /// When it was last practised, or null if it never has been.
  final DateTime? lastUsedAtUtc;

  /// Whether it belongs to the category that was asked about.
  ///
  /// Surfaced rather than filtered on, so a picker can show the few relevant
  /// ones first and still say plainly where the rest came from.
  final bool matchesCategory;

  bool get hasBeenPractised => lastUsedAtUtc != null;
}

/// A window onto the exercise library, plus how big the library actually is.
@immutable
class RecentExercisePage {
  const RecentExercisePage({required this.items, required this.total});

  static const empty = RecentExercisePage(items: [], total: 0);

  /// At most the requested limit, best first.
  final List<RecentExercise> items;

  /// How many there are in all, so a picker can offer "Show all 19" without
  /// fetching nineteen rows to count them.
  final int total;

  bool get hasMore => total > items.length;
}

/// The user's own exercises, ordered by how likely they are to be wanted.
///
/// Exists so no widget ever scans attempt history itself. Ordering is
/// category relevance first, then most recently practised, then name — the
/// last of these only so the order is stable rather than arbitrary.
abstract interface class RecentExerciseQuery {
  /// The most likely exercises for a section, and the library total.
  ///
  /// [categoryId] is the section's catalog classification, when it has one.
  /// Exercises relevant to it come first; the rest follow, marked.
  Future<RecentExercisePage> recentExercises({
    String? categoryId,
    required int limit,
  });

  /// Name search across the library, in the same relevance order.
  ///
  /// Separate from [recentExercises] because searching is not a longer version
  /// of browsing: a typed query must reach an exercise that browsing would
  /// never have shown.
  Future<List<RecentExercise>> searchExercises(
    String query, {
    String? categoryId,
    int limit = 100,
  });
}
