import 'package:flutter/services.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

/// The single platform channel to the Android engine.
///
/// Every platform error is converted into an [AudioException] here, so callers
/// never catch a `PlatformException` and never learn which platform they run
/// on.
class AudioChannel {
  const AudioChannel([this._channel = _defaultChannel]);

  static const MethodChannel _defaultChannel =
      MethodChannel('io.github.samdozer.practice_audio/engine');

  final MethodChannel _channel;

  Future<T?> invoke<T>(String method, [Map<String, Object?>? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      throw AudioException(
        AudioException.failureFromCode(error.code),
        error.message ?? 'Audio engine error',
        code: error.code,
      );
    } on MissingPluginException catch (error) {
      throw AudioException(
        AudioFailure.engineUnavailable,
        error.message ?? 'Audio engine is not available on this platform',
      );
    }
  }

  Future<Map<Object?, Object?>?> invokeMap(
    String method, [
    Map<String, Object?>? arguments,
  ]) =>
      invoke<Map<Object?, Object?>>(method, arguments);
}
