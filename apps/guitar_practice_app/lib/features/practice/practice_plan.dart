import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

/// One exercise placement, resolved for practice.
@immutable
class PlannedExercise {
  const PlannedExercise({
    required this.slot,
    required this.exercise,
    required this.config,
  });

  final ExerciseSlot slot;
  final Exercise exercise;
  final EffectiveExerciseConfig config;

  String get id => slot.id;
  String get name => exercise.name;
}

/// One section, resolved for practice.
@immutable
class PlannedSection {
  const PlannedSection({
    required this.section,
    required this.exercises,
  });

  final SectionTemplate section;
  final List<PlannedExercise> exercises;

  String get id => section.id;
  String get name => section.name;
  Duration get plannedDuration => section.plannedDuration;
  bool get hasExercises => exercises.isNotEmpty;
}

/// A routine loaded and resolved, ready to practise.
///
/// A **snapshot**: practising never mutates the template it came from. Editing
/// the routine later cannot change a session already in progress, and cannot
/// change history already recorded.
@immutable
class PracticePlan {
  const PracticePlan({required this.template, required this.sections});

  final SessionTemplate template;
  final List<PlannedSection> sections;

  String get routineName => template.name;

  Duration get plannedDuration => sections.fold(
        Duration.zero,
        (total, section) => total + section.plannedDuration,
      );

  int get exerciseCount =>
      sections.fold(0, (total, section) => total + section.exercises.length);

  bool get isPractisable => sections.isNotEmpty;

  /// Loads and resolves a routine from content storage.
  static Future<PracticePlan?> load(
    ContentRepository content,
    String routineId,
  ) async {
    final template = await content.findSessionTemplate(routineId);
    if (template == null) return null;

    final exercises = {
      for (final exercise in await content.listExercises()) exercise.id: exercise,
    };

    final sections = <PlannedSection>[];
    for (final section in await content.listSections(routineId)) {
      final planned = <PlannedExercise>[];

      for (final slot in await content.listSlots(section.id)) {
        final exercise = exercises[slot.exerciseId];
        // A slot whose exercise was deleted is skipped rather than practised
        // as a nameless placeholder.
        if (exercise == null) continue;

        planned.add(
          PlannedExercise(
            slot: slot,
            exercise: exercise,
            config: resolveExerciseConfig(exercise: exercise, slot: slot),
          ),
        );
      }

      sections.add(PlannedSection(section: section, exercises: planned));
    }

    return PracticePlan(template: template, sections: sections);
  }

  /// The initial reducer state for this plan.
  SessionState toSessionState({
    SectionCompletionMode completionMode = SectionCompletionMode.manual,
  }) {
    return SessionState.notStarted(
      templateId: template.id,
      templateName: template.name,
      completionMode: completionMode,
      sections: [
        for (var i = 0; i < sections.length; i++)
          SectionProgress.notStarted(
            sectionTemplateId: sections[i].id,
            name: sections[i].name,
            plannedDuration: sections[i].plannedDuration,
            position: i,
          ),
      ],
    );
  }

  PlannedSection? sectionAt(int index) =>
      index >= 0 && index < sections.length ? sections[index] : null;

  PlannedExercise? exerciseBySlotId(String slotId) {
    for (final section in sections) {
      for (final exercise in section.exercises) {
        if (exercise.id == slotId) return exercise;
      }
    }
    return null;
  }
}
