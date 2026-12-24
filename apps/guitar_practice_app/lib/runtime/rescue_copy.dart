import 'dart:convert';
import 'dart:io';

/// The raw database files in one text, for data the app can no longer open.
///
/// The `-wal` file is included because the newest practice may only be there.
/// Each value is the file in base64, so it can be turned back into the exact
/// original by hand.
Future<String> buildRescueCopy(Directory directory) async {
  final files = <String, String>{};
  await for (final entry in directory.list()) {
    final name = entry.uri.pathSegments.last;
    if (entry is File && name.startsWith('practice.sqlite')) {
      files[name] = base64Encode(await entry.readAsBytes());
    }
  }
  if (files.isEmpty) throw const FileSystemException('No practice data found');
  return jsonEncode({'format': 'exercio-rescue', 'files': files});
}
