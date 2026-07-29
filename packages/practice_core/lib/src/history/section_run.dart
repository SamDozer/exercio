import 'package:meta/meta.dart';

enum SectionRunStatus { completed, skipped, partial }

/// One section as actually practised. Immutable, append-only.
@immutable
class SectionRun {
  const SectionRun({
    required this.id,
    required this.sessionRunId,
    required this.sectionNameSnapshot,
    required this.position,
    required this.plannedDuration,
    required this.activeDuration,
    required this.pausedDuration,
    required this.status,
    this.sectionTemplateId,
  });

  final String id;
  final String sessionRunId;
  final String? sectionTemplateId;
  final String sectionNameSnapshot;
  final int position;
  final Duration plannedDuration;

  /// Accumulated across every visit to this section. Excludes paused time,
  /// includes overrun.
  final Duration activeDuration;

  final Duration pausedDuration;
  final SectionRunStatus status;

  /// Derived, never stored.
  Duration get overrun {
    final over = activeDuration - plannedDuration;
    return over.isNegative ? Duration.zero : over;
  }
}
