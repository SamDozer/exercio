import 'package:flutter/widgets.dart';

/// How a surface is drawn. Themes vary wildly here — soft Material cards,
/// hard pixel panels, thin editorial rules — without any widget knowing which.
@immutable
class SurfaceStyle {
  const SurfaceStyle({
    required this.background,
    required this.borderColor,
    required this.borderWidth,
    required this.radius,
    this.shadowColor,
    this.shadowBlur = 0,
    this.shadowOffset = Offset.zero,
  });

  final Color background;
  final Color borderColor;
  final double borderWidth;
  final double radius;

  /// Null means no shadow at all, which is what flat and pixel themes want.
  final Color? shadowColor;
  final double shadowBlur;
  final Offset shadowOffset;

  BoxDecoration toDecoration() => BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
        border: borderWidth <= 0
            ? null
            : Border.all(color: borderColor, width: borderWidth),
        boxShadow: shadowColor == null
            ? null
            : [
                BoxShadow(
                  color: shadowColor!,
                  blurRadius: shadowBlur,
                  offset: shadowOffset,
                ),
              ],
      );
}

/// How a button is drawn, per emphasis level.
@immutable
class ButtonStyleTokens {
  const ButtonStyleTokens({
    required this.background,
    required this.foreground,
    required this.borderColor,
    required this.borderWidth,
    required this.radius,
  });

  final Color background;
  final Color foreground;
  final Color borderColor;
  final double borderWidth;
  final double radius;
}

/// Component-level styling, so feature widgets never assemble their own look.
@immutable
class ComponentTokens {
  const ComponentTokens({
    required this.card,
    required this.elevatedCard,
    required this.selectedCard,
    required this.exerciseRow,
    required this.selectedExerciseRow,
    required this.primaryButton,
    required this.secondaryButton,
    required this.destructiveButton,
    required this.disabledButton,
    required this.input,
    required this.chip,
    required this.dialog,
    required this.bottomSheet,
  });

  final SurfaceStyle card;
  final SurfaceStyle elevatedCard;
  final SurfaceStyle selectedCard;
  final SurfaceStyle exerciseRow;
  final SurfaceStyle selectedExerciseRow;

  final ButtonStyleTokens primaryButton;
  final ButtonStyleTokens secondaryButton;
  final ButtonStyleTokens destructiveButton;
  final ButtonStyleTokens disabledButton;

  final SurfaceStyle input;
  final SurfaceStyle chip;
  final SurfaceStyle dialog;
  final SurfaceStyle bottomSheet;
}

/// Navigation appearance, including the selected/unselected distinction.
@immutable
class NavigationTokens {
  const NavigationTokens({
    required this.background,
    required this.selectedForeground,
    required this.unselectedForeground,
    required this.selectedIndicator,
    required this.indicatorHeight,
  });

  final Color background;
  final Color selectedForeground;
  final Color unselectedForeground;
  final Color selectedIndicator;

  /// Zero means the theme distinguishes selection by colour and weight alone.
  final double indicatorHeight;
}

/// How one semantic state is presented.
///
/// Colour is never alone: every state also carries an icon and a label, so the
/// distinction survives colour blindness, glare, and a dim practice room.
@immutable
class StatePresentation {
  const StatePresentation({
    required this.color,
    required this.icon,
    required this.label,
    required this.borderWidth,
  });

  final Color color;
  final IconData icon;
  final String label;
  final double borderWidth;
}

/// Presentation for every semantic practice state.
@immutable
class StateTokens {
  const StateTokens({
    required this.clean,
    required this.shaky,
    required this.failed,
    required this.unrated,
  });

  final StatePresentation clean;
  final StatePresentation shaky;
  final StatePresentation failed;
  final StatePresentation unrated;

  List<StatePresentation> get all => [clean, shaky, failed, unrated];
}
