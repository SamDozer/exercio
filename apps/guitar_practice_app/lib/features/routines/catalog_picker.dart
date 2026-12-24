import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/practice_theme.dart';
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
        customName = null,
        exerciseId = null;

  const CatalogChoice.topic(this.topic, {this.category})
      : customName = null,
        exerciseId = null;

  const CatalogChoice.custom(String this.customName)
      : category = null,
        topic = null,
        exerciseId = null;

  /// One of the user's own exercises, chosen by identity rather than by name.
  ///
  /// Matching by name would silently merge two exercises a user deliberately
  /// called the same thing.
  const CatalogChoice.exercise(String this.exerciseId, String this.customName)
      : category = null,
        topic = null;

  final PracticeCategory? category;
  final PracticeTopic? topic;
  final String? customName;
  final String? exerciseId;

  bool get isCustom => customName != null && exerciseId == null;

  /// The name this choice would give a section or exercise.
  String get name =>
      customName ?? currentL10n.term(topic?.name ?? category?.name ?? '');
}

/// Searchable recommendations, with typing anything as a first-class option.
///
/// Used for both Add Section and Add Exercise: the difference is what is
/// offered, not how choosing works.
///
/// Two lists, kept conceptually apart. **Recommended** is the Practice Library
/// — things the user could practise. **Recent** is their own exercises — things
/// they already have. Merging them into one list would make it impossible to
/// tell which was which.
class CatalogPickerSheet extends StatefulWidget {
  const CatalogPickerSheet({
    required this.title,
    this.scopeCategoryId,
    this.topicsOnly = false,
    this.recentQuery,
    super.key,
  });

  final String title;

  /// When set, recommendations start inside this category — an Add Exercise in
  /// a section classified as Picking suggests picking topics first.
  final String? scopeCategoryId;

  /// True for Add Exercise: categories are not offered as exercises.
  final bool topicsOnly;

  /// The user's own exercises. Absent means they are simply not offered, which
  /// is what Add Section wants.
  final RecentExerciseQuery? recentQuery;

  /// How many of the user's own exercises are shown before the fold.
  ///
  /// Nineteen rows of "Recent" buries the recommendations underneath them and
  /// turns a two-second decision into a scroll.
  static const int collapsedRecentCount = 3;

  @override
  State<CatalogPickerSheet> createState() => _CatalogPickerSheetState();
}

class _CatalogPickerSheetState extends State<CatalogPickerSheet> {
  final _controller = TextEditingController();
  String _query = '';
  PracticeCategory? _openCategory;

  RecentExercisePage _recent = RecentExercisePage.empty;
  List<RecentExercise> _searchResults = const [];
  bool _expanded = false;
  bool _loading = false;

  /// Guards against a slow query landing after a newer one.
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _openCategory = PracticeCatalog.findCategory(widget.scopeCategoryId);
    // Collapsed by definition: the sheet is built fresh every time it opens,
    // so nothing has to reset expansion — there is no state to persist.
    _loadRecent();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const int _collapsed = CatalogPickerSheet.collapsedRecentCount;

  /// Expanding asks for the whole library, whose size the collapsed page
  /// already reported — so "Show all 19" fetches nineteen, not a guess.
  int get _expandedLimit => _recent.total > 0 ? _recent.total : _collapsed;

  bool get _isSearching => _query.trim().isNotEmpty;

  String? get _relevanceCategoryId => _openCategory?.id;

  Future<void> _loadRecent() async {
    final query = widget.recentQuery;
    if (query == null) return;

    final request = ++_requestId;
    setState(() => _loading = true);
    try {
      final page = await query.recentExercises(
        categoryId: _relevanceCategoryId,
        // Expanded asks for everything the library holds; collapsed asks for
        // three rows, and gets the total without fetching the rest.
        limit: _expanded ? _expandedLimit : _collapsed,
      );
      if (!mounted || request != _requestId) return;
      setState(() {
        _recent = page;
        _loading = false;
      });
    } on Object {
      if (!mounted || request != _requestId) return;
      // A picker that cannot read history still has to let the user add an
      // exercise. Recents are a convenience, never a prerequisite.
      setState(() {
        _recent = RecentExercisePage.empty;
        _loading = false;
      });
    }
  }

