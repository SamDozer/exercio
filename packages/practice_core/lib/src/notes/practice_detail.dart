import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// 'What exactly did I practise?' — e.g. 'Minor legato over 4 strings'.
///
/// Free text specific to one attempt, NOT a reusable sub-exercise hierarchy.
/// At most one per attempt.
@immutable
class PracticeDetail {
  const PracticeDetail({
    required this.id,
    required this.exerciseAttemptId,
    required this.text,
    required this.lifecycle,
  });

  final String id;
  final String exerciseAttemptId;
  final String text;
  final Lifecycle lifecycle;
}
