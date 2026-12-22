import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:practice_data/practice_data.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../runtime/app_system.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'about_screens.dart';

const String _repository = 'https://github.com/SamDozer/exercio';

Future<bool> _openInBrowser(Uri link) =>
    launchUrl(link, mode: LaunchMode.externalApplication);

/// About the app, and everything the user can do with their data as a whole.
class SystemSection extends StatefulWidget {
  const SystemSection({
    required this.backup,
    required this.system,
    required this.onDataReplaced,
    this.openLink = _openInBrowser,
    super.key,
  });

  final DriftDataBackup backup;
  final AppSystem system;

  /// Called after an import or a wipe, when every screen is showing old data.
  final Future<void> Function() onDataReplaced;

  final Future<bool> Function(Uri link) openLink;

  @override
  State<SystemSection> createState() => _SystemSectionState();
}

class _SystemSectionState extends State<SystemSection> {
  bool _busy = false;

  void _say(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Runs one action at a time and turns any failure into a sentence.
  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } on BackupException catch (error) {
      _say(error.message);
    } on DocumentException catch (error) {
      _say(error.message);
    } on Object catch (error, stack) {
      developer.log(
        'system action failed',
        name: 'practice.settings',
        error: error,
        stackTrace: stack,
      );
      _say('Something went wrong. Nothing was changed.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(Uri link) async {
    var opened = false;
    try {
      opened = await widget.openLink(link);
    } on Object catch (error) {
      developer.log('link failed', name: 'practice.settings', error: error);
    }
    if (!opened) _say("Couldn't open the browser.");
  }

  Future<void> _about() async {
    final info = await widget.system.appInfo();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AboutScreen(
          version: info.version,
          onOpenSource: () => _open(Uri.parse(_repository)),
          onOpenPrivacy: () =>
              _open(Uri.parse('$_repository/blob/main/PRIVACY.md')),
        ),
      ),
    );
  }

  Future<void> _reportBug() async {
    final info = await widget.system.appInfo();
    // The keys are the field ids in .github/ISSUE_TEMPLATE/bug_report.yml.
    await _open(
      Uri.parse('$_repository/issues/new').replace(
        queryParameters: {
          'template': 'bug_report.yml',
          if (info.version.isNotEmpty) 'version': info.version,
          if (info.android.isNotEmpty) 'android': 'Android ${info.android}',
        },
      ),
    );
  }

  Future<void> _export() async {
    final info = await widget.system.appInfo();
    final now = DateTime.now();
    final day = now.toIso8601String().substring(0, 10);
    final saved = await widget.system.saveDocument(
      name: 'exercio-backup-$day.json',
      text: await widget.backup.exportJson(
        nowUtc: now.toUtc(),
        appVersion: info.version,
      ),
    );
    if (saved) _say('Your data was exported.');
  }

  Future<void> _import() async {
    final source = await widget.system.openDocument();
    if (source == null || !mounted) return;

    final confirmed = await confirmDestructive(
      context,
      title: 'Replace everything?',
      message: 'Your routines, history and settings on this phone will be '
          "replaced by the backup. This can't be undone.",
      confirmLabel: 'Replace',
    );
    if (!confirmed) return;

    await widget.backup.importJson(source);
    await widget.onDataReplaced();
    _say('Your data was imported.');
  }

  Future<void> _deleteEverything() async {
    final confirmed = await confirmDestructive(
      context,
      title: 'Delete everything?',
      message: 'This erases every routine, exercise, session and setting on '
          "this phone. It can't be undone. Export your data first if you "
          'might want it back.',
      confirmLabel: 'Continue',
    );
    if (!confirmed || !mounted) return;

    final typed = await promptForText(
      context,
      title: 'Are you sure?',
      label: 'Type DELETE',
      confirmLabel: 'Delete everything',
      validator: (value) => value?.trim().toUpperCase() == 'DELETE'
          ? null
          : 'Type DELETE to confirm',
    );
    if (typed == null) return;

    await widget.backup.deleteEverything();
    await widget.onDataReplaced();
    _say('Everything was deleted.');
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    Widget row(
      String key,
      IconData icon,
      String label,
      Future<void> Function() onTap, {
      Color? color,
    }) =>
        ListTile(
          key: Key('settings.system.$key'),
          enabled: !_busy,
          contentPadding: EdgeInsets.symmetric(horizontal: v.spacing.md),
          leading: Icon(icon, color: color ?? v.colors.textSecondary),
          title: Text(
            label,
            style: v.typography.bodyLarge.copyWith(color: color),
          ),
          onTap: () => _run(onTap),
        );

    return Container(
      decoration: v.components.card.toDecoration(),
      // A transparent Material between the decoration and the tiles: without
      // one, a tile paints its ink on an ancestor the decoration covers.
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            row('about', Icons.info_outline, 'About', _about),
            row(
              'whatsNew',
              Icons.auto_awesome_outlined,
              "What's new",
              () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const WhatsNewScreen(),
                ),
              ),
            ),
            row(
              'star',
              Icons.favorite_outline,
              'Enjoying the app?',
              () => _open(Uri.parse(_repository)),
            ),
            row('bug', Icons.bug_report_outlined, 'Report a bug', _reportBug),
            row('export', Icons.upload_file, 'Export data', _export),
            row('import', Icons.download, 'Import data', _import),
            row(
              'delete',
              Icons.delete_outline,
              'Delete everything',
              _deleteEverything,
              color: v.colors.failure,
            ),
          ],
        ),
      ),
    );
  }
}
