import 'package:meta/meta.dart';

/// Mutation metadata carried by editable content and user-authored text.
///
/// Machine-recorded history does NOT carry this — see Method §3.2.
@immutable
class Lifecycle {
  const Lifecycle({
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.revision,
    this.deletedAtUtc,
  });

  /// A freshly created entity: revision 1, never touched, not deleted.
  factory Lifecycle.initial(DateTime nowUtc) => Lifecycle(
        createdAtUtc: nowUtc,
        updatedAtUtc: nowUtc,
        revision: 1,
      );

  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final DateTime? deletedAtUtc;
  final int revision;

  bool get isDeleted => deletedAtUtc != null;

  /// Records an edit: bumps the revision and the update time.
  Lifecycle touched(DateTime nowUtc) => Lifecycle(
        createdAtUtc: createdAtUtc,
        updatedAtUtc: nowUtc,
        deletedAtUtc: deletedAtUtc,
        revision: revision + 1,
      );

  /// Soft-deletes: history referencing this entity stays readable.
  Lifecycle deleted(DateTime nowUtc) => Lifecycle(
        createdAtUtc: createdAtUtc,
        updatedAtUtc: nowUtc,
        deletedAtUtc: nowUtc,
        revision: revision + 1,
      );

  /// Undoes a soft delete, keeping the original creation time.
  ///
  /// Possible only because deletion is soft: the row was never gone, so undo
  /// restores the same entity rather than a copy wearing its name.
  Lifecycle restored(DateTime nowUtc) => Lifecycle(
        createdAtUtc: createdAtUtc,
        updatedAtUtc: nowUtc,
        revision: revision + 1,
      );

  @override
  bool operator ==(Object other) =>
      other is Lifecycle &&
      other.createdAtUtc == createdAtUtc &&
      other.updatedAtUtc == updatedAtUtc &&
      other.deletedAtUtc == deletedAtUtc &&
      other.revision == revision;

  @override
  int get hashCode =>
      Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc, revision);
}
