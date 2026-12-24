import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

import 'support/test_database.dart';

void main() {
  late PracticeDatabase db;
  late DriftDnaRepository dna;

  setUp(() {
    db = newTestDatabase();
    dna = DriftDnaRepository(db);
  });

  tearDown(() => db.close());

  GuitarDNAProfile sample({
    List<InspirationSelection> inspirations = const [
      InspirationSelection(
        inspirationId: 'inspiration:guthrie-govan',
        traitIds: ['trait:govan:phrasing', 'trait:govan:legato'],
      ),
      InspirationSelection(
        inspirationId: 'inspiration:plini',
        traitIds: ['trait:plini:odd-meters'],
      ),
    ],
  }) =>
      GuitarDNAProfile(
        id: 'dna-1',
        createdAtUtc: testNow,
        updatedAtUtc: testNow,
        mission: Mission.solosTellStories,
        inspirations: inspirations,
        sessionDurationMinutes: 60,
        daysPerWeek: 5,
        experience: ExperienceProfile.repetitiveImproviser,
        weakness: Weakness.rhythm,
        dreamSkill: DreamSkill.improvise,
        styles: const [MusicalStyle.fusion, MusicalStyle.progressive],
        computedCategoryWeights: const {'category:rhythm': 0.85},
        generatedPathName: 'Rhythmic Melodic Improviser',
        generatedSummary: 'This path leans on rhythm and improvisation.',
      );

  GuitarDNAProfile optional(List<CleanSkill> skills) => GuitarDNAProfile(
        id: 'dna-1',
        createdAtUtc: testNow,
        updatedAtUtc: testNow,
        mission: Mission.solosTellStories,
        sessionDurationMinutes: 60,
        daysPerWeek: 5,
        experience: ExperienceProfile.repetitiveImproviser,
        weakness: Weakness.rhythm,
        dreamSkill: DreamSkill.improvise,
        guitar: GuitarType.classical,
        playedWith: PlayedWith.both,
        cleanSkills: skills,
        problem: PracticeProblem.unsure,
        comingUp: ComingUp.exam,
        currentSong: 'لاما بدا',
        backAfterBreak: true,
        stretchesBother: true,
        practiceWay: PracticeWay.wholeNeck,
      );

  test('a fresh install simply has no profile', () async {
    expect(await dna.load(), isNull);
  });

  test('every answer round-trips', () async {
    await dna.save(sample());

    final loaded = (await dna.load())!;
    expect(loaded.id, 'dna-1');
    expect(loaded.mission, Mission.solosTellStories);
    expect(loaded.sessionDurationMinutes, 60);
    expect(loaded.daysPerWeek, 5);
    expect(loaded.experience, ExperienceProfile.repetitiveImproviser);
    expect(loaded.weakness, Weakness.rhythm);
    expect(loaded.dreamSkill, DreamSkill.improvise);
    expect(loaded.styles, [MusicalStyle.fusion, MusicalStyle.progressive]);
    expect(loaded.generatedPathName, 'Rhythmic Melodic Improviser');
    expect(
      loaded.computedCategoryWeights['category:rhythm'],
      closeTo(0.85, 0.001),
    );
  });

  test('the optional answers round-trip, and stay unasked when unasked',
      () async {
    await dna.save(sample());
    var loaded = (await dna.load())!;
    expect(loaded.guitar, isNull);
    expect(loaded.playedWith, isNull);
    expect(loaded.cleanSkills, isNull);
    expect(loaded.problem, isNull);
    expect(loaded.comingUp, isNull);
    expect(loaded.currentSong, isNull);
    expect(loaded.backAfterBreak, isFalse);
    expect(loaded.stretchesBother, isFalse);
    expect(loaded.practiceWay, isNull);

    await dna.save(optional(CleanSkill.values));
    loaded = (await dna.load())!;
    expect(loaded.guitar, GuitarType.classical);
    expect(loaded.playedWith, PlayedWith.both);
    expect(loaded.cleanSkills, CleanSkill.values);
    expect(loaded.problem, PracticeProblem.unsure);
    expect(loaded.comingUp, ComingUp.exam);
    expect(loaded.currentSong, 'لاما بدا');
    expect(loaded.backAfterBreak, isTrue);
    expect(loaded.stretchesBother, isTrue);
    expect(loaded.practiceWay, PracticeWay.wholeNeck);

    await dna.save(optional(const []));
    expect((await dna.load())!.cleanSkills, isEmpty,
        reason: '"none of these yet" is an answer');
  });

  test('optional answers this version cannot read count as not asked',
      () async {
    await dna.save(optional(CleanSkill.values));
    await db.customStatement(
      "UPDATE guitar_dna_profiles SET guitar = 'harp', practice_way = 'x', "
      "clean_skills = 'wholeSong,juggling';",
    );
    var loaded = (await dna.load())!;
    expect(loaded.guitar, isNull);
    expect(loaded.practiceWay, isNull);
    expect(loaded.cleanSkills, [CleanSkill.wholeSong]);

    await db.customStatement(
      "UPDATE guitar_dna_profiles SET clean_skills = 'juggling';",
    );
    loaded = (await dna.load())!;
    expect(loaded.cleanSkills, isNull, reason: 'not "none of these yet"');
  });

  test('inspirations keep their order and their traits', () async {
    await dna.save(sample());

    final loaded = (await dna.load())!;
    expect(
      loaded.inspirations.map((i) => i.inspirationId),
      ['inspiration:guthrie-govan', 'inspiration:plini'],
    );
    expect(
      loaded.inspirations.first.traitIds.toSet(),
      {'trait:govan:phrasing', 'trait:govan:legato'},
    );
    expect(loaded.inspirations[1].traitIds, ['trait:plini:odd-meters']);
  });

  test('a typed-in guitarist keeps the name the player wrote', () async {
    await dna.save(
      sample(
        inspirations: const [
          InspirationSelection(
            inspirationId: InspirationSelection.customInspirationId,
            customName: 'My teacher Dave',
            traitIds: ['trait:general:phrasing'],
          ),
        ],
      ),
    );

    final loaded = (await dna.load())!;
    expect(loaded.inspirations.single.isCustom, isTrue);
    expect(loaded.inspirations.single.customName, 'My teacher Dave');
    expect(
      DnaEngine.inspirationName(loaded.inspirations.single),
      'My teacher Dave',
    );
  });

  test('an inspiration the app no longer ships still computes', () async {
    await dna.save(
      sample(
        inspirations: const [
          InspirationSelection(
            inspirationId: 'inspiration:retired-someday',
            customName: 'Someone Great',
          ),
        ],
      ),
    );

    final loaded = (await dna.load())!;
    expect(InspirationRegistry.find('inspiration:retired-someday'), isNull);
    expect(
      DnaEngine.inspirationName(loaded.inspirations.single),
      'Someone Great',
      reason: 'the preset is gone, the answer is not',
    );
    expect(DnaEngine.compute(loaded).categoryScores, hasLength(15));
  });

  test('saving again replaces rather than accumulates', () async {
    await dna.save(sample());
    await dna.save(
      sample().copyWith(
        mission: Mission.fretboardInsideOut,
        inspirations: const [
          InspirationSelection(inspirationId: 'inspiration:pat-metheny'),
        ],
        styles: const [MusicalStyle.jazz],
      ),
    );

    final loaded = (await dna.load())!;
    expect(loaded.mission, Mission.fretboardInsideOut);
    expect(loaded.inspirations, hasLength(1));
    expect(loaded.styles, [MusicalStyle.jazz]);
  });

  test('resetting removes the answers and nothing else', () async {
    final content = DriftContentRepository(db);
    await content.saveExercise(testExercise());
    await content.saveSessionTemplate(testTemplate(name: 'My routine'));
    await dna.save(sample());

    await dna.clear();

    expect(await dna.load(), isNull);
    // The player's own work is untouched.
    final templates = await content.listSessionTemplates();
    expect(templates, hasLength(1));
    expect(templates.single.name, 'My routine');
    expect(await content.findExercise('ex-1'), isNotNull);
  });

  test('an unreadable answer takes a safe default rather than losing the '
      'profile', () async {
    await dna.save(sample());
    await db.customStatement(
      "UPDATE guitar_dna_profiles SET mission = 'nonsense';",
    );

    final loaded = (await dna.load())!;
    expect(loaded.mission, Mission.techniqueUnreal);
    expect(loaded.weakness, Weakness.rhythm, reason: 'the rest survives');
  });

  test('the stored answers regenerate the same routine', () async {
    await dna.save(sample());

    final fromDisk = RoutineGenerator.generate((await dna.load())!);
    final fromMemory = RoutineGenerator.generate(sample());

    expect(
      fromDisk.sections.map((s) => '${s.categoryId}:${s.minutes}'),
      fromMemory.sections.map((s) => '${s.categoryId}:${s.minutes}'),
    );
  });
}
