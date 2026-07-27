import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceDataPackageName, 'practice_data');
  });

  test('package can reach practice_core, proving the workspace edge resolves', () {
    expect(practiceCorePackageName, 'practice_core');
  });
}
