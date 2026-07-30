import 'package:meta/meta.dart';

import 'practice_catalog.dart';

/// What a search matched.
enum CatalogResultKind { category, topic }

/// One search hit, with the context that makes it meaningful.
///
/// [categoryName] is always carried for a topic, because several topics share a
/// name across categories — "Triads" is both a Fretboard Knowledge topic and a
/// Chords topic, and a result list that hides that is useless.
@immutable
class CatalogResult {
  const CatalogResult({
    required this.kind,
    required this.id,
    required this.name,
    this.categoryId,
    this.categoryName,
  });

  final CatalogResultKind kind;
  final String id;
  final String name;

  /// The owning category, for a topic result.
  final String? categoryId;
  final String? categoryName;

  bool get isTopic => kind == CatalogResultKind.topic;
}

/// Local, offline, case-insensitive search over the built-in catalog.
///
/// Small enough to scan directly: 15 categories and 147 topics is nothing, and
/// an index would be more code than it saves.
abstract final class CatalogSearch {
  /// Categories and topics matching [query], best matches first.
  ///
  /// An empty query returns every category, which is what the picker shows
  /// before the user types.
  static List<CatalogResult> search(String query, {int limit = 60}) {
    final needle = query.trim().toLowerCase();

    if (needle.isEmpty) {
      return [
        for (final category in PracticeCatalog.categories)
          CatalogResult(
            kind: CatalogResultKind.category,
            id: category.id,
            name: category.name,
          ),
      ];
    }

    final results = <CatalogResult>[];
    final ranks = <int>[];

    void add(CatalogResult result, String haystack) {
      final index = haystack.toLowerCase().indexOf(needle);
      if (index < 0) return;
      // A name that starts with the query beats one that merely contains it.
      results.add(result);
      ranks.add(index == 0 ? 0 : 1);
    }

    for (final category in PracticeCatalog.categories) {
      add(
        CatalogResult(
          kind: CatalogResultKind.category,
          id: category.id,
          name: category.name,
        ),
        category.name,
      );
    }

    for (final topic in PracticeCatalog.topics) {
      final category = PracticeCatalog.categoryOf(topic);
      add(
        CatalogResult(
          kind: CatalogResultKind.topic,
          id: topic.id,
          name: topic.name,
          categoryId: topic.categoryId,
          categoryName: category?.name,
        ),
        topic.name,
      );
    }

    final order = [for (var i = 0; i < results.length; i++) i]
      ..sort((a, b) {
        final byRank = ranks[a].compareTo(ranks[b]);
        if (byRank != 0) return byRank;
        // Categories before topics at equal rank: the broader suggestion first.
        final byKind = results[a].kind.index.compareTo(results[b].kind.index);
        if (byKind != 0) return byKind;
        return a.compareTo(b);
      });

    return [
      for (final index in order.take(limit)) results[index],
    ];
  }

  /// Topics matching [query] within one category, or across the whole catalog
  /// when [categoryId] is null.
  ///
  /// Used by Add Exercise: a section classified as Picking recommends picking
  /// topics, and an unclassified section searches all 147.
  static List<CatalogResult> searchTopics(
    String query, {
    String? categoryId,
    int limit = 60,
  }) {
    final needle = query.trim().toLowerCase();
    final source = categoryId == null
        ? PracticeCatalog.topics
        : PracticeCatalog.topicsIn(categoryId);

    final matches = [
      for (final topic in source)
        if (needle.isEmpty || topic.name.toLowerCase().contains(needle)) topic,
    ];

    return [
      for (final topic in matches.take(limit))
        CatalogResult(
          kind: CatalogResultKind.topic,
          id: topic.id,
          name: topic.name,
          categoryId: topic.categoryId,
          categoryName: PracticeCatalog.categoryOf(topic)?.name,
        ),
    ];
  }
}
