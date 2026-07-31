# Exercio release rules.
#
# Deliberately almost empty. The Flutter Gradle plugin already contributes the
# engine and plugin keep rules, and nothing in this app uses reflection, JNI
# name lookup, or serialization by class name.
#
# The two entry points below are reached by the Android framework rather than
# by app code, so R8 cannot see the references.

# Started by AlarmManager through a PendingIntent.
-keep class io.github.samdozer.guitarpractice.PracticeDeadlineReceiver { *; }

# Started by startForegroundService.
-keep class io.github.samdozer.practice_audio_android.MetronomeService { *; }
