import '../content/exercise.dart';
import '../content/exercise_slot.dart';
import '../content/section_template.dart';
import '../content/session_template.dart';

/// Reads and writes editable practice content.
///
/// Deletes are always soft: history referencing this content must stay
/// readable. Implementations live in `practice_data`.
abstract interface class ContentRepository {
  Future<List<SessionTemplate>> listSessionTemplates();
  Future<SessionTemplate?> findSessionTemplate(String id);
  Future<SessionTemplate> saveSessionTemplate(SessionTemplate template);
  Future<void> softDeleteSessionTemplate(String id, DateTime nowUtc);

  Future<List<SectionTemplate>> listSections(String sessionTemplateId);
  Future<SectionTemplate> saveSection(SectionTemplate section);
  Future<void> softDeleteSection(String id, DateTime nowUtc);

  /// Persists a new ordering. Positions are rewritten to match list order.
  Future<void> reorderSections(
    String sessionTemplateId,
    List<String> orderedSectionIds,
    DateTime nowUtc,
  );

  Future<List<Exercise>> listExercises();
  Future<Exercise?> findExercise(String id);
  Future<Exercise> saveExercise(Exercise exercise);
  Future<void> softDeleteExercise(String id, DateTime nowUtc);

  Future<List<ExerciseSlot>> listSlots(String sectionTemplateId);
  Future<ExerciseSlot> saveSlot(ExerciseSlot slot);
  Future<void> softDeleteSlot(String id, DateTime nowUtc);

  Future<void> reorderSlots(
    String sectionTemplateId,
    List<String> orderedSlotIds,
    DateTime nowUtc,
  );
}
