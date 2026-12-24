import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';

/// What changed, newest first. The user-facing half of CHANGELOG.md.
const List<({String version, List<String> changes})> kReleaseNotes = [
  (
    version: '0.4.0',
    changes: [
      'Exercio now speaks 15 languages, with right-to-left layouts for Arabic '
          'and Persian.',
      'It follows your phone. To choose another language, open Settings > '
          'Language.',
      'Topic search works in your language and in English.',
    ],
  ),
  (
    version: '0.3.0',
    changes: [
      'Guitar DNA now asks which guitar you play, what you play with and what '
          'you can already play cleanly. Your routine and its tempos follow.',
      'Fine-tune, in Guitar DNA: choose how you want to practise, add the song '
          'you are learning, a gig or exam, and hands that need care.',
      '38 more guitarists, 52 in all, 18 of them from jazz fusion.',
      '14 new practice topics, from slide guitar to Arabic melodies.',
      'Routines of 2 and 3 hours, with a warm-up and limits on hard sections.',
      'A quiet line suggests a break after 45 minutes of playing. You can turn '
          'it off in Settings.',
    ],
  ),
  (
    version: '0.2.1',
    changes: [
      'If your phone closes Exercio during practice, the session is offered '
          'back when you open it again.',
      'A session left running for hours asks whether to keep the full time.',
      "If your data can't be opened, the app says so and lets you save a copy.",
      'An update that is interrupted can no longer damage your data.',
      'Exercio asks before throwing away something you typed.',
      'Screens fit better with very large text.',
    ],
  ),
  (
    version: '0.2.0',
    changes: [
      'Export your data to a file, and import it on a new phone.',
      'Finished sessions now appear in History straight away.',
      'Tempo advice, streaks and graphs keep up after 50 attempts.',
      'History shows every session, not only the last 50.',
      'The metronome no longer crashes on Android 7.',
      'Stopping the metronome from its notification now updates the app.',
      'Renaming a section no longer loses its exercise suggestions.',
    ],
  ),
  (
    version: '0.1.0',
    changes: ['The first public version.'],
  ),
];

class WhatsNewScreen extends StatelessWidget {
  const WhatsNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text(context.l10n.whatsNew, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(v.spacing.md),
          children: [
            // Older notes were only ever written in English.
            for (final release in kReleaseNotes.where(
              (release) => release.changes.every(context.l10n.hasTerm),
            )) ...[
              Text(
                context.l10n.versionLabel(release.version),
                style: v.typography.headingSmall,
              ),
              SizedBox(height: v.spacing.sm),
              for (final change in release.changes)
                Padding(
                  padding: EdgeInsets.only(bottom: v.spacing.sm),
                  child: Text('•  ${context.l10n.term(change)}',
                      style: v.typography.bodyMedium),
                ),
              SizedBox(height: v.spacing.lg),
            ],
          ],
        ),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    required this.version,
    required this.onOpenSource,
    required this.onOpenPrivacy,
    super.key,
  });

  final String version;
  final VoidCallback onOpenSource;
  final VoidCallback onOpenPrivacy;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text(context.l10n.about, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(v.spacing.md),
          children: [
            Text('Exercio', style: v.typography.headingLarge),
            if (version.isNotEmpty)
              Text(
                context.l10n.versionLabel(version),
                key: const Key('about.version'),
                style: v.typography.bodyMedium
                    .copyWith(color: v.colors.textSecondary),
              ),
            SizedBox(height: v.spacing.md),
            Text(
              context.l10n.aboutText,
              style: v.typography.bodyLarge,
            ),
            SizedBox(height: v.spacing.lg),
            PrimaryActionButton(
              label: context.l10n.sourceCode,
              icon: Icons.code,
              onPressed: onOpenSource,
            ),
            SizedBox(height: v.spacing.sm),
            TextButton(
              onPressed: onOpenPrivacy,
              child: Text(context.l10n.privacyPolicy),
            ),
            TextButton(
              key: const Key('about.licences'),
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'Exercio',
                applicationVersion: version,
              ),
              child: Text(context.l10n.licences),
            ),
          ],
        ),
      ),
    );
  }
}

/// Adds the bundled fonts to the licence page. The Open Font License requires
/// its text to travel with the fonts.
void registerFontLicences() {
  const fonts = {
    'Manrope': 'manrope',
    'Space Grotesk': 'spacegrotesk',
    'Cormorant': 'cormorant',
    'Orbitron': 'orbitron',
    'Bodoni Moda': 'bodonimoda',
    'Rajdhani': 'rajdhani',
    'Press Start 2P': 'pressstart2p',
  };
  LicenseRegistry.addLicense(() async* {
    for (final font in fonts.entries) {
      yield LicenseEntryWithLineBreaks(
        [font.key],
        await rootBundle
            .loadString('assets/fonts/licenses/OFL-${font.value}.txt'),
      );
    }
  });
}
