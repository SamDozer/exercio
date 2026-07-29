import 'package:guitar_practice_app/runtime/practice_deadline_scheduler.dart';

/// Records what practice asked of the platform.
///
/// Deliberately records the whole [ScheduledDeadline], not just its id: the
/// resolved sound and the trigger time are the parts most worth asserting on,
/// because they are what a locked phone will actually play and when.
class FakePracticeDeadlineScheduler implements PracticeDeadlineScheduler {
  FakePracticeDeadlineScheduler({
    this.capabilityValue = DeadlineCapability.available,
    this.failEverySchedule = false,
    this.throwOnSchedule = false,
  });

  DeadlineCapability capabilityValue;

  /// Simulates a device where exact access was refused.
  bool failEverySchedule;

  /// Simulates a platform channel blowing up mid-session.
  bool throwOnSchedule;

  final List<ScheduledDeadline> scheduled = [];
  final List<String> cancelled = [];
  int cancelAllCount = 0;
  int settingsOpened = 0;

  /// Deadlines a background alarm has already sounded.
  final Set<String> pendingDelivered = {};
  int takeDeliveredCount = 0;

  /// Currently armed, in scheduling order.
  List<String> get armed {
    final live = <String>[];
    for (final deadline in scheduled) {
      live.remove(deadline.id);
      live.add(deadline.id);
    }
    for (final id in cancelled) {
      live.remove(id);
    }
    return live;
  }

  ScheduledDeadline? lastFor(String id) {
    final matches = scheduled.where((d) => d.id == id);
    return matches.isEmpty ? null : matches.last;
  }

  /// Pretends a background alarm fired for [id].
  void deliverNatively(String id) => pendingDelivered.add(id);

  @override
  Future<DeadlineCapability> capability() async => capabilityValue;

  @override
  Future<DeadlineScheduleResult> schedule(ScheduledDeadline deadline) async {
    if (throwOnSchedule) throw StateError('channel exploded');

    scheduled.add(deadline);
    return DeadlineScheduleResult(
      scheduled: !failEverySchedule,
      capability: capabilityValue,
    );
  }

  @override
  Future<void> cancel(String deadlineId) async => cancelled.add(deadlineId);

  @override
  Future<void> cancelAll() async => cancelAllCount++;

  @override
  Future<Set<String>> takeDelivered() async {
    takeDeliveredCount++;
    final delivered = {...pendingDelivered};
    pendingDelivered.clear();
    return delivered;
  }

  @override
  Future<void> openSystemSettings() async => settingsOpened++;
}
