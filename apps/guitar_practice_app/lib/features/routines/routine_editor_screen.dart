import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import 'catalog_picker.dart';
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

/// How a chosen topic becomes part of the routine.
enum _TopicPlacement {
  intoExistingSection,
  intoNewCategorySection,
  asItsOwnSection,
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
    final choice = await showCatalogPicker(
      context,
      title: context.l10n.addSection,
    );
    if (choice == null || !mounted) return;

    // A topic keeps its hierarchy by default — Picking → Alternate Picking
    // becomes a Picking section with an Alternate Picking exercise — but the
    // user is offered the flat reading too. Neither is forced.
    if (choice.topic != null) {
      await _addSectionFromTopic(choice);
      return;
    }

    await _createSection(
      name: choice.name,
      catalogCategoryId: choice.category?.id,
    );
  }

  Future<void> _addSectionFromTopic(CatalogChoice choice) async {
    final topic = choice.topic!;
    final category = choice.category;
    final existing = category == null
        ? const <SectionWithSlots>[]
        : _model.sectionsInCategory(category.id);

    final action = await _askTopicPlacement(
      topic: topic,
      category: category,
      existing: existing,
    );
    if (action == null || !mounted) return;

    switch (action) {
      case _TopicPlacement.intoNewCategorySection:
        final section = await _createSection(
          name: context.l10n.term(category!.name),
          catalogCategoryId: category.id,
        );
        if (section != null) await _addTopicExercise(section.id, topic);

      case _TopicPlacement.asItsOwnSection:
        await _createSection(
          name: context.l10n.term(topic.name),
          catalogCategoryId: category?.id,
          catalogTopicId: topic.id,
        );

      case _TopicPlacement.intoExistingSection:
        await _addTopicExercise(existing.first.id, topic);
    }
  }

  /// Asks how a chosen topic should be placed.
  ///
  /// Explicit because the alternative is hidden mutation: silently folding a
  /// new topic into an existing Picking section changes a routine the user did
  /// not ask to change.
  Future<_TopicPlacement?> _askTopicPlacement({
    required PracticeTopic topic,
    required PracticeCategory? category,
    required List<SectionWithSlots> existing,
  }) {
    final v = context.practiceTheme.visual;

    return showModalBottomSheet<_TopicPlacement>(
      context: context,
      isScrollControlled: true,
      backgroundColor: v.components.bottomSheet.background,
      builder: (sheetContext) {
        Widget option(
            String label, String detail, _TopicPlacement value, Key key) {
          return ListTile(
            key: key,
            title: Text(label, style: v.typography.bodyLarge),
            subtitle: Text(detail, style: v.typography.bodySmall),
            onTap: () => Navigator.of(sheetContext).pop(value),
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
              child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(v.spacing.md),
                child: Text(context.l10n.term(topic.name),
                    style: v.typography.headingSmall),
              ),
              if (existing.isNotEmpty)
                option(
                  context.l10n.placementAddTo(existing.first.name),
                  context.l10n.placementAddToDetail,
                  _TopicPlacement.intoExistingSection,
                  const Key('placement.existing'),
                ),
              if (category != null)
                option(
                  existing.isEmpty
                      ? context.l10n.placementBoth(
                          context.l10n.term(category.name),
                          context.l10n.term(topic.name))
                      : context.l10n
                          .placementAnother(context.l10n.term(category.name)),
                  context.l10n.placementBothDetail,
                  _TopicPlacement.intoNewCategorySection,
                  const Key('placement.category'),
                ),
              option(
                context.l10n.placementTopic(context.l10n.term(topic.name)),
                context.l10n.placementTopicDetail,
                _TopicPlacement.asItsOwnSection,
                const Key('placement.topic'),
              ),
              SizedBox(height: v.spacing.md),
            ],
          )),
        );
      },
    );
  }

  Future<SectionTemplate?> _createSection({
    required String name,
    String? catalogCategoryId,
    String? catalogTopicId,
  }) async {
    final minutes = await promptForText(
      context,
      title: context.l10n.howLong,
      label: context.l10n.minutes,
      initialValue: '10',
      keyboardType: TextInputType.number,
      validator: RoutineValidation.durationMinutes,
      confirmLabel: context.l10n.add,
    );
    if (minutes == null) return null;

    return _model.addSection(
      name: name,
      plannedDuration: Duration(minutes: int.parse(minutes)),
      nowUtc: _now,
      catalogCategoryId: catalogCategoryId,
      catalogTopicId: catalogTopicId,
    );
  }

  Future<void> _addTopicExercise(String sectionId, PracticeTopic topic) async {
    final exercise = await _model.exerciseForTopic(
      topicId: topic.id,
      name: context.l10n.term(topic.name),
      nowUtc: _now,
    );
    if (exercise == null) return;

    await _model.addExerciseToSection(
      sectionId: sectionId,
      exerciseId: exercise.id,
      nowUtc: _now,
    );
  }

  Future<void> _renameSection(SectionWithSlots section) async {
    final name = await promptForText(
      context,
      title: context.l10n.renameSection,
      label: context.l10n.sectionName,
      initialValue: section.name,
      validator: RoutineValidation.sectionName,
    );
    if (name == null) return;
    await _model.renameSection(section.id, name, _now);
  }

  Future<void> _editDuration(SectionWithSlots section) async {
    final minutes = await promptForText(
      context,
      title: context.l10n.sectionLength,
      label: context.l10n.minutes,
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
      title: context.l10n.deleteSectionTitle,
      message: context.l10n.deleteSectionMessage(section.name),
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
          content: Text(context.l10n.removedName(name)),
          action: SnackBarAction(
            label: context.l10n.undo,
            onPressed: () => _model.restoreSlot(slot, _now),
          ),
        ),
      );
  }

  Future<void> _addExercise(SectionWithSlots section) async {
    final choice = await showCatalogPicker(
      context,
      title: context.l10n.addExercise,
      // A classified section recommends its own topics first; an unclassified
      // one searches all 161.
      scopeCategoryId: section.section.catalogCategoryId,
      topicsOnly: true,
      recentQuery: widget.repositories.recent,
    );
    if (choice == null || !mounted) return;

    if (choice.topic != null) {
      await _addTopicExercise(section.id, choice.topic!);
      return;
    }

    // One of the user's own, chosen by identity. No name lookup: two exercises
    // deliberately called the same thing must stay two exercises.
    final chosenId = choice.exerciseId;
    if (chosenId != null) {
      await _model.addExerciseToSection(
        sectionId: section.id,
        exerciseId: chosenId,
        nowUtc: _now,
      );
      return;
    }

    // Anything typed.
    final name = choice.name.trim();
    if (name.isEmpty) return;

    final existing = _model.library
        .where((e) => e.name.toLowerCase() == name.toLowerCase())
        .toList();

    final exercise = existing.isNotEmpty
        ? existing.first
        : await _model.createExercise(name: name, nowUtc: _now);
    if (exercise == null) return;

    await _model.addExerciseToSection(
      sectionId: section.id,
      exerciseId: exercise.id,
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
      // Dragging would close it without asking about unsaved changes.
      enableDrag: false,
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
            _model.routine?.name ?? context.l10n.addRoutine,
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
              return EmptyState(
                key: Key('editor.missing'),
                title: context.l10n.routineMissing,
                message: context.l10n.routineMissingDetail,
              );
            }

            return Column(
              children: [
                _TotalBar(total: _model.plannedDuration),
                Expanded(
                  child: _model.sections.isEmpty
                      ? EmptyState(
                          key: const Key('editor.empty'),
                          title: context.l10n.noSections,
                          message: context.l10n.noSectionsDetail,
                          action: PrimaryActionButton(
                            label: context.l10n.addSection,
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
                              onRemoveSlot: (slot) =>
                                  _removeSlot(section, slot),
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
          context.l10n.addSectionShort,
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
        context.l10n.totalTime(context.l10n.duration(total)),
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
                    padding: EdgeInsetsDirectional.only(end: v.spacing.sm),
                    child: Icon(
                      Icons.drag_handle,
                      color: v.colors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  // The time moves below the name when both don't fit.
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: onRename,
                        child: Text(
                          section.name,
                          style: v.typography.headingSmall,
                        ),
                      ),
                      GestureDetector(
                        onTap: onEditDuration,
                        child: Container(
                          constraints: BoxConstraints(
                            minHeight: v.ergonomics.minTouchTarget,
                          ),
                          padding:
                              EdgeInsets.symmetric(horizontal: v.spacing.sm),
                          child: Center(
                            widthFactor: 1,
                            heightFactor: 1,
                            child: Text(
                              context.l10n.duration(section.plannedDuration),
                              style: v.typography.numericMedium,
                            ),
                          ),
                        ),
                      ),
                    ],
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
                    PopupMenuItem(
                        value: 'rename', child: Text(context.l10n.rename)),
                    PopupMenuItem(
                      value: 'duration',
                      child: Text(context.l10n.changeLength),
                    ),
                    PopupMenuItem(
                        value: 'delete', child: Text(context.l10n.delete)),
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
                context.l10n.noExercises,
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
                  context.l10n.addExercise,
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
      if (config?.bpm != null) context.l10n.bpmValue(config!.bpm!),
      if (config?.focusTargetDuration != null)
        context.l10n.duration(config!.focusTargetDuration!),
      if (config?.tuningLabel != null) config!.tuningLabel!,
      if (config?.progression != null) context.l10n.progression,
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
