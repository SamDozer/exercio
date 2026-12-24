import 'package:flutter/material.dart';

import '../../../theme/theme_adapter.dart';

/// One selectable answer.
///
/// Selection is signalled three ways — a border, a fill and a tick — because a
/// theme may render any one of them faintly, and "which did I choose?" is not
/// a question a questionnaire should provoke.
class DnaChoiceTile extends StatelessWidget {
  const DnaChoiceTile({
    required this.label,
    required this.selected,
    required this.onTap,
    this.detail,
    this.enabled = true,
    super.key,
  });

  final String label;
  final String? detail;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final foreground =
        enabled ? v.colors.textPrimary : v.colors.textDisabled;

    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      container: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(v.shapes.controlRadius),
          child: Container(
            constraints:
                BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
            padding: EdgeInsets.symmetric(
              horizontal: v.spacing.md,
              vertical: v.spacing.sm,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? v.colors.selected.withValues(alpha: 0.18)
                  : v.colors.surface,
              borderRadius: BorderRadius.circular(v.shapes.controlRadius),
              border: Border.all(
                color: selected ? v.colors.primary : v.colors.border,
                width: selected
                    ? v.shapes.selectedBorderWidth
                    : v.shapes.borderWidth,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: v.typography.bodyLarge.copyWith(
                          color: foreground,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w400,
                        ),
                      ),
                      if (detail != null) ...[
                        SizedBox(height: v.spacing.xs),
                        Text(
                          detail!,
                          style: v.typography.bodySmall.copyWith(
                            color: v.colors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (selected)
                  Icon(Icons.check_circle, color: v.colors.primary, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A compact selectable pill, for answers that are one or two words.
class DnaChoiceChip extends StatelessWidget {
  const DnaChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.enabled = true,
    super.key,
  });

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      container: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(v.shapes.controlRadius),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: EdgeInsets.symmetric(
              horizontal: v.spacing.md,
              vertical: v.spacing.sm,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? v.colors.selected.withValues(alpha: 0.18)
                  : v.colors.surface,
              borderRadius: BorderRadius.circular(v.shapes.controlRadius),
              border: Border.all(
                color: selected ? v.colors.primary : v.colors.border,
                width: selected
                    ? v.shapes.selectedBorderWidth
                    : v.shapes.borderWidth,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  Icon(Icons.check, size: 16, color: v.colors.primary),
                  SizedBox(width: v.spacing.xs),
                ],
                Flexible(
                  child: Text(
                    label,
                    style: v.typography.labelLarge.copyWith(
                      color: enabled
                          ? v.colors.textPrimary
                          : v.colors.textDisabled,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The heading above each step's choices.
class DnaStepHeader extends StatelessWidget {
  const DnaStepHeader({required this.title, this.subtitle, super.key});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: v.typography.headingMedium),
        if (subtitle != null) ...[
          SizedBox(height: v.spacing.xs),
          Text(
            subtitle!,
            style: v.typography.bodyMedium
                .copyWith(color: v.colors.textSecondary),
          ),
        ],
        SizedBox(height: v.spacing.md),
      ],
    );
  }
}
