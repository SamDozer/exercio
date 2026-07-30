import 'package:flutter/material.dart';

import '../features/dna/dna_controller.dart';
import '../features/history/history_screen.dart';
import '../features/routines/routine_list_screen.dart';
import '../features/settings/settings_controller.dart';
import '../features/settings/settings_screen.dart';
import '../theme/theme_adapter.dart';
import 'app_dependencies.dart';

/// Top-level destinations.
///
/// Three, because there are three things to do: practise, look back at what
/// was practised, and adjust how the app behaves. Nothing is added here to
/// anticipate a future feature.
class AppShell extends StatefulWidget {
  const AppShell({
    required this.dependencies,
    required this.settings,
    super.key,
  });

  final AppDependencies dependencies;
  final SettingsController settings;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  /// One controller for the whole app, so answering the questions on the
  /// Practice tab is reflected on the Settings tab without a reload.
  late final DnaController _dna =
      DnaController(repository: widget.dependencies.dna)..load();

  @override
  void dispose() {
    _dna.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      // IndexedStack, not a rebuild: switching destinations must not discard a
      // routine the user was part-way through editing.
      body: IndexedStack(
        index: _index,
        children: [
          RoutineListScreen(
            repositories: widget.dependencies.routines,
            dependencies: widget.dependencies,
            settings: widget.settings,
            dna: _dna,
          ),
          HistoryScreen(dependencies: widget.dependencies),
          SettingsScreen(
            controller: widget.settings,
            dna: _dna,
            repositories: widget.dependencies.routines,
          ),
        ],
      ),
      bottomNavigationBar: _NavigationBar(
        index: _index,
        onSelected: (index) => setState(() => _index = index),
      ),
    );
  }
}

/// The destination bar.
///
/// Selection is deliberately over-signalled: a filled icon, a heavier label, a
/// top marker, and colour. A theme may drop the pill for visual identity, so no
/// single one of those may be the only way to tell where you are.
class _NavigationBar extends StatelessWidget {
  const _NavigationBar({required this.index, required this.onSelected});

  final int index;
  final ValueChanged<int> onSelected;

  static const _destinations = [
    (label: 'Practice', icon: Icons.play_circle_outline, on: Icons.play_circle),
    (label: 'History', icon: Icons.history_outlined, on: Icons.history),
    (label: 'Settings', icon: Icons.tune_outlined, on: Icons.tune),
  ];

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final nav = v.navigation;

    return Material(
      color: nav.background,
      child: SafeArea(
        top: false,
        child: Row(
          key: const Key('app.nav'),
          children: [
            for (var i = 0; i < _destinations.length; i++)
              Expanded(
                child: _Destination(
                  key: Key('app.nav.${_destinations[i].label.toLowerCase()}'),
                  label: _destinations[i].label,
                  icon: i == index
                      ? _destinations[i].on
                      : _destinations[i].icon,
                  selected: i == index,
                  onTap: () => onSelected(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Destination extends StatelessWidget {
  const _Destination({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final nav = v.navigation;
    final foreground =
        selected ? nav.selectedForeground : nav.unselectedForeground;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints:
              BoxConstraints(minHeight: v.ergonomics.minTouchTarget + 8),
          padding: EdgeInsets.symmetric(vertical: v.spacing.xs),
          decoration: BoxDecoration(
            border: Border(
              // The marker, drawn in the theme's own indicator colour. A theme
              // with no indicator height simply has no marker — the icon and
              // label weight still carry the selection.
              top: BorderSide(
                color: selected ? nav.selectedIndicator : Colors.transparent,
                width: selected ? nav.indicatorHeight : 0,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: foreground, size: 24),
              SizedBox(height: v.spacing.xs),
              Text(
                label,
                style: v.typography.labelMedium.copyWith(
                  color: foreground,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
