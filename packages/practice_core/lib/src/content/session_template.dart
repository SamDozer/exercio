import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A reusable practice session. Total duration is derived from its sections and
/// is never stored.
@immutable
class SessionTemplate {
  const SessionTemplate({
    required this.id,
    required this.name,
    required this.lifecycle,
    this.description,
  });

  final String id;
  final String name;
  final String? description;
  final Lifecycle lifecycle;
}
