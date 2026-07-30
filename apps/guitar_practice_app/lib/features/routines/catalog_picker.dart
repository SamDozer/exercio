import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../theme/theme_adapter.dart';

/// What the user chose from the picker.
///
/// [customName] is always reachable: the catalog recommends, it never
/// restricts, and "John Petrucci picking torture" must be as easy to enter as
/// "Alternate Picking".
@immutable
class CatalogChoice {
  const CatalogChoice.category(this.category)
      : topic = null,
        customName = null;

  const CatalogChoice.topic(this.topic, {this.category})
      : customName = null;

  const CatalogChoice.custom(String this.customName)
      : category = null,
        topic = null;

  final PracticeCategory? category;
  final PracticeTopic? topic;
  final String? customName;

  bool get isCustom => customName != null;

  /// The name this choice would give a section or exercise.
  String get name => customName ?? topic?.name ?? category?.name ?? '';
}

/// Searchable recommendations, with typing anything as a first-class option.
///
/// Used for both Add Section and Add Exercise: the difference is what is
/// offered, not how choosing works.
class CatalogPickerSheet extends StatefulWidget {
  const CatalogPickerSheet({
    required this.title,
    this.scopeCategoryId,
    this.topicsOnly = false,
    this.existingNames = const [],
    super.key,
  });

  final String title;

  /// When set, recommendations start inside this category — an Add Exercise in
  /// a section classified as Picking suggests picking topics first.
  final String? scopeCategoryId;

  /// True for Add Exercise: categories are not offered as exercises.
  final bool topicsOnly;

  /// Reusable exercises already in the library, offered before creating more.
  final List<String> existingNames;

  @override
  State<CatalogPickerSheet> createState() => _CatalogPickerSheetState();
}

class _CatalogPickerSheetState extends State<CatalogPickerSheet> {
  final _controller = TextEditingController();
  String _query = '';
  PracticeCategory? _openCategory;

  @override
  void initState() {
    super.initState();
    _openCategory = PracticeCatalog.findCategory(widget.scopeCategoryId);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _choose(CatalogChoice choice) => Navigator.of(context).pop(choice);

  List<CatalogResult> get _results {
    if (widget.topicsOnly) {
      return CatalogSearch.searchTopics(
        _query,
        // A typed query searches the whole catalog; an empty one stays in the
        // section's own category, which is the useful default.
        categoryId: _query.isEmpty ? _openCategory?.id : null,
      );
    }
    if (_openCategory != null && _query.isEmpty) {
      return CatalogSearch.searchTopics('', categoryId: _openCategory!.id);
    }
    return CatalogSearch.search(_query);
  }

  List<String> get _matchingExisting {
    if (widget.existingNames.isEmpty) return const [];
    final needle = _query.trim().toLowerCase();
    return [
      for (final name in widget.existingNames)
        if (needle.isEmpty || name.toLowerCase().contains(needle)) name,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final typed = _controller.text.trim();
    final results = _results;
    final existing = _matchingExisting;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(v.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (_openCategory != null && !widget.topicsOnly)
                        IconButton(
                          key: const Key('picker.back'),
                          icon: const Icon(Icons.arrow_back),
                          tooltip: 'All categories',
                          onPressed: () =>
                              setState(() => _openCategory = null),
                        ),
                      Expanded(
                        child: Text(
                          _openCategory?.name ?? widget.title,
                          style: v.typography.headingSmall,
                        ),
                      ),
                    ],
                  ),
                  if (_openCategory?.description != null) ...[
                    SizedBox(height: v.spacing.xs),
                    Text(
                      _openCategory!.description!,
                      style: v.typography.bodySmall,
                    ),
                  ],
                  SizedBox(height: v.spacing.sm),
                  TextField(
                    key: const Key('picker.search'),
                    controller: _controller,
                    autofocus: false,
                    style: v.typography.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'Search or type anything…',
                      prefixIcon: const Icon(Icons.search),
                      labelStyle: v.typography.labelMedium,
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                ],
              ),
            ),

