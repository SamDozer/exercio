import 'package:meta/meta.dart';

import '../notes/attempt_assessment.dart';
import '../notes/practice_detail.dart';
import 'exercise_attempt.dart';
import 'section_run.dart';
import 'session_run.dart';

/// Everything one finished session writes, in one piece.
///
/// Exists so completion is **atomic**. Writing the machine history and then the
/// ratings gathered during the session as separate statements has two costs:
/// every extra statement is another commit on the End Session path, and a
/// process death between them leaves a session whose attempts exist but whose
/// ratings do not.
///
/// This is only the *initial* save. Assessments and practice details remain
/// separately editable afterwards — reviewing history still writes them one at
/// a time, because that is a user action rather than a session ending.
/// Observations are never part of this: they are authored later, in review.
@immutable
class CompletedSession {
  const CompletedSession({
    required this.run,
    required this.sectionRuns,
    required this.attempts,
    this.assessments = const [],
    this.details = const [],
  });

  final SessionRun run;
  final List<SectionRun> sectionRuns;

  /// Machine facts. Append-only, and never rewritten by a later edit.
  final List<ExerciseAttempt> attempts;

  /// Ratings the user gave *during* the session. User-authored, so editable
  /// afterwards — but saved here so they cannot be lost by a crash.
  final List<AttemptAssessment> assessments;

  final List<PracticeDetail> details;

  int get writeCount =>
      1 + sectionRuns.length + attempts.length + assessments.length +
          details.length;
}
