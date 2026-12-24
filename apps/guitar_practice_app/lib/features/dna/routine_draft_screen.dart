import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/discard_guard.dart';
import '../routines/widgets/routine_widgets.dart';
import 'routine_draft_controller.dart';

/// The generated routine, before it is a routine.
///
/// Everything here is editable and nothing is saved until the player says so.
/// The generator's job is to remove the blank page, not to decide.
class RoutineDraftScreen extends StatefulWidget {
  const RoutineDraftScreen({required this.controller, super.key});

  final RoutineDraftController controller;

  @override
  State<RoutineDraftScreen> createState() => _RoutineDraftScreenState();
}

class _RoutineDraftScreenState extends State<RoutineDraftScreen> {
  RoutineDraftController get _controller => widget.controller;

  Future<void> _save() async {
    final id = await _controller.save();
    if (!mounted) return;
    if (id == null) {
      final error = _controller.error;
      if (error != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.term(error))));
      }
      return;
    }
    Navigator.of(context).pop(id);
  }

  Future<void> _rename() async {
    final name = await promptForText(
      context,
      title: context.l10n.routineName,
      label: context.l10n.name,
      initialValue: _controller.name,
      validator: (value) =>
          (value ?? '').trim().isEmpty ? context.l10n.nameRequired : null,
    );
    if (name != null) _controller.rename(name);
  }

  Future<void> _editMinutes(int index) async {
    final section = _controller.sections[index];
    final value = await showDialog<int>(
      context: context,
      builder: (context) => _MinutesDialog(initial: section.minutes),
    );
    if (value != null) _controller.setMinutes(index, value);
  }

  Future<void> _changeCategory(int index) async {
    final choice = await _pickCategory(
      context,
      _controller.availableCategories,
      title: context.l10n.changeSection,
    );
    if (choice != null) _controller.changeCategory(index, choice);
  }

  Future<void> _addSection() async {
    final choice = await _pickCategory(
      context,
      _controller.availableCategories,
      title: context.l10n.addSection,
    );
    if (choice != null) _controller.addSection(choice);
  }

  Future<void> _editTopics(int index) async {
    final section = _controller.sections[index];
    final chosen = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _TopicSheet(
        categoryId: section.categoryId,
        selected: section.topicIds,
      ),
    );
    if (chosen != null) _controller.setTopics(index, chosen);
  }

  Future<void> _explain(int index) async {
    final section = _controller.sections[index];
    await showDialog<void>(
      context: context,
      builder: (context) {
        final v = context.practiceTheme.visual;
        return AlertDialog(
          scrollable: true,
          title: Text(context.l10n.whyNamed(context.l10n.term(section.name))),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (section.reasons.isEmpty)
                Text(context.l10n.addedYourself)
              else
                for (final reason in section.reasons)
                  Padding(
                    padding: EdgeInsets.only(bottom: v.spacing.xs),
                    child: Text(context.l10n.reason(reason)),
                  ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.close),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final sections = _controller.sections;

        return DiscardGuard(
          dirty: _controller.isEdited,
          title: context.l10n.discardRoutine,
          child: Scaffold(
            backgroundColor: v.colors.canvas,
            appBar: AppBar(
              backgroundColor: v.colors.surface,
              title: Text(
                context.l10n.yourRoutine,
                style: v.typography.headingMedium,
              ),
              actions: [
                IconButton(
                  key: const Key('draft.regenerate'),
                  icon: const Icon(Icons.refresh),
                  tooltip: context.l10n.regenerate,
                  onPressed:
                      _controller.isSaving ? null : _controller.regenerate,
                ),
              ],
            ),
            body: SafeArea(
              child: Column(
                children: [
                  _Header(
                    name: _controller.name,
                    allocated: _controller.allocatedMinutes,
                    requested: _controller.requestedMinutes,
                    onRename: _rename,
                  ),
                  Expanded(
                    child: sections.isEmpty
                        ? EmptyState(
                            title: context.l10n.nothingLeft,
                            message: context.l10n.nothingLeftDetail,
                            action: PrimaryActionButton(
                              label: context.l10n.regenerate,
                              icon: Icons.refresh,
                              onPressed: _controller.regenerate,
                            ),
                          )
                        : ReorderableListView.builder(
                            key: const Key('draft.list'),
                            padding: EdgeInsets.all(v.spacing.md),
                            itemCount: sections.length,
                            onReorderItem: _controller.reorder,
                            itemBuilder: (context, index) {
                              final section = sections[index];
                              return _DraftSectionCard(
                                key: ValueKey(section.categoryId),
                                section: section,
                                index: index,
                                onEditMinutes: () => _editMinutes(index),
                                onEditTopics: () => _editTopics(index),
                                onChangeCategory: () => _changeCategory(index),
                                onRemove: () =>
                                    _controller.removeSection(index),
                                onExplain: () => _explain(index),
                              );
                            },
                          ),
                  ),
                  _Actions(
                    isSaving: _controller.isSaving,
                    canAdd: _controller.availableCategories.isNotEmpty,
                    onAdd: _addSection,
                    onSave: _save,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.name,
    required this.allocated,
    required this.requested,
    required this.onRename,
  });

  final String name;
  final int allocated;
  final int requested;
  final VoidCallback onRename;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final matches = allocated == requested;

    return Container(
      width: double.infinity,
      color: v.colors.surface,
      padding: EdgeInsets.all(v.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  key: const Key('draft.name'),
                  style: v.typography.headingSmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                key: const Key('draft.rename'),
                icon: const Icon(Icons.edit_outlined),
                tooltip: context.l10n.renameRoutine,
                onPressed: onRename,
              ),
            ],
          ),
          Text(
            // Stated, never enforced: an edited routine that no longer matches
            // the answer is the player's decision, not an error.
            matches
                ? context.l10n.minutesLong(allocated)
                : context.l10n.minutesAsked(allocated, requested),
            key: const Key('draft.total'),
            style: v.typography.bodySmall.copyWith(
              color: matches ? v.colors.textSecondary : v.colors.warning,
            ),
          ),
        ],
      ),
    );
  }
}

class _DraftSectionCard extends StatelessWidget {
  const _DraftSectionCard({
    required this.section,
    required this.index,
    required this.onEditMinutes,
    required this.onEditTopics,
    required this.onChangeCategory,
    required this.onRemove,
    required this.onExplain,
    super.key,
  });

  final DraftSection section;
  final int index;
  final VoidCallback onEditMinutes;
  final VoidCallback onEditTopics;
  final VoidCallback onChangeCategory;
  final VoidCallback onRemove;
  final VoidCallback onExplain;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final topics = [
      if (section.song != null) section.song!,
      for (final id in section.topicIds)
        context.l10n.term(PracticeCatalog.findTopic(id)?.name ?? id),
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: ThemedCard(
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
                      semanticLabel: context.l10n
                          .reorderNamed(context.l10n.term(section.name)),
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    context.l10n.term(section.name),
                    key: Key('draft.section.${section.categoryId}'),
                    style: v.typography.headingSmall,
                  ),
                ),
                TextButton(
                  key: Key('draft.minutes.${section.categoryId}'),
                  onPressed: onEditMinutes,
                  child: Text(context.l10n.minutesShort(section.minutes)),
                ),
                PopupMenuButton<String>(
                  key: Key('draft.menu.${section.categoryId}'),
                  iconColor: v.colors.textSecondary,
                  onSelected: (value) => switch (value) {
                    'topics' => onEditTopics(),
                    'category' => onChangeCategory(),
                    'why' => onExplain(),
                    _ => onRemove(),
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                        value: 'topics',
                        child: Text(context.l10n.changeTopics)),
                    PopupMenuItem(
                      value: 'category',
                      child: Text(context.l10n.changeSection),
                    ),
                    PopupMenuItem(
                        value: 'why', child: Text(context.l10n.whyThis)),
                    PopupMenuItem(
                        value: 'remove', child: Text(context.l10n.remove)),
                  ],
                ),
              ],
            ),
            SizedBox(height: v.spacing.xs),
            Text(
              topics.isEmpty ? context.l10n.noTopics : topics.join(' · '),
              style: v.typography.bodySmall
                  .copyWith(color: v.colors.textSecondary),
            ),
            if (section.reasons.isNotEmpty) ...[
              SizedBox(height: v.spacing.xs),
              Text(
                // As written: lowercasing it also lowercased guitarists' names.
                context.l10n.reason(section.reasons.first),
                style: v.typography.bodySmall
                    .copyWith(color: v.colors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.isSaving,
    required this.canAdd,
    required this.onAdd,
    required this.onSave,
  });

  final bool isSaving;
  final bool canAdd;
  final VoidCallback onAdd;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      width: double.infinity,
      color: v.colors.surface,
      padding: EdgeInsets.all(v.spacing.md),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              key: const Key('draft.add-section'),
              onPressed: canAdd && !isSaving ? onAdd : null,
              icon: const Icon(Icons.add),
              label: Text(context.l10n.addSection),
            ),
          ),
          SizedBox(width: v.spacing.sm),
          Expanded(
            child: SizedBox(
              height: v.ergonomics.primaryControlHeight,
              child: FilledButton(
                key: const Key('draft.save'),
                onPressed: isSaving ? null : onSave,
                style: FilledButton.styleFrom(
                  backgroundColor: v.colors.primary,
                  foregroundColor: v.colors.onPrimary,
                ),
                child: Text(
                  isSaving ? context.l10n.saving : context.l10n.saveRoutine,
                  style: v.typography.labelLarge
                      .copyWith(color: v.colors.onPrimary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MinutesDialog extends StatefulWidget {
  const _MinutesDialog({required this.initial});

  final int initial;

  @override
  State<_MinutesDialog> createState() => _MinutesDialogState();
}

class _MinutesDialogState extends State<_MinutesDialog> {
  late int _minutes = widget.initial;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.sectionLength),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            key: const Key('draft.minutes.down'),
            icon: const Icon(Icons.remove),
            tooltip: context.l10n.shorter,
            onPressed: _minutes > 1 ? () => setState(() => _minutes--) : null,
          ),
          Text(context.l10n.minutesShort(_minutes),
              style: Theme.of(context).textTheme.titleLarge),
          IconButton(
            key: const Key('draft.minutes.up'),
            icon: const Icon(Icons.add),
            tooltip: context.l10n.longer,
            onPressed: _minutes < 240 ? () => setState(() => _minutes++) : null,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          key: const Key('draft.minutes.confirm'),
          onPressed: () => Navigator.of(context).pop(_minutes),
          child: Text(context.l10n.set),
        ),
      ],
    );
  }
}

