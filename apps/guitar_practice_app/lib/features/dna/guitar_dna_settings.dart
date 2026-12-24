import 'package:flutter/material.dart';

import '../../theme/theme_adapter.dart';
import '../routines/routine_repository_bundle.dart';
import '../routines/widgets/routine_widgets.dart';
import 'dna_answers.dart';
import 'dna_controller.dart';
import 'dna_flow.dart';

/// The Guitar DNA block inside Settings.
///
/// Where the profile lives once it exists: view it, change an answer, generate
/// another routine, or forget it entirely. Resetting removes the answers and
/// nothing else — routines and history are the player's own work.
class GuitarDnaSettings extends StatelessWidget {
  const GuitarDnaSettings({
    required this.dna,
    required this.repositories,
    super.key,
  });

  final DnaController dna;
  final RoutineRepositories repositories;

  Future<void> _start(BuildContext context) =>
      runGuitarDnaFlow(context: context, dna: dna, repositories: repositories);

  Future<void> _edit(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await runGuitarDnaFlow(
      context: context,
      dna: dna,
      repositories: repositories,
      initialAnswers: DnaAnswers.from(profile),
    );
  }

  Future<void> _view(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await showDnaResult(
      context: context,
      dna: dna,
      repositories: repositories,
      profile: profile,
    );
  }

  Future<void> _fineTune(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await openFineTune(context: context, dna: dna, profile: profile);
  }

  Future<void> _generate(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await buildRoutineFrom(
      context: context,
      repositories: repositories,
      profile: profile,
    );
  }

  Future<void> _reset(BuildContext context) async {
    final confirmed = await confirmDestructive(
      context,
      title: 'Reset Guitar DNA?',
      message: 'Your answers will be forgotten. Routines you have already '
          'saved and everything in History stay exactly as they are.',
      confirmLabel: 'Reset',
    );
    if (confirmed) await dna.reset();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ListenableBuilder(
      listenable: dna,
      builder: (context, _) {
        final profile = dna.profile;
        final result = dna.result;

        if (profile == null || result == null) {
          return ThemedCard(
            key: const Key('settings.dna.absent'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You have not answered the Guitar DNA questions.',
                  style: v.typography.bodyMedium,
                ),
                SizedBox(height: v.spacing.sm),
                Text(
                  'Optional. The app works exactly the same without it.',
                  style: v.typography.bodySmall
                      .copyWith(color: v.colors.textSecondary),
                ),
                SizedBox(height: v.spacing.md),
                PrimaryActionButton(
                  key: const Key('settings.dna.start'),
                  label: 'Answer the questions',
                  icon: Icons.auto_awesome,
                  onPressed: () => _start(context),
                ),
              ],
            ),
          );
        }

        return ThemedCard(
          key: const Key('settings.dna.present'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                result.pathName,
                key: const Key('settings.dna.path-name'),
                style: v.typography.headingSmall,
              ),
              SizedBox(height: v.spacing.xs),
              Text(
                '${profile.sessionDurationMinutes} minutes, '
                '${profile.daysPerWeek} '
                'day${profile.daysPerWeek == 1 ? '' : 's'} a week',
                style: v.typography.bodySmall
                    .copyWith(color: v.colors.textSecondary),
              ),
              SizedBox(height: v.spacing.md),
              Wrap(
                spacing: v.spacing.sm,
                runSpacing: v.spacing.sm,
                children: [
                  OutlinedButton(
                    key: const Key('settings.dna.view'),
                    onPressed: () => _view(context),
                    child: const Text('View my DNA'),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.edit'),
                    onPressed: () => _edit(context),
                    child: const Text('Change answers'),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.fine-tune'),
                    onPressed: () => _fineTune(context),
                    child: const Text('Fine-tune'),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.generate'),
                    onPressed: () => _generate(context),
                    child: const Text('Generate another routine'),
                  ),
                  TextButton(
                    key: const Key('settings.dna.reset'),
                    onPressed: () => _reset(context),
                    style: TextButton.styleFrom(
                      foregroundColor: v.colors.failure,
                    ),
                    child: const Text('Reset'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
