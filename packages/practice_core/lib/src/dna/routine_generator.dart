import 'package:meta/meta.dart';

import '../catalog/practice_catalog.dart';
import '../content/tempo_progression_policy.dart';
import 'dna_engine.dart';
import 'guitar_dna.dart';
import 'inspiration_registry.dart';
import 'player_answers.dart';
import 'recommendation_weights.dart';
import 'routine_rules.dart';

/// One proposed section: a catalog category, some minutes, some topics.
///
/// A **draft**. Nothing is persisted until the player says so, and every field
/// is editable before that.
@immutable
class DraftSection {
  const DraftSection({
    required this.categoryId,
    required this.name,
    required this.minutes,
    this.topicIds = const [],
    this.reasons = const [],
    this.song,
  });

  final String categoryId;
  final String name;
  final int minutes;

  /// Recommended topics inside this section, best first.
  final List<String> topicIds;

  /// Why this section is here, in the player's own words.
  final List<RecommendationReason> reasons;

  /// The song the player is learning, practised first in this section.
  final String? song;

  DraftSection copyWith({int? minutes, List<String>? topicIds}) =>
      DraftSection(
        categoryId: categoryId,
        name: name,
        minutes: minutes ?? this.minutes,
        topicIds: topicIds ?? this.topicIds,
        reasons: reasons,
        song: song,
      );
}

/// A generated routine, before it becomes a real one.
@immutable
class RoutineDraft {
  const RoutineDraft({
    required this.name,
    required this.sections,
    required this.totalMinutes,
  });

  final String name;
  final List<DraftSection> sections;
  final int totalMinutes;

  /// The sum of the sections. Always equal to the requested duration.
  int get allocatedMinutes =>
      sections.fold(0, (total, section) => total + section.minutes);
}

/// Turns a computed profile into an editable routine draft.
///
/// Deterministic: the same answers always produce the same routine, which is
/// what makes this debuggable and testable. There is no randomness anywhere.
abstract final class RoutineGenerator {
  /// The shortest section worth having. Below this it is a gesture, not
  /// practice — "Theory, 47 seconds" helps nobody.
  static const int minimumSectionMinutes = 3;

  /// How many sections a session of each length can carry without becoming a
  /// list of fragments.
  static int sectionCountFor(int minutes) {
    if (minutes <= 15) return 3;
    if (minutes <= 30) return 4;
    if (minutes <= 45) return 5;
    if (minutes <= 60) return 6;
    if (minutes <= 90) return 8;
    if (minutes <= 120) return 9;
    return 11;
  }

  /// The tempo to climb through in a section, or null when nothing is known
  /// about what the player can do.
  static TempoProgressionPolicy? tempoFor(
    GuitarDNAProfile profile,
    String categoryId,
  ) =>
      RoutineRules(profile, minimumSectionMinutes).tempoFor(categoryId);

  /// Whether every exercise gets a time of its own.
  static bool timesEachExercise(GuitarDNAProfile profile) =>
      profile.problem == PracticeProblem.unsure;

  /// Broad families, used only to stop one strong preference filling the whole
  /// routine with near-identical sections.
  static const Map<String, String> _families = {
    Cat.warmUp: 'technical',
    Cat.picking: 'technical',
    Cat.legato: 'technical',
    Cat.speed: 'technical',
    Cat.technique: 'technical',
    Cat.rhythm: 'musical',
    Cat.musicianship: 'musical',
    Cat.ear: 'musical',
    Cat.fretboard: 'knowledge',
    Cat.theory: 'knowledge',
    Cat.chords: 'knowledge',
    Cat.improvisation: 'creative',
    Cat.vocabulary: 'creative',
    Cat.creativity: 'creative',
    Cat.repertoire: 'creative',
  };

  static RoutineDraft generate(
    GuitarDNAProfile profile, {
    RecommendationWeights weights = RecommendationWeights.defaults,
    DnaResult? precomputed,
  }) {
    final result = precomputed ?? DnaEngine.compute(profile, weights: weights);
    final total = profile.sessionDurationMinutes;
    final rules = RoutineRules(profile, minimumSectionMinutes);

    final scores = {
      for (final MapEntry(:key, :value) in result.categoryScores.entries)
        if (rules.hasTopics(key)) key: value + rules.categoryShift(key),
    };
    final ranked = scores.keys.toList()
      ..sort((a, b) {
        final byScore = scores[b]!.compareTo(scores[a]!);
        return byScore != 0 ? byScore : a.compareTo(b);
      });

    final chosen = rules.choose(
      ranked: ranked,
      plainCount: sectionCountFor(total),
      pick: (chosen, count) => _chooseCategories(ranked, chosen, count),
    );
    final minutes = rules.split(chosen, scores, _allocate);

    final sections = <DraftSection>[];
    for (var i = 0; i < chosen.length; i++) {
      final categoryId = chosen[i];
      final category = PracticeCatalog.findCategory(categoryId);
      final (specific, general) = rules.reasonsFor(categoryId);
      sections.add(
        DraftSection(
          categoryId: categoryId,
          name: category?.name ?? categoryId,
          minutes: minutes[i],
          song: categoryId == Cat.repertoire ? rules.song : null,
          topicIds: _rankTopics(categoryId, profile, rules),
          reasons: [
            ...specific,
            ...?result.reasons[categoryId],
            ...general,
          ],
        ),
      );
    }

    return RoutineDraft(
      name: result.pathName,
      sections: sections,
      totalMinutes: total,
    );
  }

