import 'package:practice_core/practice_core.dart';

/// The onboarding flow's working copy of the answers.
///
/// Mutable and nullable on purpose: this is a half-finished questionnaire, not
/// a profile. It becomes a [GuitarDNAProfile] only once every required answer
/// is present, which is what [isComplete] guards.
///
/// Going back must never lose an answer, so the flow keeps ONE of these and
/// edits it in place rather than rebuilding a profile per step.
class DnaAnswers {
  DnaAnswers();

  /// Re-opening an existing profile to change an answer.
  DnaAnswers.from(GuitarDNAProfile profile)
      : mission = profile.mission,
        inspirations = [...profile.inspirations],
        sessionDurationMinutes = profile.sessionDurationMinutes,
        daysPerWeek = profile.daysPerWeek,
        experience = profile.experience,
        weakness = profile.weakness,
        styles = [...profile.styles],
        dreamSkill = profile.dreamSkill,
        guitar = profile.guitar,
        playedWith = profile.playedWith,
        cleanSkills = profile.cleanSkills == null
            ? null
            : [...profile.cleanSkills!],
        problem = profile.problem,
        comingUp = profile.comingUp,
        currentSong = profile.currentSong,
        backAfterBreak = profile.backAfterBreak,
        stretchesBother = profile.stretchesBother,
        practiceWay = profile.practiceWay;

  Mission? mission;
  List<InspirationSelection> inspirations = [];
  int sessionDurationMinutes = 30;
  int daysPerWeek = 4;
  ExperienceProfile? experience;
  Weakness? weakness;
  List<MusicalStyle> styles = [];
  DreamSkill? dreamSkill;

  // Optional. Null means not answered.
  GuitarType? guitar;
  PlayedWith? playedWith;

  /// Empty is an answer: "none of these yet".
  List<CleanSkill>? cleanSkills;
  PracticeProblem? problem;
  ComingUp? comingUp;
  String? currentSong;
  bool backAfterBreak = false;
  bool stretchesBother = false;
  PracticeWay? practiceWay;

  /// The session lengths offered. Not a free number field: a slider that can
  /// land on 37 minutes invites a decision nobody wants to make.
  static const List<int> offeredDurations = [15, 30, 45, 60, 90, 120, 180];

  bool get isComplete =>
      mission != null &&
      experience != null &&
      weakness != null &&
      dreamSkill != null;

  bool get canAddInspiration =>
      inspirations.length < GuitarDNAProfile.maxInspirations;

  bool hasInspiration(String id) =>
      inspirations.any((i) => i.inspirationId == id);

  void toggleInspiration(String id, {String? customName}) {
    final index = inspirations.indexWhere((i) => i.inspirationId == id);
    if (index >= 0) {
      inspirations.removeAt(index);
      return;
    }
    if (!canChooseInspiration(id)) return;
    inspirations
      ..removeWhere((selection) => _isTyped(selection, id))
      ..add(InspirationSelection(inspirationId: id, customName: customName));
  }

  /// Whether there is room for [id], counting the place of the same guitarist
  /// typed by hand, which it takes over.
  bool canChooseInspiration(String id) =>
      canAddInspiration || inspirations.any((s) => _isTyped(s, id));

  static bool _isTyped(InspirationSelection selection, String id) {
    final typed = selection.customName;
    return typed != null && InspirationRegistry.matchTyped(typed)?.id == id;
  }

  /// A guitarist the app does not ship. Several may be added, each keeping the
  /// typed name, so the id carries the name to stay unique.
  void addCustomInspiration(String name) {
    final trimmed = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (trimmed.isEmpty || !canAddInspiration) return;

    // One the app knows is chosen as itself, or its authored traits are lost.
    final known = InspirationRegistry.matchTyped(trimmed);
    if (known != null) {
      if (!hasInspiration(known.id)) toggleInspiration(known.id);
      return;
    }

    final id = '${InspirationSelection.customInspirationId}:'
        '${trimmed.toLowerCase()}';
    if (hasInspiration(id)) return;
    inspirations.add(
      InspirationSelection(inspirationId: id, customName: trimmed),
    );
  }

  bool hasTrait(String inspirationId, String traitId) {
    for (final selection in inspirations) {
      if (selection.inspirationId == inspirationId) {
        return selection.traitIds.contains(traitId);
      }
    }
    return false;
  }

  void toggleTrait(String inspirationId, String traitId) {
    for (var i = 0; i < inspirations.length; i++) {
      final selection = inspirations[i];
      if (selection.inspirationId != inspirationId) continue;
      final traits = [...selection.traitIds];
      traits.contains(traitId) ? traits.remove(traitId) : traits.add(traitId);
      inspirations[i] = InspirationSelection(
        inspirationId: selection.inspirationId,
        customName: selection.customName,
        traitIds: traits,
      );
      return;
    }
  }

  void toggleStyle(MusicalStyle style) {
    styles.contains(style) ? styles.remove(style) : styles.add(style);
  }

  /// Unticking the last skill is "not answered", not "none of these yet".
  void toggleSkill(CleanSkill skill) {
    final skills = [...?cleanSkills];
    skills.contains(skill) ? skills.remove(skill) : skills.add(skill);
    cleanSkills = skills.isEmpty ? null : skills;
  }

  bool get hasNoSkillsYet => cleanSkills?.isEmpty ?? false;

  void toggleNoSkillsYet() => cleanSkills = hasNoSkillsYet ? null : [];

  /// The ways to practise that suit the other answers.
  List<PracticeWay> get offeredWays => PracticeWay.offeredTo(
        inspirationIds: [for (final i in inspirations) i.inspirationId],
        level: cleanSkills == null
            ? null
            : SkillLevel.forCount(cleanSkills!.length),
        handsNeedCare: backAfterBreak || stretchesBother,
      );

  /// The traits offered for one selection.
  ///
  /// A built-in guitarist has authored traits; anyone else gets the general
  /// set, so a player is never blocked for choosing someone we do not ship.
  List<InspirationTrait> traitsFor(InspirationSelection selection) =>
      InspirationRegistry.traitsFor(selection.inspirationId);

  /// Builds the profile. Only valid once [isComplete].
  GuitarDNAProfile toProfile({
    required String id,
    required DateTime nowUtc,
    DateTime? createdAtUtc,
  }) {
    final profile = GuitarDNAProfile(
      id: id,
      createdAtUtc: createdAtUtc ?? nowUtc,
      updatedAtUtc: nowUtc,
      mission: mission!,
      inspirations: [...inspirations],
      sessionDurationMinutes: sessionDurationMinutes,
      daysPerWeek: daysPerWeek,
      experience: experience!,
      weakness: weakness!,
      styles: [...styles],
      dreamSkill: dreamSkill!,
      guitar: guitar,
      playedWith: playedWith,
      cleanSkills: cleanSkills == null ? null : [...cleanSkills!],
      problem: problem,
      comingUp: comingUp,
      currentSong: currentSong,
      backAfterBreak: backAfterBreak,
      stretchesBother: stretchesBother,
      practiceWay: practiceWay,
    );

    // The snapshot is stored alongside the answers so a profile still reads
    // sensibly if the presets are retuned later. The answers stay the truth.
    final result = DnaEngine.compute(profile);
    return profile.copyWith(
      computedCategoryWeights: result.categoryScores,
      generatedPathName: result.pathName,
      generatedSummary: result.summary,
    );
  }
}
