import 'metronome_spec.dart';
import 'metronome_status.dart';
import 'accent_pattern.dart';

/// Controls metronome playback.
///
/// Dart sends intent; the implementation owns timing. No Flutter or Android
/// type appears in this contract, so the engine behind it can be replaced
/// without touching a single caller.
abstract interface class MetronomeController {
  /// Starts, or reconfigures if already running.
  ///
  /// Reconfiguring must **not** create a second engine or restart the beat
  /// phase — it applies the new specification to the running stream.
  Future<void> start(MetronomeSpec spec);

  /// Stops and releases the output. Safe to call when already stopped.
  Future<void> stop();

  /// Changes tempo on the running engine.
  ///
  /// Takes effect at the next beat boundary: no gap, no double-trigger, and no
  /// second engine.
  Future<void> setBpm(int bpm);

  /// Changes which beats are accented, without restarting.
  Future<void> setAccentPattern(AccentPattern pattern);

  /// A snapshot of engine state and diagnostics.
  Future<MetronomeStatus> status();
}