class _TopicSheet extends StatefulWidget {
  const _TopicSheet({required this.categoryId, required this.selected});

  final String categoryId;
  final List<String> selected;

  @override
  State<_TopicSheet> createState() => _TopicSheetState();
}

class _TopicSheetState extends State<_TopicSheet> {
  late final List<String> _selected = [...widget.selected];

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final topics = PracticeCatalog.topicsIn(widget.categoryId);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(v.spacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.topics,
                    style: v.typography.headingSmall,
                  ),
                ),
                TextButton(
                  key: const Key('draft.topics.done'),
                  onPressed: () => Navigator.of(context).pop(_selected),
                  child: Text(context.l10n.done),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: topics.length,
              itemBuilder: (context, index) {
                final topic = topics[index];
                return CheckboxListTile(
                  key: Key('draft.topic.${topic.id}'),
                  value: _selected.contains(topic.id),
                  title: Text(context.l10n.term(topic.name)),
                  onChanged: (checked) => setState(() {
                    checked ?? false
                        ? _selected.add(topic.id)
                        : _selected.remove(topic.id);
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Future<String?> _pickCategory(
  BuildContext context,
  List<PracticeCategory> categories, {
  required String title,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      final v = context.practiceTheme.visual;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(v.spacing.md),
              child: Text(title, style: v.typography.headingSmall),
            ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return ListTile(
                    key: Key('draft.category.${category.id}'),
                    title: Text(context.l10n.term(category.name)),
                    subtitle: category.description == null
                        ? null
                        : Text(context.l10n.term(category.description!)),
                    onTap: () => Navigator.of(context).pop(category.id),
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}
