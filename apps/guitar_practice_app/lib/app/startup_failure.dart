import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:practice_data/practice_data.dart';

import '../features/routines/widgets/routine_widgets.dart';
import '../runtime/app_system.dart';
import '../runtime/project_links.dart';
import '../runtime/rescue_copy.dart';
import '../theme/theme_adapter.dart';
import '../theme/theme_registry.dart';

/// The number SQLite gave the problem, if it was SQLite's.
///
/// Read from the text because the database runs in another isolate, and the
/// exception's type does not survive the trip. Only the number is ever shared:
/// the rest of the text can contain someone's notes.
@visibleForTesting
String? sqliteErrorCode(Object error) =>
    RegExp(r'SqliteException\((\d+)\)').firstMatch('$error')?.group(1);

/// What the player sees when their practice data can't be opened.
///
/// Uses the default theme and reads nothing from the database, because the
/// database is the thing that failed.
class StartupFailureApp extends StatelessWidget {
  const StartupFailureApp({
    required this.error,
    required this.onRetry,
    required this.system,
    required this.dataDirectory,
    this.openLink = openInBrowser,
    super.key,
  });

  final Object error;
  final Future<void> Function() onRetry;
  final AppSystem system;
  final Future<Directory> Function() dataDirectory;
  final Future<bool> Function(Uri link) openLink;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Exercio',
        debugShowCheckedModeBanner: false,
        theme: toThemeData(ThemeRegistry.defaultTheme),
        home: _StartupFailureScreen(this),
      );
}

class _StartupFailureScreen extends StatefulWidget {
  const _StartupFailureScreen(this.app);

  final StartupFailureApp app;

  @override
  State<_StartupFailureScreen> createState() => _StartupFailureScreenState();
}

class _StartupFailureScreenState extends State<_StartupFailureScreen> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } on DocumentException catch (error) {
      _say(error.message);
    } on Object catch (error, stack) {
      developer.log(
        'startup rescue failed',
        name: 'practice.startup',
        error: error,
        stackTrace: stack,
      );
      _say("That didn't work. Nothing was changed.");
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _say(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _saveCopy() async {
    final day = DateTime.now().toIso8601String().substring(0, 10);
    final saved = await widget.app.system.saveDocument(
      name: 'exercio-rescue-$day.json',
      text: await buildRescueCopy(await widget.app.dataDirectory()),
    );
    if (saved) _say('A copy of your data was saved.');
  }

  Future<void> _reportBug() async {
    final code = sqliteErrorCode(widget.app.error);
    final opened = await widget.app.openLink(
      bugReportLink(
        await widget.app.system.appInfo(),
        extra: "The app couldn't open its data."
            '${code == null ? '' : ' SQLite error $code.'}',
      ),
    );
    if (!opened) _say("Couldn't open the browser.");
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final isNewer =
        '${widget.app.error}'.contains(NewerDatabaseException.message);

    Widget action(String key, String label, Future<void> Function() onTap) =>
        TextButton(
          key: Key(key),
          onPressed: _busy ? null : () => _run(onTap),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: v.typography.labelLarge,
          ),
        );

    return Scaffold(
      backgroundColor: v.colors.canvas,
      body: SafeArea(
        child: ListView(
          key: const Key('startupFailure'),
          padding: EdgeInsets.all(v.spacing.lg),
          children: [
            SizedBox(height: v.spacing.xl),
            Text(
              "Exercio couldn't open your practice data",
              style: v.typography.headingMedium,
            ),
            SizedBox(height: v.spacing.md),
            Text(
              [
                if (isNewer)
                  '${NewerDatabaseException.message} '
                      'Update the app to open it.',
                'Nothing has been deleted.',
                "Please don't uninstall the app. That would erase it.",
              ].join('\n'),
              style: v.typography.bodyLarge,
            ),
            SizedBox(height: v.spacing.xl),
            PrimaryActionButton(
              key: const Key('startupFailure.retry'),
              label: 'Try again',
              onPressed: _busy ? null : () => _run(widget.app.onRetry),
            ),
            SizedBox(height: v.spacing.sm),
            action(
              'startupFailure.copy',
              'Save a copy of my data',
              _saveCopy,
            ),
            action('startupFailure.report', 'Report a bug', _reportBug),
            SizedBox(height: v.spacing.lg),
            Text(
              "Import can't read this copy. It keeps your data safe so it can "
              "be recovered by hand. Don't attach it to a bug report: reports "
              'are public, and the copy contains your notes.',
              style: v.typography.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
