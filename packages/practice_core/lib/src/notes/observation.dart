import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// 'What did I notice?' — e.g. 'Third finger loses strength around 125 BPM.'
///
/// Distinct from [PracticeDetail], which records what was practised rather than
/// what was observed.
@immutable
class Observation {
  const Observation({
    required this.id,
    required this.sessionRunId,
    required this.exerciseNameSnapshot,
    required this.text,
    required this.practiceLocalDate,
    required this.lifecycle,
    this.exerciseId,
    this.exerciseAttemptId,
    this.bpmAtTime,
  });

  final String id;
  final String sessionRunId;
  final String? exerciseId;
  final String? exerciseAttemptId;
  final String exerciseNameSnapshot;
  final String text;
  final int? bpmAtTime;
  final DateTime practiceLocalDate;
  final Lifecycle lifecycle;
}
