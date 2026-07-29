import '../session/session_state.dart';

/// User preferences. Manual control is the default everywhere.
abstract interface class SettingsRepository {
  Future<AppSettings> load();
  Future<void> save(AppSettings settings);
}

/// The full settings surface. Small and explicit rather than a key-value bag,
/// so a typo is a compile error.
class AppSettings {
  const AppSettings({
    this.sectionCompletionMode = SectionCompletionMode.manual,
    this.themeId = 'default',
    this.keepScreenOn = true,
  });

  /// Manual by default: the application assists practice, it does not dictate.
  final SectionCompletionMode sectionCompletionMode;

  /// Only the theme's identity is persisted; the theme itself lives in the app.
  final String themeId;

  /// On by default — the timer should be readable with a guitar in both hands.
  final bool keepScreenOn;

  AppSettings copyWith({
    SectionCompletionMode? sectionCompletionMode,
    String? themeId,
    bool? keepScreenOn,
  }) {
    return AppSettings(
      sectionCompletionMode:
          sectionCompletionMode ?? this.sectionCompletionMode,
      themeId: themeId ?? this.themeId,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.sectionCompletionMode == sectionCompletionMode &&
      other.themeId == themeId &&
      other.keepScreenOn == keepScreenOn;

  @override
  int get hashCode => Object.hash(sectionCompletionMode, themeId, keepScreenOn);
}