  Future<void> _runSearch(String value) async {
    final query = widget.recentQuery;
    if (query == null) return;

    final request = ++_requestId;
    try {
      final results = await query.searchExercises(
        value,
        categoryId: _relevanceCategoryId,
      );
      if (!mounted || request != _requestId) return;
      setState(() => _searchResults = results);
    } on Object {
      if (!mounted || request != _requestId) return;
      setState(() => _searchResults = const []);
    }
  }

  void _onQueryChanged(String value) {
    setState(() => _query = value);
    // Searching never requires expanding first: a typed query reaches the whole
    // library directly.
    value.trim().isEmpty ? _loadRecent() : _runSearch(value);
  }

  void _toggleExpanded() {
    setState(() => _expanded = !_expanded);
    _loadRecent();
  }

  void _choose(CatalogChoice choice) => Navigator.of(context).pop(choice);

  List<CatalogResult> get _results {
    if (widget.topicsOnly) {
      return CatalogSearch.searchTopics(
        _query,
        translate: translatedName,
        // A typed query searches the whole catalog; an empty one stays in the
        // section's own category, which is the useful default.
        categoryId: _query.isEmpty ? _openCategory?.id : null,
      );
    }
    if (_openCategory != null && _query.isEmpty) {
      return CatalogSearch.searchTopics(
        '',
        translate: translatedName,
        categoryId: _openCategory!.id,
      );
    }
    return CatalogSearch.search(_query, translate: translatedName);
  }

  /// The exercise rows to draw right now.
  List<RecentExercise> get _visibleExercises =>
      _isSearching ? _searchResults : _recent.items;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final typed = _controller.text.trim();
    final results = _results;
    final exercises = _visibleExercises;
    final showExpandControl =
        !_isSearching && !_loading && _recent.total > _collapsed;

