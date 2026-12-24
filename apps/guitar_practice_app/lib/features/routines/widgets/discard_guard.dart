import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import 'routine_widgets.dart';

/// Asks before Back, or a tap outside, throws away what was entered.
///
/// A Cancel or Save button pops directly and is never questioned: pressing
/// one is already a decision.
class DiscardGuard extends StatelessWidget {
  const DiscardGuard({
    required this.dirty,
    required this.title,
    required this.child,
    super.key,
  });

  final bool dirty;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: !dirty,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          final discard = await confirmDestructive(
            context,
            title: title,
            confirmLabel: context.l10n.discard,
            cancelLabel: context.l10n.keepEditing,
          );
          if (discard && context.mounted) Navigator.of(context).pop();
        },
        child: child,
      );
}
