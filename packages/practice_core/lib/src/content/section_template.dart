import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A section of a practice session template.
///
/// [name] is free text. Section kinds are deliberately NOT an enum: a user
/// wanting 'Sight Reading' must not need a developer or a migration.
@immutable
class SectionTemplate {
  const SectionTemplate({
    required this.id,
    required this.sessionTemplateId,
    required this.name,
    required this.plannedDuration,
    required this.position,
    required this.lifecycle,
    this.catalogCategoryId,
    this.catalogTopicId,
    this.description,
    this.notes,
  });

  final String id;
  final String sessionTemplateId;
  final String name;

  /// The only input to the section timer.
  final Duration plannedDuration;

  final int position;
  final String? description;
  final String? notes;
  /// Which catalog entry suggested this section, if any.
  ///
  /// Provenance, never behaviour: nothing branches on it. Null is normal — a
  /// section the user simply typed has no catalog association and needs none.
  final String? catalogCategoryId;
  final String? catalogTopicId;

  final Lifecycle lifecycle;
}
