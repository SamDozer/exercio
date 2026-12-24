import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:practice_data/practice_data.dart';

import '../../l10n/l10n.dart';
import '../../runtime/app_system.dart';
import '../../runtime/project_links.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'about_screens.dart';

/// About the app, and everything the user can do with their data as a whole.
class SystemSection extends StatefulWidget {
  const SystemSection({
    required this.backup,
    required this.system,
    required this.onDataReplaced,
    this.openLink = openInBrowser,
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
      _say(context.l10n.term(error.message));
    } on DocumentException catch (error) {
      _say(context.l10n.term(error.message));
    } on Object catch (error, stack) {
      developer.log(
        'system action failed',
        name: 'practice.settings',
        error: error,
        stackTrace: stack,
      );
      _say(context.l10n.systemFailed);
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
    if (!opened) _say(context.l10n.browserFailed);
  }

  Future<void> _about() async {
    final info = await widget.system.appInfo();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AboutScreen(
          version: info.version,
          onOpenSource: () => _open(Uri.parse(kRepository)),
          onOpenPrivacy: () =>
              _open(Uri.parse('$kRepository/blob/main/PRIVACY.md')),
        ),
      ),
    );
  }

  Future<void> _reportBug() async {
    final info = await widget.system.appInfo();
    await _open(bugReportLink(info));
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
    if (saved) _say(context.l10n.exported);
  }

  Future<void> _import() async {
    final source = await widget.system.openDocument();
    if (source == null || !mounted) return;

    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.importTitle,
      message: context.l10n.importMessage,
      confirmLabel: context.l10n.importConfirm,
    );
    if (!confirmed) return;

    await widget.backup.importJson(source);
    await widget.onDataReplaced();
    _say(context.l10n.imported);
  }

  Future<void> _deleteEverything() async {
    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.wipeTitle,
      message: context.l10n.wipeMessage,
      confirmLabel: context.l10n.continueLabel,
    );
    if (!confirmed || !mounted) return;

    final word = context.l10n.deleteWord;
    final typed = await promptForText(
      context,
      title: context.l10n.areYouSure,
      label: context.l10n.typeWord(word),
      confirmLabel: context.l10n.deleteEverything,
      // The English word always works too.
      validator: (value) => [word, 'DELETE']
              .any((w) => value?.trim().toLowerCase() == w.toLowerCase())
          ? null
          : context.l10n.typeWordConfirm(word),
    );
    if (typed == null) return;

    await widget.backup.deleteEverything();
    await widget.onDataReplaced();
    _say(context.l10n.wiped);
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
            row('about', Icons.info_outline, context.l10n.about, _about),
            row(
              'whatsNew',
              Icons.auto_awesome_outlined,
              context.l10n.whatsNew,
              () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const WhatsNewScreen(),
                ),
              ),
            ),
            row(
              'star',
              Icons.favorite_outline,
              context.l10n.enjoying,
              () => _open(Uri.parse(kRepository)),
            ),
            row('bug', Icons.bug_report_outlined, context.l10n.reportBug, _reportBug),
            row('export', Icons.upload_file, context.l10n.exportData, _export),
            row('import', Icons.download, context.l10n.importData, _import),
            row(
              'delete',
              Icons.delete_outline,
              context.l10n.deleteEverything,
              _deleteEverything,
              color: v.colors.failure,
            ),
          ],
        ),
      ),
    );
  }
}
