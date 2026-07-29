import 'package:meta/meta.dart';

/// How an attempt went, as judged by the user.
///
/// [unrated] is a normal, permanent state. Rating never blocks navigation, and
/// the absence of an assessment is exactly equivalent to [unrated].
enum AttemptOutcome { unrated, clean, shaky, failed }

/// The minimum an attempt contributes to progression: a tempo and a judgement.
///
/// There is no repetition or pass counting inside an attempt — one attempt is
/// one Start Focus -> Finish Focus cycle, judged as a whole.
@immutable
class AttemptRecord {
  const AttemptRecord({required this.outcome, this.bpmUsed});

  final int? bpmUsed;
  final AttemptOutcome outcome;
}
