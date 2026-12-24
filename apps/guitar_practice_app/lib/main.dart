import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'app/app_dependencies.dart';
import 'app/app_shell.dart';
import 'app/startup_failure.dart';
import 'features/settings/about_screens.dart';
import 'features/settings/settings_controller.dart';
import 'l10n/l10n.dart';
import 'runtime/app_system.dart';
import 'theme/theme_adapter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicences();
  // The example routine is written before the first screen exists.
  useDeviceLanguage();
  await startApp();
}

/// Opens the data and shows the app, or says why it can't.
Future<void> startApp({
  Future<AppDependencies> Function() open = AppDependencies.create,
  AppSystem system = const PlatformAppSystem(),
  Future<Directory> Function() dataDirectory =
      getApplicationDocumentsDirectory,
}) async {
  try {
    runApp(GuitarPracticeApp(dependencies: await open()));
  } on Object catch (error, stack) {
    developer.log(
      'the practice data could not be opened',
      name: 'practice.startup',
      error: error,
      stackTrace: stack,
    );
    runApp(
      StartupFailureApp(
        // A new screen each time, so its buttons work again after a retry that
        // failed too.
        key: UniqueKey(),
        error: error,
        system: system,
        dataDirectory: dataDirectory,
        onRetry: () => startApp(
          open: open,
          system: system,
          dataDirectory: dataDirectory,
        ),
      ),
    );
  }
}

/// Composition root.
///
/// Owns the one [SettingsController] for the whole app and resolves the theme
/// above the feature tree, so changing a theme repaints everything at once —
/// no restart, and no screen ever learns which theme is active.
class GuitarPracticeApp extends StatefulWidget {
  const GuitarPracticeApp({required this.dependencies, super.key});

  final AppDependencies dependencies;

  @override
  State<GuitarPracticeApp> createState() => _GuitarPracticeAppState();
}

class _GuitarPracticeAppState extends State<GuitarPracticeApp> {
  late final SettingsController _settings =
      SettingsController(
        widget.dependencies.settings,
        deadlines: widget.dependencies.deadlines,
        audio: widget.dependencies.audio,
      );

  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _settings.load();
    // The alarm permission is granted on a system screen, so the answer is
    // only known once the user comes back.
    _lifecycle =
        AppLifecycleListener(onResume: _settings.refreshBackgroundCues);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _settings,
      builder: (context, _) {
        return MaterialApp(
          title: 'Exercio',
          debugShowCheckedModeBanner: false,
          // A stored theme that no longer exists resolves to the default
          // rather than crashing — see ThemeRegistry.resolve.
          theme: toThemeData(_settings.theme),
          // Null follows the phone.
          locale: switch (_settings.language) {
            final code? when kLanguageNames.containsKey(code) => Locale(code),
            _ => null,
          },
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) {
            currentL10n = context.l10n;
            return child!;
          },
          home: AppShell(
            dependencies: widget.dependencies,
            settings: _settings,
          ),
        );
      },
    );
  }
}
