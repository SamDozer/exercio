import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A free note about a whole session. User-authored, editable, soft-deletable.
@immutable
class SessionNote {
  const SessionNote({
    required this.id,
    required this.sessionRunId,
    required this.text,
    required this.lifecycle,
  });

  final String id;
  final String sessionRunId;
  final String text;
  final Lifecycle lifecycle;
}