            Flexible(
              child: ListView(
                key: const Key('picker.results'),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
                children: [
                  // Typing wins. Whatever the catalog suggests, the user's own
                  // words are always one tap away.
                  if (typed.isNotEmpty)
                    _PickerRow(
                      key: const Key('picker.custom'),
                      label: 'Create "$typed"',
                      icon: Icons.add,
                      emphasised: true,
                      onTap: () => _choose(CatalogChoice.custom(typed)),
                    ),

                  if (_openCategory != null && !widget.topicsOnly)
                    _PickerRow(
                      key: const Key('picker.useCategory'),
                      label: 'Use ${_openCategory!.name} as section',
                      icon: Icons.folder_outlined,
                      emphasised: true,
                      onTap: () =>
                          _choose(CatalogChoice.category(_openCategory!)),
                    ),

                  if (existing.isNotEmpty) ...[
                    _SectionLabel('Your exercises'),
                    for (final name in existing)
                      _PickerRow(
                        key: Key('picker.existing.$name'),
                        label: name,
                        icon: Icons.history,
                        onTap: () => _choose(CatalogChoice.custom(name)),
                      ),
                  ],

                  if (results.isNotEmpty)
                    _SectionLabel(
                      _openCategory != null && _query.isEmpty
                          ? 'Topics'
                          : 'Recommended',
                    ),
                  for (final result in results)
                    _PickerRow(
                      key: Key('picker.result.${result.id}'),
                      label: result.name,
                      // The category is part of what a topic means: "Triads"
                      // under Chords is not "Triads" under Fretboard Knowledge.
                      detail: result.isTopic ? result.categoryName : null,
                      icon: result.isTopic
                          ? Icons.local_offer_outlined
                          : Icons.folder_outlined,
                      trailing: result.isTopic
                          ? null
                          : const Icon(Icons.chevron_right, size: 20),
                      onTap: () {
                        if (result.isTopic) {
                          final topic = PracticeCatalog.findTopic(result.id)!;
                          _choose(
                            CatalogChoice.topic(
                              topic,
                              category: PracticeCatalog.categoryOf(topic),
                            ),
                          );
                        } else {
                          setState(() {
                            _openCategory =
                                PracticeCatalog.findCategory(result.id);
                            _controller.clear();
                            _query = '';
                          });
                        }
                      },
                    ),

                  if (results.isEmpty && existing.isEmpty && typed.isEmpty)
                    Padding(
                      padding: EdgeInsets.all(v.spacing.md),
                      child: Text(
                        'Nothing matches. Type a name to create your own.',
                        style: v.typography.bodySmall,
                      ),
                    ),
                  SizedBox(height: v.spacing.md),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: v.spacing.sm),
      child: Text(text, style: v.typography.labelMedium),
    );
  }
}

class _PickerRow extends StatelessWidget {
  const _PickerRow({
    required this.label,
    required this.icon,
    required this.onTap,
    this.detail,
    this.trailing,
    this.emphasised = false,
    super.key,
  });

  final String label;
  final String? detail;
  final IconData icon;
  final Widget? trailing;
  final bool emphasised;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.xs),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(v.shapes.cardRadius),
        child: Container(
          constraints:
              BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
          padding: EdgeInsets.symmetric(
            horizontal: v.spacing.md,
            vertical: v.spacing.sm,
          ),
          decoration:
              (emphasised ? v.components.selectedCard : v.components.card)
                  .toDecoration(),
          child: Row(
            children: [
              Icon(icon, size: 20, color: v.colors.textSecondary),
              SizedBox(width: v.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: v.typography.bodyLarge),
                    if (detail != null)
                      Text(detail!, style: v.typography.bodySmall),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the picker and returns the choice, or null if dismissed.
Future<CatalogChoice?> showCatalogPicker(
  BuildContext context, {
  required String title,
  String? scopeCategoryId,
  bool topicsOnly = false,
  List<String> existingNames = const [],
}) {
  return showModalBottomSheet<CatalogChoice>(
    context: context,
    isScrollControlled: true,
    backgroundColor:
        context.practiceTheme.visual.components.bottomSheet.background,
    builder: (_) => CatalogPickerSheet(
      title: title,
      scopeCategoryId: scopeCategoryId,
      topicsOnly: topicsOnly,
      existingNames: existingNames,
    ),
  );
}
