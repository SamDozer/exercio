import 'package:flutter/services.dart';

/// Why a file could not be saved or opened, in words the user can act on.
class DocumentException implements Exception {
  const DocumentException(this.message);

  final String message;

  @override
  String toString() => message;
}

typedef AppInfo = ({String version, String android});

/// What the System settings need from the phone: who we are, and one file.
abstract interface class AppSystem {
  Future<AppInfo> appInfo();

  /// Lets the user choose where to save [text]. False when they cancel.
  Future<bool> saveDocument({required String name, required String text});

  /// Lets the user pick a file. Null when they cancel.
  Future<String?> openDocument();
}

class PlatformAppSystem implements AppSystem {
  const PlatformAppSystem([this._channel = _defaultChannel]);

  static const MethodChannel _defaultChannel =
      MethodChannel('io.github.samdozer.guitarpractice/system');

  final MethodChannel _channel;

  @override
  Future<AppInfo> appInfo() async {
    try {
      final info = await _channel.invokeMapMethod<String, String>('appInfo');
      return (
        version: info?['version'] ?? '',
        android: info?['android'] ?? '',
      );
    } on Object {
      // Shown in About and prefilled in a bug report. Neither is worth an
      // error message when the phone will not say.
      return (version: '', android: '');
    }
  }

  @override
  Future<bool> saveDocument({
    required String name,
    required String text,
  }) async =>
      await _guard(
        () => _channel.invokeMethod<bool>(
          'saveDocument',
          {'name': name, 'text': text},
        ),
        failure: "The file couldn't be saved. Try another location.",
      ) ??
      false;

  @override
  Future<String?> openDocument() => _guard(
        () => _channel.invokeMethod<String>('openDocument'),
        failure: "The file couldn't be opened.",
      );

  Future<T?> _guard<T>(
    Future<T?> Function() call, {
    required String failure,
  }) async {
    try {
      return await call();
    } on PlatformException catch (error) {
      throw DocumentException(
        switch (error.code) {
          'no_picker' => 'This phone has no file manager to choose a file with.',
          'too_large' => "That file is too large to be an Exercio backup.",
          _ => failure,
        },
      );
    } on MissingPluginException {
      throw DocumentException(failure);
    }
  }
}
