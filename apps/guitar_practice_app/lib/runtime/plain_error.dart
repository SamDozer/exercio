import 'dart:developer' as developer;

/// Logs what went wrong and hands back [sentence] for the screen.
///
/// Raw error text means nothing to a player, and can quote their own notes.
String plainError(String sentence, Object error, StackTrace stack) {
  developer.log(
    sentence,
    name: 'practice.app',
    error: error,
    stackTrace: stack,
  );
  return sentence;
}
