import 'package:flutter/foundation.dart';
import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:practice_core/practice_core.dart';

/// Whether background target cues can actually be delivered.
enum DeadlineCapability {
  /// Deadlines will wake the device and sound at the right moment.
  available,

  /// The platform can do it, but the user has not granted the access.
  /// Practice is unaffected; only background precision is.
  needsPermission,

  /// No platform support at all — a non-Android host, or the channel is
  /// missing. Foreground practice is unaffected.
  unsupported,
}

/// A deadline with everything native needs to sound it, and nothing more.
///
/// It carries a **resolved** [SoundSource] rather than a theme id, because the
/// theme decides the sound and native must never learn about themes. The sound
/// is resolved at scheduling time: that is the theme that was active when the
/// user started practising.
@immutable
class ScheduledDeadline {
  const ScheduledDeadline({
    required this.deadline,
    required this.cue,
    required this.sound,
    required this.sessionToken,
  });

  final PracticeDeadline deadline;
  final AudioCueId cue;
  final SoundSource sound;

  /// Identifies the session that armed this.
  ///
  /// An alarm that outlives its session — the app was updated, the process was
  /// killed, a new session started — is discarded rather than sounded.
  final String sessionToken;

  String get id => deadline.id;
  PracticeDeadlineType get type => deadline.type;

  /// Elapsed-realtime, from the same source the reducers use.
  ///
  /// Never converted to a wall-clock instant: a clock correction or a timezone
  /// change would move the deadline, and the practice clock does not move.
  Duration get atMonotonic => deadline.atMonotonic;

  Map<String, Object?> toWire() => {
        'id': id,
        'type': type.name,
        'triggerAtElapsedMs': atMonotonic.inMilliseconds,
        'cue': cue.name,
        'sound': sound.toWire(),
        'sessionToken': sessionToken,
      };
}

/// The outcome of asking for a deadline.
@immutable
class DeadlineScheduleResult {
  const DeadlineScheduleResult({
    required this.scheduled,
    required this.capability,
  });

  /// Nothing was scheduled and nothing is wrong — used where there is no
  /// platform to schedule on.
  static const unsupported = DeadlineScheduleResult(
    scheduled: false,
    capability: DeadlineCapability.unsupported,
  );

  /// True when a deadline is armed. False is never an error: foreground
  /// practice delivers the same cue from the reducer's own tick.
  final bool scheduled;
  final DeadlineCapability capability;
}

/// Schedules the moments practice needs a sound at, even with Flutter asleep.
///
/// **Native delivers sound. Only Dart changes state.** Nothing here advances a
/// section, finishes an attempt, writes history, or touches `SessionState`;
/// when Flutter resumes, the reducers re-derive everything from monotonic time.
abstract interface class PracticeDeadlineScheduler {
  Future<DeadlineCapability> capability();

  Future<DeadlineScheduleResult> schedule(ScheduledDeadline deadline);

  Future<void> cancel(String deadlineId);

  /// Drops every deadline this app has armed.
  ///
  /// Called when a session ends and again at startup, so an alarm from a
  /// session that crashed can never sound into an unrelated moment.
  Future<void> cancelAll();

  /// Deadline ids native has already sounded, clearing them as it reads.
  ///
  /// This is how a background cue and a resuming Dart tick avoid producing two
  /// audible cues for one target.
  Future<Set<String>> takeDelivered();

  /// Opens the system screen where the user can grant the access.
  ///
  /// Only ever called from an explicit tap.
  Future<void> openSystemSettings();
}

/// Used where there is nothing to schedule on.
///
/// Foreground practice is complete without it: the reducer's tick still emits
/// every cue. Only locked-screen delivery is missing.
class NoopPracticeDeadlineScheduler implements PracticeDeadlineScheduler {
  const NoopPracticeDeadlineScheduler();

  @override
  Future<DeadlineCapability> capability() async =>
      DeadlineCapability.unsupported;

  @override
  Future<DeadlineScheduleResult> schedule(ScheduledDeadline deadline) async =>
      DeadlineScheduleResult.unsupported;

  @override
  Future<void> cancel(String deadlineId) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<Set<String>> takeDelivered() async => const {};

  @override
  Future<void> openSystemSettings() async {}
}
