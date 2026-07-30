import 'package:meta/meta.dart';

import 'focus_state.dart';
import 'section_progress.dart';

enum SessionStatus { idle, running, paused, awaitingAdvance, finished }

/// Applies to SECTIONS only. It never switches exercises, and never interrupts
/// a running attempt. Manual is the default.
enum SectionCompletionMode { manual, autoAdvance }

@immutable
class SessionState {
  const SessionState({
    required this.status,
    required this.templateId,
    required this.templateName,
    required this.sections,
    required this.currentIndex,
    required this.completionMode,
    required this.autoAdvancePending,
    required this.focus,
    this.startedAtUtc,
  });

  factory SessionState.notStarted({
    required String templateId,
    required String templateName,
    required List<SectionProgress> sections,
    SectionCompletionMode completionMode = SectionCompletionMode.manual,
  }) {
    return SessionState(
      status: SessionStatus.idle,
      templateId: templateId,
      templateName: templateName,
      sections: List.unmodifiable(sections),
      currentIndex: 0,
      completionMode: completionMode,
      autoAdvancePending: false,
      focus: const FocusState.idle(),
    );
  }

  final SessionStatus status;
  final String templateId;
  final String templateName;
  final List<SectionProgress> sections;
  final int currentIndex;
  final SectionCompletionMode completionMode;

  /// Set when an auto-advance fired while an attempt was running. Performed
  /// when the attempt finishes.
  final bool autoAdvancePending;

  /// Focus is scoped to the current section and resets on every section change.
  final FocusState focus;

  final DateTime? startedAtUtc;

  SectionProgress get currentSection => sections[currentIndex];

  bool get isLastSection => currentIndex == sections.length - 1;
  bool get isFirstSection => currentIndex <= 0;

  /// Whether navigation is possible at all in this state.
  ///
  /// Derived here so the reducer, the controller and the UI cannot disagree
  /// about it — three separate opinions is what made the transport unreliable.
  bool get isNavigable =>
      status != SessionStatus.idle && status != SessionStatus.finished;

  bool get canGoNext =>
      isNavigable && sections.isNotEmpty && currentIndex + 1 < sections.length;

  bool get canGoPrevious =>
      isNavigable && sections.isNotEmpty && currentIndex > 0;

  /// Whether [index] names a section that can be moved to.
  bool canGoToSection(int index) =>
      isNavigable &&
      index >= 0 &&
      index < sections.length &&
      index != currentIndex;

  Duration get plannedDuration => sections.fold(
        Duration.zero,
        (total, section) => total + section.plannedDuration,
      );

  /// Session totals are DERIVED by summing sections. Two sources for one number
  /// would eventually disagree.
  Duration activeAt(Duration now) => sections.fold(
        Duration.zero,
        (total, section) => total + section.activeAt(now),
      );

  Duration pausedAt(Duration now) => sections.fold(
        Duration.zero,
        (total, section) => total + section.pausedAt(now),
      );

  SessionState copyWith({
    SessionStatus? status,
    List<SectionProgress>? sections,
    int? currentIndex,
    SectionCompletionMode? completionMode,
    bool? autoAdvancePending,
    FocusState? focus,
    DateTime? startedAtUtc,
  }) {
    return SessionState(
      status: status ?? this.status,
      templateId: templateId,
      templateName: templateName,
      sections: sections ?? this.sections,
      currentIndex: currentIndex ?? this.currentIndex,
      completionMode: completionMode ?? this.completionMode,
      autoAdvancePending: autoAdvancePending ?? this.autoAdvancePending,
      focus: focus ?? this.focus,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
    );
  }

  SessionState withSection(int index, SectionProgress section) {
    final list = List<SectionProgress>.of(sections);
    list[index] = section;
    return copyWith(sections: List.unmodifiable(list));
  }
}
