import 'package:practice_core/practice_core.dart';

/// The repository contracts the routine feature needs, passed as one object.
///
/// View-models depend on this rather than on `practice_data`: the UI layer
/// never sees drift, and swapping the persistence implementation touches
/// nothing above this line.
class RoutineRepositories {
  const RoutineRepositories({required this.content, required this.catalog});

  final ContentRepository content;

  /// Tags and catalog associations. Separate because they are relationships
  /// around content rather than the content itself.
  final CatalogRepository catalog;
}
