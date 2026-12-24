import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Drift-backed Guitar DNA answers.
///
/// Stores what the player said, not what the presets currently think. Artist
/// weight matrices stay in bundled configuration, so tuning a recommendation
/// is a code change rather than a migration.
class DriftDnaRepository implements DnaRepository {
  DriftDnaRepository(this._db);

  final PracticeDatabase _db;

  @override
  Future<GuitarDNAProfile?> load() async {
    final row = await _db.select(_db.guitarDnaProfiles).getSingleOrNull();
    if (row == null) return null;

    final inspirations = await (_db.select(_db.profileInspirations)
          ..where((t) => t.profileId.equals(row.id))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
    final traits = await (_db.select(_db.profileInspirationTraits)
          ..where((t) => t.profileId.equals(row.id)))
        .get();
    final styles = await (_db.select(_db.profileStyles)
          ..where((t) => t.profileId.equals(row.id)))
        .get();

    return GuitarDNAProfile(
      id: row.id,
      createdAtUtc: fromStoredTime(row.createdAtUtc),
      updatedAtUtc: fromStoredTime(row.updatedAtUtc),
      mission: _byName(Mission.values, row.mission, Mission.techniqueUnreal),
      sessionDurationMinutes: row.durationMinutes,
      daysPerWeek: row.daysPerWeek,
      experience: _byName(
        ExperienceProfile.values,
        row.experience,
        ExperienceProfile.plateaued,
      ),
      weakness: _byName(Weakness.values, row.weakness, Weakness.timing),
      dreamSkill:
          _byName(DreamSkill.values, row.dreamSkill, DreamSkill.playClean),
      inspirations: [
        for (final inspiration in inspirations)
          InspirationSelection.stored(
            inspirationId: inspiration.inspirationId,
            customDisplayNameOrNull: inspiration.customDisplayName,
            traitIds: [
              for (final trait in traits)
                if (trait.inspirationId == inspiration.inspirationId)
                  trait.traitId,
            ],
          ),
      ],
      styles: [
        for (final style in styles)
          _byNameOrNull(MusicalStyle.values, style.styleId),
      ].whereType<MusicalStyle>().toList(),
      computedCategoryWeights: _decodeWeights(row.computedWeights),
      generatedPathName: row.generatedPathName,
      generatedSummary: row.generatedSummary,
      guitar: _byNameOrNull(GuitarType.values, row.guitar),
      playedWith: _byNameOrNull(PlayedWith.values, row.playedWith),
      cleanSkills: _decodeSkills(row.cleanSkills),
      problem: _byNameOrNull(PracticeProblem.values, row.problem),
      comingUp: _byNameOrNull(ComingUp.values, row.comingUp),
      currentSong: row.currentSong,
      backAfterBreak: row.backAfterBreak ?? false,
      stretchesBother: row.stretchesBother ?? false,
      practiceWay: _byNameOrNull(PracticeWay.values, row.practiceWay),
    );
  }

  @override
  Future<void> save(GuitarDNAProfile profile) async {
    // One transaction: a half-written profile would ask the player questions
    // they have already answered.
    await _db.transaction(() async {
      await _db.delete(_db.guitarDnaProfiles).go();

      await _db.into(_db.guitarDnaProfiles).insert(
            GuitarDnaProfilesCompanion.insert(
              id: profile.id,
              mission: profile.mission.name,
              durationMinutes: profile.sessionDurationMinutes,
              daysPerWeek: profile.daysPerWeek,
              experience: profile.experience.name,
              weakness: profile.weakness.name,
              dreamSkill: profile.dreamSkill.name,
              generatedPathName: Value(profile.generatedPathName),
              generatedSummary: Value(profile.generatedSummary),
              computedWeights:
                  Value(_encodeWeights(profile.computedCategoryWeights)),
              guitar: Value(profile.guitar?.name),
              playedWith: Value(profile.playedWith?.name),
              cleanSkills: Value(
                profile.cleanSkills?.map((skill) => skill.name).join(','),
              ),
              problem: Value(profile.problem?.name),
              comingUp: Value(profile.comingUp?.name),
              currentSong: Value(profile.currentSong),
              backAfterBreak: Value(profile.backAfterBreak),
              stretchesBother: Value(profile.stretchesBother),
              practiceWay: Value(profile.practiceWay?.name),
              createdAtUtc: toStoredTime(profile.createdAtUtc),
              updatedAtUtc: toStoredTime(profile.updatedAtUtc),
            ),
          );

      for (var i = 0; i < profile.inspirations.length; i++) {
        final selection = profile.inspirations[i];
        await _db.into(_db.profileInspirations).insert(
              ProfileInspirationsCompanion.insert(
                profileId: profile.id,
                inspirationId: selection.inspirationId,
                customDisplayName: Value(selection.customName),
                position: i,
              ),
            );
        for (final traitId in selection.traitIds) {
          await _db.into(_db.profileInspirationTraits).insert(
                ProfileInspirationTraitsCompanion.insert(
                  profileId: profile.id,
                  inspirationId: selection.inspirationId,
                  traitId: traitId,
                ),
                mode: InsertMode.insertOrIgnore,
              );
        }
      }

      for (final style in profile.styles) {
        await _db.into(_db.profileStyles).insert(
              ProfileStylesCompanion.insert(
                profileId: profile.id,
                styleId: style.name,
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
    });
  }

  @override
  Future<void> clear() async {
    // Answers only. Routines and history are the player's work and are never
    // touched by resetting a profile.
    await _db.delete(_db.guitarDnaProfiles).go();
  }

  static T _byName<T extends Enum>(List<T> values, String name, T fallback) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    // An unreadable answer takes a safe default rather than losing the profile.
    return fallback;
  }

  /// Null stays "not asked", and so does a list with nothing readable in it.
  static List<CleanSkill>? _decodeSkills(String? stored) {
    if (stored == null) return null;
    if (stored.isEmpty) return const [];
    final skills = [
      for (final name in stored.split(','))
        _byNameOrNull(CleanSkill.values, name),
    ].nonNulls.toList();
    return skills.isEmpty ? null : skills;
  }

  static T? _byNameOrNull<T extends Enum>(List<T> values, String? name) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return null;
  }

  static String? _encodeWeights(Map<String, double> weights) {
    if (weights.isEmpty) return null;
    final keys = weights.keys.toList()..sort();
    return [
      for (final key in keys) '$key=${weights[key]!.toStringAsFixed(4)}',
    ].join(',');
  }

  static Map<String, double> _decodeWeights(String? stored) {
    if (stored == null || stored.trim().isEmpty) return const {};
    final result = <String, double>{};
    for (final part in stored.split(',')) {
      final index = part.lastIndexOf('=');
      if (index <= 0) continue;
      final value = double.tryParse(part.substring(index + 1));
      if (value == null) continue;
      result[part.substring(0, index)] = value;
    }
    return result;
  }
}
