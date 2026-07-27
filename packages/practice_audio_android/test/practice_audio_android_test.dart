import 'package:flutter_test/flutter_test.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

void main() {
  test('plugin can reach practice_audio_api, proving the workspace edge resolves', () {
    expect(practiceAudioApiPackageName, 'practice_audio_api');
  });
}
