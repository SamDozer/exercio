import 'package:flutter/material.dart';

import 'app/app_dependencies.dart';
import 'app/app_shell.dart';
import 'features/settings/about_screens.dart';
import 'features/settings/settings_controller.dart';
import 'theme/theme_adapter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicences();
  final dependencies = await AppDependencies.create();
  runApp(GuitarPracticeApp(dependencies: dependencies));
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
          home: AppShell(
            dependencies: widget.dependencies,
            settings: _settings,
          ),
        );
      },
    );
  }
}
