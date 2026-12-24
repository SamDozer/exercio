import 'package:flutter/material.dart';

import '../../../theme/practice_theme.dart';
import '../../../theme/theme_adapter.dart';

/// Shared building blocks for the routine screens.
///
/// Every visual value comes from theme tokens — no colour literal, no font
/// family, and no theme-id check appears anywhere in this feature.

/// A primary action sized for someone holding a guitar.
class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final enabled = onPressed != null;
    final style =
        enabled ? v.components.primaryButton : v.components.disabledButton;

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          // At least this tall: large text wraps instead of overflowing.
          constraints:
              BoxConstraints(minHeight: v.ergonomics.primaryControlHeight),
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(style.radius),
            border: Border.all(
              color: style.borderColor,
              width: style.borderWidth,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, color: style.foreground, size: 22),
                SizedBox(width: v.spacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: v.typography.labelLarge.copyWith(
                    color: style.foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A tappable card meeting the ergonomic floor.
class ThemedCard extends StatelessWidget {
  const ThemedCard({
    required this.child,
    this.onTap,
    this.selected = false,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final style = selected ? v.components.selectedCard : v.components.card;

    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
        padding: EdgeInsets.all(v.spacing.md),
        decoration: style.toDecoration(),
        child: child,
      ),
    );
  }
}

/// Shown when a list has nothing in it yet.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.message,
    this.action,
    this.secondaryAction,
    super.key,
  });

  final String title;
  final String message;
  final Widget? action;

  /// A quieter second way out, when there genuinely are two.
  final Widget? secondaryAction;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(v.spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: v.typography.headingMedium),
            SizedBox(height: v.spacing.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: v.typography.bodyMedium.copyWith(
                color: v.colors.textSecondary,
              ),
            ),
            if (action != null) ...[
              SizedBox(height: v.spacing.lg),
              action!,
            ],
            if (secondaryAction != null) ...[
              SizedBox(height: v.spacing.sm),
              secondaryAction!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Formats a duration the way a musician reads it.
String formatDuration(Duration duration) {
  final minutes = duration.inMinutes;
  if (minutes < 60) return '$minutes min';
  final hours = minutes ~/ 60;
  final remainder = minutes % 60;
  return remainder == 0 ? '${hours}h' : '${hours}h ${remainder}m';
}

/// A single-field prompt, used for names and durations.
///
/// Returns the entered text, or null if cancelled.
Future<String?> promptForText(
  BuildContext context, {
  required String title,
  required String label,
  String initialValue = '',
  String? Function(String?)? validator,
  TextInputType? keyboardType,
  String confirmLabel = 'Save',
}) {
  final controller = TextEditingController(text: initialValue);
  final formKey = GlobalKey<FormState>();

  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      final v = dialogContext.practiceTheme.visual;

      return AlertDialog(
        backgroundColor: v.components.dialog.background,
        title: Text(title, style: v.typography.headingSmall),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            keyboardType: keyboardType,
            style: v.typography.bodyLarge,
            decoration: InputDecoration(
              labelText: label,
              labelStyle: v.typography.labelMedium,
            ),
            validator: validator,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text('Cancel', style: v.typography.labelMedium),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.of(dialogContext).pop(controller.text.trim());
              }
            },
            child: Text(confirmLabel, style: v.typography.labelLarge),
          ),
        ],
      );
    },
  );
}

/// Confirms a destructive action.
Future<bool> confirmDestructive(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Delete',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final v = dialogContext.practiceTheme.visual;

      return AlertDialog(
        backgroundColor: v.components.dialog.background,
        title: Text(title, style: v.typography.headingSmall),
        content: Text(message, style: v.typography.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('Cancel', style: v.typography.labelMedium),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              confirmLabel,
              style: v.typography.labelLarge.copyWith(
                color: v.colors.failure,
              ),
            ),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Reads the theme without a widget, for callers that already have a context.
PracticeTheme themeOf(BuildContext context) => context.practiceTheme;