    final open = _openCategory;
    final scope = open == null ? null : context.l10n.term(open.name);
    final recentLabel = _isSearching
        ? context.l10n.yourExercises
        : scope == null
            ? context.l10n.recentExercises
            : context.l10n.recentIn(scope);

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
                          tooltip: context.l10n.allCategories,
                          onPressed: () {
                            setState(() {
                              _openCategory = null;
                              _expanded = false;
                            });
                            _loadRecent();
                          },
                        ),
                      Expanded(
                        child: Text(
                          scope ?? widget.title,
                          style: v.typography.headingSmall,
                        ),
                      ),
                    ],
                  ),
                  if (_openCategory?.description != null) ...[
                    SizedBox(height: v.spacing.xs),
                    Text(
                      context.l10n.term(_openCategory!.description!),
                      style: v.typography.bodySmall,
                    ),
                  ],
                  SizedBox(height: v.spacing.sm),
                  // Always above the lists, and never gated behind expanding
                  // anything.
                  TextField(
                    key: const Key('picker.search'),
                    controller: _controller,
                    autofocus: false,
                    style: v.typography.bodyLarge,
                    decoration: InputDecoration(
                      hintText: context.l10n.searchHint,
                      prefixIcon: const Icon(Icons.search),
                      labelStyle: v.typography.labelMedium,
                    ),
                    onChanged: _onQueryChanged,
                  ),
                ],
              ),
            ),
            Flexible(
              // Slivers, not a ListView of children: every row below the fold
              // must stay unbuilt, whether the library holds ten exercises or a
              // thousand.
              child: CustomScrollView(
                key: const Key('picker.results'),
                shrinkWrap: true,
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
                    sliver: SliverList.list(
                      children: [
                        // Typing wins. Whatever the catalog suggests, the
                        // user's own words are always one tap away.
                        if (typed.isNotEmpty)
                          _PickerRow(
                            key: const Key('picker.custom'),
                            label: context.l10n.createNamed(typed),
                            icon: Icons.add,
                            emphasised: true,
                            onTap: () => _choose(CatalogChoice.custom(typed)),
                          ),
                        if (_openCategory != null && !widget.topicsOnly)
                          _PickerRow(
                            key: const Key('picker.useCategory'),
                            label: context.l10n.useAsSection(
                                context.l10n.term(_openCategory!.name)),
                            icon: Icons.folder_outlined,
                            emphasised: true,
                            onTap: () =>
                                _choose(CatalogChoice.category(_openCategory!)),
                          ),
                      ],
                    ),
                  ),

                  // Recommendations come first when they are ABOUT something:
                  // ten Technique topics beat repeating what you already own.
                  // Unscoped they are the whole catalog, and burying the user's
                  // own exercises under 161 generic rows helps nobody — so
                  // there, recents lead.
                  if (_recommendationsLead) ...[
                    ..._recommendationSlivers(v, results, scope),
                    ..._recentSlivers(
                        v, exercises, recentLabel, showExpandControl),
                  ] else ...[
                    ..._recentSlivers(
                        v, exercises, recentLabel, showExpandControl),
                    ..._recommendationSlivers(v, results, scope),
                  ],

                  if (results.isEmpty && exercises.isEmpty && typed.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(v.spacing.md),
                        child: Text(
                          context.l10n.nothingMatches,
                          style: v.typography.bodySmall,
                        ),
                      ),
                    ),
                  SliverToBoxAdapter(child: SizedBox(height: v.spacing.md)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Whether the Practice Library goes above the user's own exercises.
  ///
  /// Only when it is a short, specific list: a section classified as Technique
  /// recommends about ten topics, and those belong at the top.
  bool get _recommendationsLead => _openCategory != null && !_isSearching;

  List<Widget> _recommendationSlivers(
    VisualProfile v,
    List<CatalogResult> results,
    String? scope,
  ) =>
      [
        if (results.isNotEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
            sliver: SliverToBoxAdapter(
              child: _SectionLabel(
                scope != null && _query.isEmpty
                    ? context.l10n.recommendedFor(scope)
                    : context.l10n.recommended,
              ),
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
          sliver: SliverList.builder(
            itemCount: results.length,
            itemBuilder: (context, index) => _buildResult(results[index]),
          ),
        ),
      ];

  List<Widget> _recentSlivers(
    VisualProfile v,
    List<RecentExercise> exercises,
    String label,
    bool showExpandControl,
  ) =>
      [
        if (exercises.isNotEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
            sliver: SliverToBoxAdapter(child: _SectionLabel(label)),
          ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
          sliver: SliverList.builder(
            itemCount: exercises.length,
            itemBuilder: (context, index) => _buildExercise(exercises[index]),
          ),
        ),
        if (showExpandControl)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
            sliver: SliverToBoxAdapter(
              child: _ExpandControl(
                expanded: _expanded,
                total: _recent.total,
                onTap: _toggleExpanded,
              ),
            ),
          ),
      ];

  Widget _buildResult(CatalogResult result) => _PickerRow(
        key: Key('picker.result.${result.id}'),
        label: result.name,
        // The category is part of what a topic means: "Triads" under Chords is
        // not "Triads" under Fretboard Knowledge.
        detail: result.isTopic ? result.categoryName : null,
        icon:
            result.isTopic ? Icons.local_offer_outlined : Icons.folder_outlined,
        trailing:
            result.isTopic ? null : const Icon(Icons.chevron_right, size: 20),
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
              _openCategory = PracticeCatalog.findCategory(result.id);
              _controller.clear();
              _query = '';
              _expanded = false;
            });
            _loadRecent();
          }
        },
      );

  Widget _buildExercise(RecentExercise exercise) => _PickerRow(
        key: Key('picker.exercise.${exercise.id}'),
        label: exercise.name,
        // Says plainly where an unrelated one came from, rather than quietly
        // implying it belongs to this category.
        detail: _openCategory == null || exercise.matchesCategory
            ? null
            : context.l10n.fromOther,
        icon: Icons.history,
        onTap: () =>
            _choose(CatalogChoice.exercise(exercise.id, exercise.name)),
      );
}

/// "Show all 19" / "Show less".
class _ExpandControl extends StatelessWidget {
  const _ExpandControl({
    required this.expanded,
    required this.total,
    required this.onTap,
  });

  final bool expanded;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final label =
        expanded ? context.l10n.showLess : context.l10n.showAll(total);

    return Semantics(
      button: true,
      expanded: expanded,
      label: label,
      excludeSemantics: true,
      container: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: const Key('picker.recent.expand'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(v.shapes.controlRadius),
          child: Container(
            constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
            padding: EdgeInsets.symmetric(
              horizontal: v.spacing.md,
              vertical: v.spacing.sm,
            ),
            child: Row(
              children: [
                Text(
                  label,
                  style:
                      v.typography.labelLarge.copyWith(color: v.colors.primary),
                ),
                SizedBox(width: v.spacing.xs),
                Icon(
                  expanded ? Icons.expand_less : Icons.expand_more,
                  size: 20,
                  color: v.colors.primary,
                ),
              ],
            ),
          ),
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
          constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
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
  RecentExerciseQuery? recentQuery,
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
      recentQuery: recentQuery,
    ),
  );
}
