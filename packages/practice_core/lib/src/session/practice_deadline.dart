import 'package:meta/meta.dart';

enum PracticeDeadlineType { sectionTarget, exerciseTarget }

/// A moment the app should produce a cue at, expressed in monotonic time.
///
/// The app layer schedules these so a cue still fires while Flutter is
/// suspended. Native may produce sound; only Dart may change state. The [id]
/// lets the adapter suppress a duplicate cue for a deadline native already
/// fired.
///
/// Section timing and focus timing must both work with the metronome silent, so
/// this abstraction is deliberately not tied to audio playback.
@immutable
class PracticeDeadline {
  const PracticeDeadline({
    required this.id,
    required this.type,
    required this.atMonotonic,
  });

  final String id;
  final PracticeDeadlineType type;
  final Duration atMonotonic;

  @override
  bool operator ==(Object other) =>
      other is PracticeDeadline &&
      other.id == id &&
      other.type == type &&
      other.atMonotonic == atMonotonic;

  @override
  int get hashCode => Object.hash(id, type, atMonotonic);

  @override
  String toString() =>
      'PracticeDeadline($id, ${type.name}, ${atMonotonic.inSeconds}s)';
}
