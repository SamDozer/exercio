import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceCorePackageName, 'practice_core');
  });
}
