import 'package:practice_core/practice_core.dart';

import '../l10n/l10n.dart';

/// A small example routine, written once on first launch.
///
/// **Practice content is data, not an application feature.** This exists only
/// so a new install is not an empty screen. It is deliberately tiny, entirely
/// editable, and entirely deletable — it is an example, not a curriculum, and
/// nothing in the app depends on any of these names existing.
///
/// It is written in the language the app speaks at that moment. After that the
/// names are the player's.
abstract final class SeedContent {
  static const String routineName = '30 Minute Practice';

  /// Section name → the exercises placed in it, in order.
  static const Map<String, List<String>> layout = {
    'Warm-up': ['Chromatic 1-2-3-4'],
    'Technique': ['Alternate Picking', 'Legato'],
    'Fretboard': ['Triads'],
  };

  static const Map<String, Duration> durations = {
    'Warm-up': Duration(minutes: 5),
    'Technique': Duration(minutes: 15),
    'Fretboard': Duration(minutes: 10),
  };

  /// Seeds only when there is nothing at all, so a user who deletes the
  /// example never sees it return.
  static Future<void> seedIfEmpty(
    ContentRepository content,
    DateTime nowUtc,
  ) async {
    final existing = await content.listSessionTemplates();
    if (existing.isNotEmpty) return;

    final exercises = await content.listExercises();
    if (exercises.isNotEmpty) return;

    final routine = await content.saveSessionTemplate(
      SessionTemplate(
        id: '',
        name: currentL10n.term(routineName),
        description:
            currentL10n.term('An example routine — edit or delete it freely.'),
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );

    // The exercise library is shared, so each name is created once even if a
    // future seed placed it in two sections.
    final byName = <String, Exercise>{};
    var position = 0;

    for (final entry in layout.entries) {
      final section = await content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: routine.id,
          name: currentL10n.term(entry.key),
          plannedDuration: durations[entry.key] ?? const Duration(minutes: 10),
          position: position++,
          lifecycle: Lifecycle.initial(nowUtc),
        ),
      );

      var slotPosition = 0;
      for (final exerciseName in entry.value) {
        final exercise = byName[exerciseName] ??= await content.saveExercise(
          Exercise(
            id: '',
            name: currentL10n.term(exerciseName),
            lifecycle: Lifecycle.initial(nowUtc),
          ),
        );

        await content.saveSlot(
          ExerciseSlot(
            id: '',
            sectionTemplateId: section.id,
            exerciseId: exercise.id,
            position: slotPosition++,
            lifecycle: Lifecycle.initial(nowUtc),
          ),
        );
      }
    }
  }
}