  /// Picks the categories, strongest first, with a light diversity rule.
  ///
  /// The rule exists so a technique-heavy profile does not produce Picking,
  /// Speed, Legato, Technique, Warm-up and nothing else. It is deliberately
  /// weak: a strong preference still wins, it just cannot take *every* slot.
  static List<String> _chooseCategories(
    List<String> ranked,
    List<String> forced,
    int wanted,
  ) {
    final chosen = [...forced];
    final perFamily = <String, int>{};
    for (final categoryId in forced) {
      final family = _families[categoryId] ?? 'other';
      perFamily[family] = (perFamily[family] ?? 0) + 1;
    }

    // No family may hold more than roughly half the routine.
    final familyCap = (wanted / 2).ceil();

    for (final categoryId in ranked) {
      if (chosen.length >= wanted) break;
      if (chosen.contains(categoryId)) continue;
      final family = _families[categoryId] ?? 'other';
      if ((perFamily[family] ?? 0) >= familyCap) continue;
      chosen.add(categoryId);
      perFamily[family] = (perFamily[family] ?? 0) + 1;
    }

    // If the cap kept the routine short, fill from the ranking regardless —
    // the player's preferences matter more than the balance heuristic.
    for (final categoryId in ranked) {
      if (chosen.length >= wanted) break;
      if (!chosen.contains(categoryId)) chosen.add(categoryId);
    }

    return chosen;
  }

  /// Splits [total] minutes across [categories], proportionally to score.
  ///
  /// Guarantees: every section gets at least [minimumSectionMinutes], every
  /// value is a whole number, and the sum is EXACTLY [total].
  static List<int> _allocate(
    List<String> categories,
    Map<String, double> scores,
    int total,
  ) {
    if (categories.isEmpty) return const [];

    // If the floor cannot be met, carry fewer sections rather than produce
    // meaningless slivers.
    final affordable = total ~/ minimumSectionMinutes;
    final count = categories.length > affordable ? affordable : categories.length;
    if (count <= 0) return [total];

    final used = categories.take(count).toList();
    final weights = [for (final id in used) (scores[id] ?? 0).clamp(0.001, 2.0)];
    final weightTotal = weights.reduce((a, b) => a + b);

    // Distribute the discretionary time above the floors.
    final floors = minimumSectionMinutes * count;
    final discretionary = total - floors;

    final minutes = <int>[];
    final remainders = <double>[];
    for (var i = 0; i < count; i++) {
      final exact = discretionary * (weights[i] / weightTotal);
      final whole = exact.floor();
      minutes.add(minimumSectionMinutes + whole);
      remainders.add(exact - whole);
    }

    // Hand out what rounding left over, largest remainder first, ties by
    // position — deterministic, and the sum lands exactly on the target.
    var leftover = total - minutes.reduce((a, b) => a + b);
    final order = [for (var i = 0; i < count; i++) i]
      ..sort((a, b) {
        final byRemainder = remainders[b].compareTo(remainders[a]);
        return byRemainder != 0 ? byRemainder : a.compareTo(b);
      });

    var cursor = 0;
    while (leftover > 0) {
      minutes[order[cursor % count]] += 1;
      leftover--;
      cursor++;
    }

    return minutes;
  }

  /// Ranks the topics inside one category for this profile.
  ///
  /// Only ever returns topics that exist in the Stage 10.5 catalog: the
  /// generator recommends from the library, it never invents content.
  static List<String> _rankTopics(
    String categoryId,
    GuitarDNAProfile profile,
    RoutineRules rules,
  ) {
    final topics = [
      for (final topic in PracticeCatalog.topicsIn(categoryId))
        if (rules.allows(topic.id)) topic,
    ];
    if (topics.isEmpty) return const [];

    final scores = <String, double>{
      // A small position-based prior keeps the order stable and sensible when
      // nothing else distinguishes two topics.
      for (var i = 0; i < topics.length; i++)
        topics[i].id: (topics.length - i) / (topics.length * 100),
    };

    void boost(Iterable<String> topicIds, double amount) {
      for (final id in topicIds) {
        if (!scores.containsKey(id)) continue;
        scores[id] = scores[id]! + amount;
      }
    }

    // Strongest signals first, mirroring the category weighting.
    boost(DnaWeightTables.dreamSkillTopics[profile.dreamSkill] ?? const [], 1.75);
    boost(DnaWeightTables.weaknessTopics[profile.weakness] ?? const [], 1.50);

    for (final selection in profile.inspirations) {
      for (final traitId in selection.traitIds) {
        final trait = InspirationRegistry.findTrait(traitId);
        boost(trait?.topicAffinities ?? const [], 1.25);
      }
    }

    for (final style in profile.styles) {
      boost(DnaWeightTables.styleTopics[style] ?? const [], 0.60);
    }

    rules.topicShifts.forEach((id, amount) => boost([id], amount));

    final ranked = scores.keys.toList()
      ..sort((a, b) {
        final byScore = scores[b]!.compareTo(scores[a]!);
        return byScore != 0 ? byScore : a.compareTo(b);
      });

    return ranked.take(rules.topicsIn(categoryId)).toList();
  }
}
