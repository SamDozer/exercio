import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../theme/practice_theme.dart';
import '../../../theme/theme_adapter.dart';
import 'discard_guard.dart';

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
  String? confirmLabel,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _TextPrompt(
      title: title,
      label: label,
      initialValue: initialValue,
      validator: validator,
      keyboardType: keyboardType,
      confirmLabel: confirmLabel ?? context.l10n.save,
    ),
  );
}

class _TextPrompt extends StatefulWidget {
  const _TextPrompt({
    required this.title,
    required this.label,
    required this.initialValue,
    required this.validator,
    required this.keyboardType,
    required this.confirmLabel,
  });

  final String title;
  final String label;
  final String initialValue;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final String confirmLabel;

  @override
  State<_TextPrompt> createState() => _TextPromptState();
}

class _TextPromptState extends State<_TextPrompt> {
  final _formKey = GlobalKey<FormState>();
  late final _text = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ListenableBuilder(
      listenable: _text,
      builder: (context, child) => DiscardGuard(
        dirty: _text.text != widget.initialValue,
        title: context.l10n.discardTyped,
        child: child!,
      ),
      child: AlertDialog(
        backgroundColor: v.components.dialog.background,
        title: Text(widget.title, style: v.typography.headingSmall),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _text,
            autofocus: true,
            keyboardType: widget.keyboardType,
            style: v.typography.bodyLarge,
            decoration: InputDecoration(
              labelText: widget.label,
              labelStyle: v.typography.labelMedium,
            ),
            validator: (value) {
              final problem = widget.validator?.call(value);
              return problem == null ? null : context.l10n.term(problem);
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.cancel, style: v.typography.labelMedium),
          ),
          TextButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                Navigator.of(context).pop(_text.text.trim());
              }
            },
            child: Text(widget.confirmLabel, style: v.typography.labelLarge),
          ),
        ],
      ),
    );
  }
}

/// Confirms a destructive action.
Future<bool> confirmDestructive(
  BuildContext context, {
  required String title,
  String? message,
  String? confirmLabel,
  String? cancelLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final v = dialogContext.practiceTheme.visual;

      return AlertDialog(
        backgroundColor: v.components.dialog.background,
        title: Text(title, style: v.typography.headingSmall),
        content: message == null
            ? null
            : Text(message, style: v.typography.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              cancelLabel ?? dialogContext.l10n.cancel,
              style: v.typography.labelMedium),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              confirmLabel ?? dialogContext.l10n.delete,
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
