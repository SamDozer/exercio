import 'practice_theme.dart';
import 'themes/alien_velocity.dart';
import 'themes/handmade_dream.dart';
import 'themes/memento_chrome.dart';
import 'themes/practice_cartridge.dart';
import 'themes/prism_echo.dart';
import 'themes/studio_dark.dart';

/// Maps a stored `themeId` to a [PracticeTheme].
///
/// Registration is the only step needed to add a theme — no screen changes, no
/// switch statements in feature code.
///
/// Deliberately knows nothing about persistence: it takes a string and returns
/// a theme. Stage 3 stores the id; this resolves it.
abstract final class ThemeRegistry {
  /// The safe default. Functional, high contrast, low distraction.
  static const String defaultThemeId = studioDarkId;

  static final Map<String, PracticeTheme> _themes = {
    for (final theme in all) theme.id: theme,
  };

  /// Every registered theme, in presentation order.
  static final List<PracticeTheme> all = [
    buildStudioDark(),
    buildPrismEcho(),
    buildAlienVelocity(),
    buildHandmadeDream(),
    buildPracticeCartridge(),
    buildMementoChrome(),
  ];

  static List<String> get ids => all.map((theme) => theme.id).toList();

  static PracticeTheme get defaultTheme => _themes[defaultThemeId]!;

  /// Resolves a stored id, **never throwing and never crashing**.
  ///
  /// A null, empty, unknown, or retired id falls back to Studio Dark. A user
  /// whose stored theme was removed in an update still gets a working app.
  static PracticeTheme resolve(String? themeId) {
    if (themeId == null || themeId.trim().isEmpty) return defaultTheme;
    return _themes[themeId] ?? defaultTheme;
  }

  static bool isRegistered(String? themeId) =>
      themeId != null && _themes.containsKey(themeId);
}
