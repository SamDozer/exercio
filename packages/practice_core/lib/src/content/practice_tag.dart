import 'package:meta/meta.dart';

/// A user-defined label on an exercise.
///
/// Free-form and never hard-coded: "Metal", "Fusion", "Tuesday" and "warmup"
/// are all equally valid. The application ships no genre list and branches on
/// no tag.
@immutable
class PracticeTag {
  const PracticeTag({
    required this.id,
    required this.displayName,
  });

  final String id;

  /// Exactly what the user typed, including their capitalisation.
  final String displayName;

  /// The form uniqueness is judged on.
  ///
  /// "Metal", "metal" and "METAL" are one tag — the user is labelling, not
  /// creating three categories.
  String get normalizedName => normalize(displayName);

  static String normalize(String name) => name.trim().toLowerCase();

  /// Whether [name] is usable as a tag at all.
  static bool isValid(String name) => normalize(name).isNotEmpty;
}

/// The many-to-many link between an exercise and a catalog topic.
///
/// "Techniques trained": one exercise may drill alternate picking, string
/// crossing and synchronisation at once. Kept separate from free-form tags,
/// because a topic is shared taxonomy and a tag is the user's own word.
///
/// The link survives renaming the exercise, because it names the topic by its
/// stable id rather than by either display name.
@immutable
class ExerciseTopicLink {
  const ExerciseTopicLink({
    required this.exerciseId,
    required this.topicId,
  });

  final String exerciseId;

  /// A `PracticeCatalog` topic id, e.g. `topic:picking:alternate-picking`.
  final String topicId;
}
