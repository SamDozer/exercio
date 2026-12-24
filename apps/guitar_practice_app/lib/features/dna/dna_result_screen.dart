import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'widgets/dna_radar_chart.dart';

/// What the answers came to.
///
/// The path name is a description of the routine's emphasis, never a verdict
/// about the player, and the summary says so in plain words.
class DnaResultScreen extends StatelessWidget {
  const DnaResultScreen({
    required this.profile,
    required this.result,
    this.onBuildRoutine,
    this.onFineTune,
    this.onEditAnswers,
    super.key,
  });

  final GuitarDNAProfile profile;
  final DnaResult result;
  final VoidCallback? onBuildRoutine;
  final VoidCallback? onFineTune;
  final VoidCallback? onEditAnswers;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text('Your Guitar DNA', style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(v.spacing.md),
          children: [
            DnaResultCard(profile: profile, result: result),
            SizedBox(height: v.spacing.lg),
            if (onBuildRoutine != null)
              SizedBox(
                height: v.ergonomics.primaryControlHeight,
                child: FilledButton.icon(
                  key: const Key('dna.result.build'),
                  onPressed: onBuildRoutine,
                  style: FilledButton.styleFrom(
                    backgroundColor: v.colors.primary,
                    foregroundColor: v.colors.onPrimary,
                  ),
                  icon: const Icon(Icons.auto_awesome),
                  label: Text(
                    'Build my routine',
                    style: v.typography.labelLarge
                        .copyWith(color: v.colors.onPrimary),
                  ),
                ),
              ),
            if (onFineTune != null) ...[
              SizedBox(height: v.spacing.sm),
              OutlinedButton.icon(
                key: const Key('dna.result.fine-tune'),
                onPressed: onFineTune,
                icon: const Icon(Icons.tune),
                label: const Text('Fine-tune (optional)'),
              ),
            ],
            if (onEditAnswers != null) ...[
              SizedBox(height: v.spacing.sm),
              TextButton(
                key: const Key('dna.result.edit'),
                onPressed: onEditAnswers,
                child: const Text('Change my answers'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The card itself, reusable inside Settings.
class DnaResultCard extends StatelessWidget {
  const DnaResultCard({
    required this.profile,
    required this.result,
    super.key,
  });

  final GuitarDNAProfile profile;
  final DnaResult result;

  /// The optional answers, so the player can see what a routine will use.
  List<String> get _extras => [
        if (profile.guitar != null) 'Guitar: ${profile.guitar!.label}',
        if (profile.playedWith != null)
          'Played with: ${profile.playedWith!.label}',
        if (profile.practiceWay != null)
          'How you practise: ${profile.practiceWay!.label}',
        if (profile.problem != null)
          'What goes wrong: ${profile.problem!.label}',
        if (profile.comingUp != null) 'Coming up: ${profile.comingUp!.label}',
        if (profile.currentSong != null) 'Song: ${profile.currentSong}',
        if (profile.backAfterBreak) 'Hands: Back after a break',
        if (profile.stretchesBother) 'Hands: No wide stretches',
      ];

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ThemedCard(
      key: const Key('dna.result.card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your practice path', style: v.typography.labelMedium.copyWith(
            color: v.colors.textSecondary,
          )),
          SizedBox(height: v.spacing.xs),
          Text(
            result.pathName,
            key: const Key('dna.result.path-name'),
            style: v.typography.headingLarge,
          ),
          SizedBox(height: v.spacing.sm),
          Text(result.summary, style: v.typography.bodyMedium),

          if (profile.inspirations.isNotEmpty) ...[
            SizedBox(height: v.spacing.md),
            Text(
              'Shaped by ${profile.inspirations.map(
                    DnaEngine.inspirationName,
                  ).join(', ')}',
              style: v.typography.bodySmall
                  .copyWith(color: v.colors.textSecondary),
            ),
          ],

          SizedBox(height: v.spacing.lg),
          Center(child: DnaRadarChart(dimensions: result.dimensions)),
          SizedBox(height: v.spacing.md),

          // The same information as the chart, in words. Not a fallback — a
          // player who reads this instead of squinting at a polygon has lost
          // nothing.
          Wrap(
            spacing: v.spacing.md,
            runSpacing: v.spacing.xs,
            children: [
              for (final dimension in DnaDimension.values)
                Text(
                  '${dimension.label}: '
                  '${DnaResult.bandFor(result.dimensions[dimension] ?? 0)}',
                  key: Key('dna.dimension.${dimension.name}'),
                  style: v.typography.bodySmall,
                ),
            ],
          ),

          SizedBox(height: v.spacing.md),
          Text(
            '${profile.sessionDurationMinutes} minutes, '
            '${profile.daysPerWeek} '
            'day${profile.daysPerWeek == 1 ? '' : 's'} a week',
            style: v.typography.bodySmall
                .copyWith(color: v.colors.textSecondary),
          ),
          for (final extra in _extras)
            Padding(
              padding: EdgeInsets.only(top: v.spacing.xs),
              child: Text(
                extra,
                style: v.typography.bodySmall
                    .copyWith(color: v.colors.textSecondary),
              ),
            ),
        ],
      ),
    );
  }
}
