import '../session/metronome_bpm.dart';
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
    this.metronomeBpm = MetronomeBpm.defaultBpm,
  });

  /// Manual by default: the application assists practice, it does not dictate.
  final SectionCompletionMode sectionCompletionMode;

  /// Only the theme's identity is persisted; the theme itself lives in the app.
  final String themeId;

  /// On by default — the timer should be readable with a guitar in both hands.
  final bool keepScreenOn;

  /// The metronome's own tempo, remembered between sessions.
  ///
  /// The metronome is not owned by an exercise: it must work with nothing
  /// selected, in a section with no exercises, and for an exercise carrying no
  /// BPM of its own. An exercise's BPM is a *recommendation*; this is the
  /// tempo actually chosen.
  final int metronomeBpm;

  AppSettings copyWith({
    SectionCompletionMode? sectionCompletionMode,
    String? themeId,
    bool? keepScreenOn,
    int? metronomeBpm,
  }) {
    return AppSettings(
      sectionCompletionMode:
          sectionCompletionMode ?? this.sectionCompletionMode,
      themeId: themeId ?? this.themeId,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
      metronomeBpm: metronomeBpm ?? this.metronomeBpm,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.sectionCompletionMode == sectionCompletionMode &&
      other.themeId == themeId &&
      other.keepScreenOn == keepScreenOn &&
      other.metronomeBpm == metronomeBpm;

  @override
  int get hashCode =>
      Object.hash(sectionCompletionMode, themeId, keepScreenOn, metronomeBpm);
}
