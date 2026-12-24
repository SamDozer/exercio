import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../routines/routine_repository_bundle.dart';
import 'dna_answers.dart';
import 'dna_controller.dart';
import 'dna_onboarding_screen.dart';
import 'dna_result_screen.dart';
import 'fine_tune_screen.dart';
import 'routine_draft_controller.dart';
import 'routine_draft_screen.dart';

/// Questions → result → draft → a saved routine.
///
/// One function so every entry point behaves identically, and so the ordering
/// lives in one place rather than being reassembled per screen. Abandoning at
/// any step leaves nothing behind except answers the player explicitly saved.
///
/// Returns the id of the routine that was created, or null if the player did
/// not get that far.
Future<String?> runGuitarDnaFlow({
  required BuildContext context,
  required DnaController dna,
  required RoutineRepositories repositories,
  DnaAnswers? initialAnswers,
}) async {
  final answers = await Navigator.of(context).push<DnaAnswers>(
    MaterialPageRoute(
      builder: (_) => DnaOnboardingScreen(initial: initialAnswers),
    ),
  );
  if (answers == null || !answers.isComplete || !context.mounted) return null;

  final profile = await dna.saveAnswers(
    (id, nowUtc, createdAt) => answers.toProfile(
      id: id,
      nowUtc: nowUtc,
      createdAtUtc: createdAt,
    ),
  );
  if (profile == null || !context.mounted) return null;

  return showDnaResult(
    context: context,
    dna: dna,
    repositories: repositories,
    profile: profile,
  );
}

/// Shows the result card, offering to build a routine from it.
Future<String?> showDnaResult({
  required BuildContext context,
  required DnaController dna,
  required RoutineRepositories repositories,
  required GuitarDNAProfile profile,
}) async {
  return Navigator.of(context).push<String>(
    MaterialPageRoute(
      // Fine-tuning from here changes the saved profile under this screen.
      builder: (_) => ListenableBuilder(
        listenable: dna,
        builder: (resultContext, _) {
          final current = dna.profile ?? profile;
          return DnaResultScreen(
            profile: current,
            result: DnaEngine.compute(current),
            onFineTune: () => openFineTune(
              context: resultContext,
              dna: dna,
              profile: current,
            ),
            onBuildRoutine: () async {
              final id = await buildRoutineFrom(
                context: resultContext,
                repositories: repositories,
                profile: current,
              );
              if (id != null && resultContext.mounted) {
                // Straight back to the routines list, with the new one there.
                Navigator.of(resultContext).pop(id);
              }
            },
          );
        },
      ),
    ),
  );
}

/// Opens the optional questions. Saving is up to that screen.
Future<void> openFineTune({
  required BuildContext context,
  required DnaController dna,
  required GuitarDNAProfile profile,
}) =>
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => FineTuneScreen(dna: dna, profile: profile),
      ),
    );

/// Opens the editable draft for a profile.
Future<String?> buildRoutineFrom({
  required BuildContext context,
  required RoutineRepositories repositories,
  required GuitarDNAProfile profile,
}) {
  return Navigator.of(context).push<String>(
    MaterialPageRoute(
      builder: (_) => RoutineDraftScreen(
        controller: RoutineDraftController(
          repositories: repositories,
          profile: profile,
        ),
      ),
    ),
  );
}
