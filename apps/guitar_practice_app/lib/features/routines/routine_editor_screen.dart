import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../theme/theme_adapter.dart';
import 'routine_editor_view_model.dart';
import 'routine_repository_bundle.dart';
import 'routine_validation.dart';
import 'slot_editor_sheet.dart';
import 'widgets/routine_widgets.dart';

/// Edits one routine: its sections, their durations, and the exercises in them.
class RoutineEditorScreen extends StatefulWidget {
  const RoutineEditorScreen({
    required this.repositories,
    required this.routineId,
    super.key,
  });

  final RoutineRepositories repositories;
  final String routineId;

  @override
  State<RoutineEditorScreen> createState() => _RoutineEditorScreenState();
}

class _RoutineEditorScreenState extends State<RoutineEditorScreen> {
  late final RoutineEditorViewModel _model =
      RoutineEditorViewModel(widget.repositories, widget.routineId);

  @override
  void initState() {
    super.initState();
    _model.load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  DateTime get _now => DateTime.now().toUtc();

  Future<void> _addSection() async {
    final name = await promptForText(
      context,
      title: 'New section',
      label: 'Section name',
      validator: RoutineValidation.sectionName,
      confirmLabel: 'Add',
    );
    if (name == null || !mounted) return;

    final minutes = await promptForText(
      context,
      title: 'How long?',
      label: 'Minutes',
      initialValue: '10',
      keyboardType: TextInputType.number,
      validator: RoutineValidation.durationMinutes,
      confirmLabel: 'Add',
    );
    if (minutes == null) return;

    await _model.addSection(
      name: name,
      plannedDuration: Duration(minutes: int.parse(minutes)),
      nowUtc: _now,
    );
  }

  Future<void> _renameSection(SectionWithSlots section) async {
    final name = await promptForText(
      context,
      title: 'Rename section',
      label: 'Section name',
      initialValue: section.name,
      validator: RoutineValidation.sectionName,
    );
    if (name == null) return;
    await _model.renameSection(section.id, name, _now);
  }

  Future<void> _editDuration(SectionWithSlots section) async {
    final minutes = await promptForText(
      context,
      title: 'Section length',
      label: 'Minutes',
      initialValue: '${section.plannedDuration.inMinutes}',
      keyboardType: TextInputType.number,
      validator: RoutineValidation.durationMinutes,
    );
    if (minutes == null) return;
    await _model.setSectionDuration(
      section.id,
      Duration(minutes: int.parse(minutes)),
      _now,
    );
  }

  Future<void> _deleteSection(SectionWithSlots section) async {
    final confirmed = await confirmDestructive(
      context,
      title: 'Delete section?',
      message: '"${section.name}" and its exercises will be removed from this '
          'routine.',
    );
    if (!confirmed) return;
    await _model.deleteSection(section.id, _now);
  }

  /// Removes a placement with an undo rather than a dialog.
  ///
  /// One placement is cheap to put back and common to remove, so a
  /// confirmation on every removal would tax the normal case to protect the
  /// rare one. Deleting a whole section still asks.
  Future<void> _removeSlot(SectionWithSlots section, ExerciseSlot slot) async {
    final name = section.exerciseName(slot);
    await _model.removeSlot(slot.id, _now);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed $name'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _model.restoreSlot(slot, _now),
          ),
        ),
      );
  }

  Future<void> _addExercise(SectionWithSlots section) async {
    final choice = await showModalBottomSheet<_ExerciseChoice>(
      context: context,
      backgroundColor:
          context.practiceTheme.visual.components.bottomSheet.background,
      isScrollControlled: true,
      builder: (sheetContext) => _ExercisePicker(library: _model.library),
    );
    if (choice == null || !mounted) return;

    if (choice.isNew) {
      final name = await promptForText(
        context,
        title: 'New exercise',
        label: 'Exercise name',
        validator: RoutineValidation.exerciseName,
        confirmLabel: 'Create',
      );
      if (name == null) return;

      final created = await _model.createExercise(name: name, nowUtc: _now);
      if (created == null) return;
      await _model.addExerciseToSection(
        sectionId: section.id,
        exerciseId: created.id,
        nowUtc: _now,
      );
      return;
    }

    await _model.addExerciseToSection(
      sectionId: section.id,
      exerciseId: choice.exerciseId!,
      nowUtc: _now,
    );
  }

  Future<void> _editSlot(SectionWithSlots section, ExerciseSlot slot) async {
    final exercise = section.exerciseFor(slot);
    if (exercise == null) return;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor:
          context.practiceTheme.visual.components.bottomSheet.background,
      isScrollControlled: true,
      builder: (_) => SlotEditorSheet(
        exercise: exercise,
        slot: slot,
        onSave: ({
          bpmOverride,
          focusTargetDuration,
          tuningOverride,
          progressionOverride,
        }) async {
          await _model.updateSlot(
            slotId: slot.id,
            nowUtc: _now,
            bpmOverride: bpmOverride,
            focusTargetDuration: focusTargetDuration,
            tuningOverride: tuningOverride,
            progressionOverride: progressionOverride,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: ListenableBuilder(
          listenable: _model,
          builder: (context, _) => Text(
            _model.routine?.name ?? 'Routine',
            style: v.typography.headingMedium,
          ),
        ),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _model,
          builder: (context, _) {
            if (_model.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (_model.isMissing) {
              return const EmptyState(
                key: Key('editor.missing'),
                title: 'Routine not found',
                message: 'It may have been deleted on another screen.',
              );
            }

            return Column(
              children: [
                _TotalBar(total: _model.plannedDuration),
                Expanded(
                  child: _model.sections.isEmpty
                      ? EmptyState(
                          key: const Key('editor.empty'),
                          title: 'No sections yet',
                          message: 'Add a section to start shaping this '
                              'routine.',
                          action: PrimaryActionButton(
                            label: 'Add section',
                            icon: Icons.add,
                            onPressed: _addSection,
                          ),
                        )
                      : ReorderableListView.builder(
                          key: const Key('editor.sections'),
                          padding: EdgeInsets.all(v.spacing.md),
                          itemCount: _model.sections.length,
                          onReorderItem: (oldIndex, newIndex) =>
                              _model.reorderSections(oldIndex, newIndex, _now),
                          itemBuilder: (context, index) {
                            final section = _model.sections[index];
                            return _SectionCard(
                              key: Key('section.${section.id}'),
                              index: index,
                              section: section,
                              onRename: () => _renameSection(section),
                              onEditDuration: () => _editDuration(section),
                              onDelete: () => _deleteSection(section),
                              onAddExercise: () => _addExercise(section),
                              onEditSlot: (slot) => _editSlot(section, slot),
                              onRemoveSlot: (slot) => _removeSlot(section, slot),
                              onReorderSlots: (oldIndex, newIndex) =>
                                  _model.reorderSlots(
                                section.id,
                                oldIndex,
                                newIndex,
                                _now,
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('editor.addSection'),
        onPressed: _addSection,
        backgroundColor: v.colors.primary,
        foregroundColor: v.colors.onPrimary,
        icon: const Icon(Icons.add),
        label: Text(
          'Section',
          style: v.typography.labelLarge.copyWith(color: v.colors.onPrimary),
        ),
      ),
    );
  }
}

class _TotalBar extends StatelessWidget {
  const _TotalBar({required this.total});
  final Duration total;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('editor.total'),
      width: double.infinity,
      color: v.colors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: v.spacing.md,
        vertical: v.spacing.sm,
      ),
      child: Text(
        'Total ${formatDuration(total)}',
        style: v.typography.labelLarge,
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.index,
    required this.section,
    required this.onRename,
    required this.onEditDuration,
    required this.onDelete,
    required this.onAddExercise,
    required this.onEditSlot,
    required this.onRemoveSlot,
    required this.onReorderSlots,
    super.key,
  });

  final int index;
  final SectionWithSlots section;
  final VoidCallback onRename;
  final VoidCallback onEditDuration;
  final VoidCallback onDelete;
  final VoidCallback onAddExercise;
  final void Function(ExerciseSlot) onEditSlot;
  final void Function(ExerciseSlot) onRemoveSlot;
  final void Function(int, int) onReorderSlots;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: Container(
        decoration: v.components.card.toDecoration(),
        padding: EdgeInsets.all(v.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: Padding(
                    padding: EdgeInsets.only(right: v.spacing.sm),
                    child: Icon(
                      Icons.drag_handle,
                      color: v.colors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: onRename,
                    child: Text(section.name, style: v.typography.headingSmall),
                  ),
                ),
                GestureDetector(
                  onTap: onEditDuration,
                  child: Container(
                    constraints: BoxConstraints(
                      minHeight: v.ergonomics.minTouchTarget,
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: v.spacing.sm),
                    child: Text(
                      formatDuration(section.plannedDuration),
                      style: v.typography.numericMedium,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  key: Key('section.menu.${section.id}'),
                  iconColor: v.colors.textSecondary,
                  onSelected: (value) {
                    if (value == 'rename') onRename();
                    if (value == 'duration') onEditDuration();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'rename', child: Text('Rename')),
                    const PopupMenuItem(
                      value: 'duration',
                      child: Text('Change length'),
                    ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            if (section.hasExercises) ...[
              SizedBox(height: v.spacing.sm),
              // A section with no exercises is perfectly valid, so this whole
              // block is simply absent rather than showing an empty list.
              ReorderableListView(
                key: Key('slots.${section.id}'),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                buildDefaultDragHandles: false,
                onReorderItem: onReorderSlots,
                children: [
                  for (var i = 0; i < section.slots.length; i++)
                    _SlotRow(
                      key: Key('slot.${section.slots[i].id}'),
                      index: i,
                      slot: section.slots[i],
                      name: section.exerciseName(section.slots[i]),
                      exercise: section.exerciseFor(section.slots[i]),
                      onTap: () => onEditSlot(section.slots[i]),
                      onRemove: () => onRemoveSlot(section.slots[i]),
                    ),
                ],
              ),
            ] else ...[
              SizedBox(height: v.spacing.sm),
              Text(
                // Timed practice with no named exercise is a valid way to use
                // a section, so this states the situation without nagging.
                'No exercises — this section runs on its timer alone.',
                key: Key('section.noExercises.${section.id}'),
                style: v.typography.bodySmall,
              ),
            ],
            SizedBox(height: v.spacing.sm),
            SizedBox(
              height: v.ergonomics.minTouchTarget,
              child: TextButton.icon(
                key: Key('section.addExercise.${section.id}'),
                onPressed: onAddExercise,
                icon: Icon(Icons.add, color: v.colors.accent, size: 20),
                label: Text(
                  'Add exercise',
                  style: v.typography.labelLarge.copyWith(
                    color: v.colors.accent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlotRow extends StatelessWidget {
  const _SlotRow({
    required this.index,
    required this.slot,
    required this.name,
    required this.exercise,
    required this.onTap,
    required this.onRemove,
    super.key,
  });

  final int index;
  final ExerciseSlot slot;
  final String name;
  final Exercise? exercise;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final config = exercise == null
        ? null
        : resolveExerciseConfig(exercise: exercise!, slot: slot);

    final details = <String>[
      if (config?.bpm != null) '${config!.bpm} BPM',
      if (config?.focusTargetDuration != null)
        formatDuration(config!.focusTargetDuration!),
      if (config?.tuningLabel != null) config!.tuningLabel!,
      if (config?.progression != null) 'Progression',
    ];

    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
        margin: EdgeInsets.only(bottom: v.spacing.xs),
        padding: EdgeInsets.symmetric(
          horizontal: v.spacing.sm,
          vertical: v.spacing.xs,
        ),
        decoration: v.components.exerciseRow.toDecoration(),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(
                Icons.drag_indicator,
                size: 20,
                color: v.colors.textSecondary,
              ),
            ),
            SizedBox(width: v.spacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: v.typography.bodyMedium),
                  if (details.isNotEmpty)
                    Text(
                      details.join(' · '),
                      style: v.typography.bodySmall,
                    ),
                ],
              ),
            ),
            IconButton(
              key: Key('slot.remove.${slot.id}'),
              onPressed: onRemove,
              icon: Icon(Icons.close, size: 20, color: v.colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseChoice {
  const _ExerciseChoice.existing(this.exerciseId) : isNew = false;
  const _ExerciseChoice.create()
      : exerciseId = null,
        isNew = true;

  final String? exerciseId;
  final bool isNew;
}

/// Picks an exercise from the shared library, or creates a new one.
///
/// The same exercise may be added to many sections — each placement gets its
/// own overrides.
class _ExercisePicker extends StatelessWidget {
  const _ExercisePicker({required this.library});

  final List<Exercise> library;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(v.spacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Add exercise', style: v.typography.headingSmall),
            SizedBox(height: v.spacing.md),
            PrimaryActionButton(
              key: const Key('picker.new'),
              label: 'Create new exercise',
              icon: Icons.add,
              onPressed: () =>
                  Navigator.of(context).pop(const _ExerciseChoice.create()),
            ),
            if (library.isNotEmpty) ...[
              SizedBox(height: v.spacing.lg),
              Text('From your library', style: v.typography.labelMedium),
              SizedBox(height: v.spacing.sm),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: library.length,
                  itemBuilder: (context, index) {
                    final exercise = library[index];
                    return ListTile(
                      key: Key('picker.${exercise.id}'),
                      title: Text(exercise.name, style: v.typography.bodyLarge),
                      subtitle: exercise.defaultBpm == null
                          ? null
                          : Text(
                              '${exercise.defaultBpm} BPM',
                              style: v.typography.bodySmall,
                            ),
                      onTap: () => Navigator.of(context)
                          .pop(_ExerciseChoice.existing(exercise.id)),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
