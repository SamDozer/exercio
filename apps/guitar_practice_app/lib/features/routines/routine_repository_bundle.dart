import 'package:practice_core/practice_core.dart';

/// The repository contracts the routine feature needs, passed as one object.
///
/// View-models depend on this rather than on `practice_data`: the UI layer
/// never sees drift, and swapping the persistence implementation touches
/// nothing above this line.
class RoutineRepositories {
  const RoutineRepositories({
    required this.content,
    required this.catalog,
    this.recent,
    this.atomically = _directly,
  });

  final ContentRepository content;

  /// Tags and catalog associations. Separate because they are relationships
  /// around content rather than the content itself.
  final CatalogRepository catalog;

  /// The user's own exercises, ordered by how likely they are to be wanted.
  ///
  /// Optional: a picker without it simply offers no recents, which is what
  /// isolated editing tests want.
  final RecentExerciseQuery? recent;

  /// Runs several writes as one: all of them happen, or none do.
  ///
  /// Without a database behind it, it simply runs them.
  final Future<T> Function<T>(Future<T> Function() writes) atomically;

  static Future<T> _directly<T>(Future<T> Function() writes) => writes();
}
