import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../app/app_dependencies.dart';
import '../../theme/theme_adapter.dart';
import '../practice/practice_screen.dart' show formatClock;
import '../routines/widgets/routine_widgets.dart';
import 'history_controller.dart';
import 'session_review_screen.dart';

/// Completed sessions, newest first.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    required this.dependencies,
    this.isActive = true,
    super.key,
  });

  final AppDependencies dependencies;

  /// Whether the user is looking at this tab. The shell keeps the screen alive
  /// behind the others, so becoming active is the moment to look again.
  final bool isActive;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final HistoryController _controller =
      HistoryController(widget.dependencies.history);

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void didUpdateWidget(HistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _open(SessionRunSummary summary) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SessionReviewScreen(
          dependencies: widget.dependencies,
          sessionRunId: summary.id,
        ),
      ),
    );
    await _controller.load();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text('History', style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            if (_controller.isLoading) {
              // Static, not a spinner: History lives in the shell's
              // IndexedStack, so an animating indicator would keep requesting
              // frames while the user is practising on another tab.
              return Center(
                key: const Key('history.loading'),
                child: Text('Loading history…', style: v.typography.bodyMedium),
              );
            }
            final error = _controller.error;
            if (error != null) {
              return EmptyState(
                key: const Key('history.error'),
                title: 'History is unavailable',
                message: error,
              );
            }
            if (_controller.isEmpty) {
              return const EmptyState(
                key: Key('history.empty'),
                title: 'No sessions yet',
                message: 'Finish a session from the Practice tab and it will '
                    'appear here.',
              );
            }

            return ListView(
              key: const Key('history.list'),
              padding: EdgeInsets.all(v.spacing.md),
              children: [
                _TotalsCard(totals: _controller.totals),
                SizedBox(height: v.spacing.md),
                for (final session in _controller.sessions)
                  Padding(
                    padding: EdgeInsets.only(bottom: v.spacing.sm),
                    child: _SessionCard(
                      key: Key('history.session.${session.id}'),
                      summary: session,
                      onTap: () => _open(session),
                    ),
                  ),
                if (_controller.hasMore)
                  TextButton(
                    key: const Key('history.more'),
                    onPressed: _controller.loadMore,
                    child: const Text('Show older sessions'),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.totals});
  final PracticeTotals totals;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    Widget stat(String label, String value, Key key) => Expanded(
          child: Column(
            key: key,
            children: [
              Text(value, style: v.typography.numericMedium),
              SizedBox(height: v.spacing.xs),
              Text(label, style: v.typography.bodySmall),
            ],
          ),
        );

    return Container(
      key: const Key('history.totals'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.elevatedCard.toDecoration(),
      child: Row(
        children: [
          stat('practised', formatClock(totals.activeDuration),
              const Key('history.totalActive')),
          stat('sessions', '${totals.sessionCount}',
              const Key('history.totalSessions')),
          stat('attempts', '${totals.attemptCount}',
              const Key('history.totalAttempts')),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.summary, required this.onTap, super.key});

  final SessionRunSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    final parts = <String>[
      '${summary.sectionCount} section'
          '${summary.sectionCount == 1 ? '' : 's'}',
      // A section-only session is a normal result, so it says what happened
      // rather than implying something is missing.
      if (summary.isSectionOnly)
        'section practice'
      else
        '${summary.attemptCount} attempt'
            '${summary.attemptCount == 1 ? '' : 's'}',
      if (summary.pausedDuration >= const Duration(minutes: 1))
        '${summary.pausedDuration.inMinutes} min paused',
    ];

    return ThemedCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(summary.routineName, style: v.typography.headingSmall),
                SizedBox(height: v.spacing.xs),
                Text(
                  formatPracticeDate(summary.practiceLocalDate),
                  style: v.typography.bodySmall,
                ),
                SizedBox(height: v.spacing.xs),
                Text(parts.join(' · '), style: v.typography.bodySmall),
              ],
            ),
          ),
          Text(
            formatClock(summary.activeDuration),
            style: v.typography.numericMedium,
          ),
        ],
      ),
    );
  }
}

/// Formats the stored local practice date.
///
/// Uses `practiceLocalDate` as recorded, never the phone's current timezone —
/// a session practised at 1am abroad keeps the day it was practised on.
String formatPracticeDate(DateTime localDate) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${localDate.day} ${months[localDate.month - 1]} ${localDate.year}';
}
