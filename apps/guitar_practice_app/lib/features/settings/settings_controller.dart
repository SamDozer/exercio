import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

import '../../audio/metronome_sound_pack.dart';
import '../../audio/practice_audio_binding.dart';
import '../../runtime/plain_error.dart';
import '../../runtime/practice_deadline_scheduler.dart';
import '../../theme/practice_theme.dart';
import '../../theme/theme_registry.dart';

/// Owns user settings for the whole app.
///
/// One instance lives above the navigation shell, so changing a theme repaints
/// every screen at once with no restart. Widgets never touch drift: they read
/// this, and this talks to [SettingsRepository].
class SettingsController extends ChangeNotifier {
  SettingsController(
    this._repository, {
    PracticeDeadlineScheduler deadlines = const NoopPracticeDeadlineScheduler(),
    PracticeAudioBinding? audio,
  })  : _deadlines = deadlines,
        _audio = audio;

  final SettingsRepository _repository;
  final PracticeDeadlineScheduler _deadlines;

  /// Optional: only needed to preview a sound pack.
  final PracticeAudioBinding? _audio;

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// notifyListeners, but never after disposal.
  ///
  /// Loads are triggered after awaits that can outlive the screen — a pop that
  /// races a reload, a lifecycle teardown — and notifying a disposed
  /// ChangeNotifier throws.
  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  AppSettings _settings = const AppSettings();
  bool _isLoading = true;
  String? _error;

  /// Whether target cues can sound with the screen locked.
  ///
  /// Read, never requested: nothing is asked of the user at launch.
  DeadlineCapability _backgroundCues = DeadlineCapability.unsupported;

  AppSettings get settings => _settings;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// The resolved theme. A stored id that no longer exists resolves to the
  /// default rather than crashing, so a removed theme cannot brick the app.
  PracticeTheme get theme => ThemeRegistry.resolve(_settings.themeId);

  /// True when the stored id did not match a registered theme.
  bool get themeFellBack => !ThemeRegistry.isRegistered(_settings.themeId);

  SectionCompletionMode get completionMode => _settings.sectionCompletionMode;
  bool get keepScreenOn => _settings.keepScreenOn;
  DeadlineCapability get backgroundCues => _backgroundCues;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    _notify();

    try {
      _settings = await _repository.load();
      _backgroundCues = await _deadlines.capability();
    } on Object catch (error, stack) {
      // Unreadable settings must not block practice. The product defaults are
      // the safe fallback, and manual completion is among them.
      _settings = const AppSettings();
      _error = plainError('Settings could not be read.', error, stack);
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  /// Sends the user to the system screen, then re-reads what they decided.
  ///
  /// Only ever called from an explicit tap. There is no retry and no second
  /// prompt: a refusal is an answer.
  Future<void> requestBackgroundCueAccess() async {
    await _deadlines.openSystemSettings();
    await refreshBackgroundCues();
  }

  Future<void> refreshBackgroundCues() async {
    _backgroundCues = await _deadlines.capability();
    _notify();
  }

  /// The chosen language code, or null to follow the phone.
  String? get language => _settings.language;

  Future<void> setLanguage(String? code) =>
      _update(_settings.copyWith(language: () => code));

  Future<void> setThemeId(String themeId) =>
      _update(_settings.copyWith(themeId: themeId));

  Future<void> setCompletionMode(SectionCompletionMode mode) =>
      _update(_settings.copyWith(sectionCompletionMode: mode));

  Future<void> setKeepScreenOn(bool value) =>
      _update(_settings.copyWith(keepScreenOn: value));

  /// Remembers the metronome's tempo between sessions.
  ///
  /// Called at boundaries — a drag ending, a step, leaving practice — never per
  /// slider frame, so a tempo sweep is not forty database writes.
  Future<void> setMetronomeBpm(int bpm) =>
      _update(_settings.copyWith(metronomeBpm: MetronomeBpm.clamp(bpm)));

  int get metronomeBpm => _settings.metronomeBpm;

  /// The chosen metronome voice. An unknown or retired id resolves to Studio
  /// Click rather than leaving the user without a metronome.
  MetronomeSoundPack get soundPack =>
      MetronomeSoundPacks.resolve(_settings.metronomeSoundPackId);

  bool get soundPackFellBack =>
      !MetronomeSoundPacks.isRegistered(_settings.metronomeSoundPackId);

  /// Which optional fields are visible.
  PracticeFields get fields => _settings.fields;

  /// Changes visibility only. No stored value is ever removed by a toggle —
  /// turn a field back on and everything recorded while it was hidden is there.
  Future<void> setFields(PracticeFields fields) =>
      _update(_settings.copyWith(fields: fields));

  Future<void> setSoundPack(String packId) =>
      _update(_settings.copyWith(metronomeSoundPackId: packId));

  /// Plays one accent and one beat from [pack].
  ///
  /// A one-shot preview: it never starts a continuous metronome, and it changes
  /// nothing until the user actually selects the pack.
  Future<void> previewSoundPack(MetronomeSoundPack pack) async {
    final audio = _audio;
    if (audio == null) return;
    try {
      await audio.previewPack(pack);
    } on Object catch (error) {
      _error = "That sound couldn't be played.";
      developer.log(
        'sound pack preview failed',
        name: 'practice.settings',
        error: error,
      );
      _notify();
    }
  }

  /// Applies optimistically, then persists.
  ///
  /// The UI must not wait on a disk write to repaint; if the write fails the
  /// change stays applied for this run and is reported rather than silently
  /// reverted under the user's finger.
  Future<void> _update(AppSettings next) async {
    if (next == _settings) return;

    _settings = next;
    _error = null;
    _notify();

    try {
      await _repository.save(next);
    } on Object catch (error, stack) {
      _error = plainError('Settings could not be saved.', error, stack);
      _notify();
    }
  }
}
