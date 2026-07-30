import 'dart:developer' as developer;

import 'package:flutter/services.dart';

import 'practice_deadline_scheduler.dart';

/// Talks to `AlarmManager` through a method channel.
///
/// Every call is failure-tolerant by construction. A denied permission, a
/// missing channel, or a platform exception degrades background delivery and
/// **never** propagates into the session: an exception here would otherwise
/// abort effect application and leave `SessionState` half-applied.
class AndroidPracticeDeadlineScheduler implements PracticeDeadlineScheduler {
  AndroidPracticeDeadlineScheduler([this._channel = _defaultChannel]);

  static const MethodChannel _defaultChannel =
      MethodChannel('io.github.samdozer.guitarpractice/deadlines');

  final MethodChannel _channel;

  /// Remembered so a host without the channel is asked exactly once.
  bool _platformAvailable = true;

  /// The most recent failure, for the diagnostics view. Never shown raw to a
  /// user, but never thrown away either.
  String? lastFailure;

  void _log(String method, Object error) => developer.log(
        'deadline scheduler: $method failed',
        name: 'practice.deadlines',
        error: error,
        level: 900,
      );

  @override
  Future<DeadlineCapability> capability() async {
    final name = await _invoke<String>('capability');
    return switch (name) {
      'available' => DeadlineCapability.available,
      'needsPermission' => DeadlineCapability.needsPermission,
      _ => DeadlineCapability.unsupported,
    };
  }

  @override
  Future<DeadlineScheduleResult> schedule(ScheduledDeadline deadline) async {
    final result = await _invoke<Map<Object?, Object?>>(
      'schedule',
      deadline.toWire(),
    );
    if (result == null) return DeadlineScheduleResult.unsupported;

    return DeadlineScheduleResult(
      scheduled: result['scheduled'] == true,
      capability: switch (result['capability']) {
        'available' => DeadlineCapability.available,
        'needsPermission' => DeadlineCapability.needsPermission,
        _ => DeadlineCapability.unsupported,
      },
    );
  }

  @override
  Future<void> cancel(String deadlineId) =>
      _invoke<void>('cancel', {'id': deadlineId});

  @override
  Future<void> cancelAll() => _invoke<void>('cancelAll');

  @override
  Future<Set<String>> takeDelivered() async {
    final ids = await _invoke<List<Object?>>('takeDelivered');
    if (ids == null) return const {};
    return ids.whereType<String>().toSet();
  }

  @override
  Future<void> openSystemSettings() => _invoke<void>('openSystemSettings');

  Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    if (!_platformAvailable) return null;
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException catch (error) {
      // No channel on this host. Stop asking, but say so once.
      _platformAvailable = false;
      _log(method, error);
      return null;
    } on Object catch (error) {
      // A refused alarm, a revoked permission, a vendor quirk. Background
      // precision suffers; practice does not — but the failure is no longer
      // indistinguishable from success.
      lastFailure = '$method: $error';
      _log(method, error);
      return null;
    }
  }
}
