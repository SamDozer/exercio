import 'package:flutter/material.dart';

import '../features/history/history_screen.dart';
import '../features/routines/routine_list_screen.dart';
import '../theme/theme_adapter.dart';
import 'app_dependencies.dart';

/// Top-level destinations.
///
/// Two, because there are two things to do: practise, and look back at what
/// was practised. Nothing is added here to anticipate a future feature.
class AppShell extends StatefulWidget {
  const AppShell({required this.dependencies, super.key});

  final AppDependencies dependencies;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final nav = v.navigation;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      // IndexedStack, not a rebuild: switching to History and back must not
      // discard a routine the user was part-way through editing.
      body: IndexedStack(
        index: _index,
        children: [
          RoutineListScreen(
            repositories: widget.dependencies.routines,
            dependencies: widget.dependencies,
          ),
          HistoryScreen(dependencies: widget.dependencies),
        ],
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? nav.selectedForeground
                  : nav.unselectedForeground,
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => v.typography.labelMedium.copyWith(
              color: states.contains(WidgetState.selected)
                  ? nav.selectedForeground
                  : nav.unselectedForeground,
            ),
          ),
        ),
        child: NavigationBar(
          key: const Key('app.nav'),
          selectedIndex: _index,
          onDestinationSelected: (index) => setState(() => _index = index),
          backgroundColor: nav.background,
          // A zero indicator height means the theme marks selection with
          // colour and weight alone, so no pill is drawn at all.
          indicatorColor: nav.indicatorHeight == 0
              ? Colors.transparent
              : nav.selectedIndicator,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const [
            NavigationDestination(
              key: Key('app.nav.practice'),
              icon: Icon(Icons.play_circle_outline),
              selectedIcon: Icon(Icons.play_circle),
              label: 'Practice',
            ),
            NavigationDestination(
              key: Key('app.nav.history'),
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
