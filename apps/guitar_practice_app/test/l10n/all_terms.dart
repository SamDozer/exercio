import 'package:guitar_practice_app/app/seed_content.dart';
import 'package:guitar_practice_app/audio/metronome_sound_pack.dart';
import 'package:guitar_practice_app/features/routines/routine_validation.dart';
import 'package:guitar_practice_app/features/settings/about_screens.dart';
import 'package:guitar_practice_app/l10n/terms/terms.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

/// Every English wording that reaches the screen through `l10n.term`, taken
/// from where it is defined, so a new topic without translations is noticed.
Set<String> allTerms() => {
      for (final category in PracticeCatalog.categories) ...[
        category.name,
        if (category.description case final text?) text,
      ],
      for (final topic in PracticeCatalog.topics) topic.name,
      for (final preset in InspirationRegistry.all)
        for (final trait in preset.traits) trait.displayName,
      for (final trait in InspirationRegistry.generalTraits) trait.displayName,
      for (final group in InspirationGroup.values) group.label,
      for (final dimension in DnaDimension.values) dimension.label,
      for (final value in [0.0, 0.5, 1.0]) DnaResult.bandFor(value),
      for (final mission in Mission.values) DnaEngine.missionLabel(mission),
      for (final weakness in Weakness.values) DnaEngine.weaknessLabel(weakness),
      for (final skill in DreamSkill.values) DnaEngine.dreamSkillLabel(skill),
      for (final experience in ExperienceProfile.values)
        DnaEngine.experienceLabel(experience),
      for (final style in MusicalStyle.values) DnaEngine.styleLabel(style),
      for (final guitar in GuitarType.values) guitar.label,
      for (final playedWith in PlayedWith.values) playedWith.label,
      for (final skill in CleanSkill.values) skill.label,
      for (final problem in PracticeProblem.values) problem.label,
      for (final event in ComingUp.values) event.label,
      for (final way in PracticeWay.values) ...[
        way.label,
        way.description,
        way.onRecord,
      ],
      ...kPathNouns,
      // The first half of a path's name.
      ...const [
        'Technical',
        'Harmonic',
        'Rhythmic',
        'Improvising',
        'Expressive',
        'Creative',
        'Fretboard-Driven',
        'Ear-Led',
      ],
      // Why a section was suggested.
      ...const [
        'Mission',
        'Inspiration',
        'Weakness',
        'Dream skill',
        'Where you are',
        'Style',
        'Song',
        'Coming up',
        'How you practise',
        'Hands',
        'Guitar',
        'Plays with',
        'Tempo',
        'What goes wrong',
        'Back after a break',
        'No wide stretches',
        'Your inspiration',
      ],
      for (final theme in ThemeRegistry.all) theme.branding.shortDescription,
      for (final pack in MetronomeSoundPacks.all) pack.description,
      ...const ['Clean', 'Shaky', 'Failed', 'Unrated'],
      SeedContent.routineName,
      'An example routine — edit or delete it freely.',
      for (final section in SeedContent.layout.entries) ...[
        section.key,
        ...section.value,
      ],
      ...const ['Unknown exercise', 'Removed exercise', 'Session'],
      ...kReleaseNotes.first.changes,
      ..._validation,
      ..._failures,
    };

final Set<String> _validation = <String?>{
  for (final value in ['', 'x' * 100]) ...[
    RoutineValidation.routineName(value),
    RoutineValidation.sectionName(value),
    RoutineValidation.exerciseName(value),
  ],
  for (final value in ['', 'x', '0', '999']) ...[
    RoutineValidation.durationMinutes(value),
    RoutineValidation.optionalBpm(value),
    RoutineValidation.optionalMinutes(value),
  ],
  for (final (start, target, increase, attempts) in [
    ('', '', '', ''),
    ('0', '1', '1', '1'),
    ('401', '401', '1', '1'),
    ('80', '90', '0', '1'),
    ('80', '90', '1', '0'),
    ('90', '80', '1', '1'),
  ])
    RoutineValidation.progression(
      startBpm: start,
      targetBpm: target,
      incrementBpm: increase,
      cleanAttempts: attempts,
    ),
}.nonNulls.toSet();

const List<String> _failures = [
  NewerDatabaseException.message,
  'This backup is damaged, so nothing was changed.',
  'This backup comes from a newer version of Exercio. '
      'Update the app, then try again.',
  "This file isn't an Exercio backup.",
  "The file couldn't be saved. Try another location.",
  "The file couldn't be opened.",
  'This phone has no file manager to choose a file with.',
  'That file is too large to be an Exercio backup.',
  'Could not load your Guitar DNA.',
  'Could not save your Guitar DNA.',
  'Could not reset your Guitar DNA.',
  'Add at least one section before saving.',
  'Could not save this routine. Nothing was changed.',
  'Could not load history.',
  'Could not load routine.',
  'Could not load routines.',
  'Could not create routine.',
  'Settings could not be read.',
  'Settings could not be saved.',
  "That sound couldn't be played.",
  'The metronome stopped.',
  "The metronome couldn't start.",
  "This session couldn't be saved.",
];
