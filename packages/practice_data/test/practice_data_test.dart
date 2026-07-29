import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceDataPackageName, 'practice_data');
  });

  test('package can reach practice_core, proving the workspace edge resolves',
      () {
    final lifecycle = Lifecycle.initial(DateTime.utc(2026, 7, 27));

    expect(lifecycle.revision, 1);
    expect(AttemptOutcome.values, contains(AttemptOutcome.clean));
  });
}
