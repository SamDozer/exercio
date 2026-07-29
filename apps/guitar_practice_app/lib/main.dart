import 'package:flutter/material.dart';

import 'app/app_dependencies.dart';
import 'features/routines/routine_list_screen.dart';
import 'theme/theme_adapter.dart';
import 'theme/theme_registry.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = await AppDependencies.create();
  runApp(GuitarPracticeApp(dependencies: dependencies));
}

/// Composition root.
///
/// Resolves the stored theme above the feature tree, so no screen ever learns
/// which theme is active.
class GuitarPracticeApp extends StatefulWidget {
  const GuitarPracticeApp({required this.dependencies, super.key});

  final AppDependencies dependencies;

  @override
  State<GuitarPracticeApp> createState() => _GuitarPracticeAppState();
}

class _GuitarPracticeAppState extends State<GuitarPracticeApp> {
  String _themeId = ThemeRegistry.defaultThemeId;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final settings = await widget.dependencies.settings.load();
    // A stored theme that no longer exists resolves to the default rather than
    // crashing — see ThemeRegistry.resolve.
    if (mounted) setState(() => _themeId = settings.themeId);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guitar Practice',
      debugShowCheckedModeBanner: false,
      theme: toThemeData(ThemeRegistry.resolve(_themeId)),
      home: RoutineListScreen(
        repositories: widget.dependencies.routines,
        dependencies: widget.dependencies,
      ),
    );
  }
}
