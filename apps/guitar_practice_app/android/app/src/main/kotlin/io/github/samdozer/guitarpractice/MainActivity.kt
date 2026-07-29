package io.github.samdozer.guitarpractice

import android.os.SystemClock
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private companion object {
        const val CLOCK_CHANNEL = "io.github.samdozer.guitarpractice/clock"
        const val SCREEN_CHANNEL = "io.github.samdozer.guitarpractice/screen"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CLOCK_CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                // elapsedRealtimeNanos is CLOCK_BOOTTIME: it INCLUDES time the
                // device spent suspended. Dart's Stopwatch is CLOCK_MONOTONIC,
                // which stops during suspend and would silently under-report a
                // session left running with the screen off.
                "elapsedRealtimeNanos" ->
                    result.success(SystemClock.elapsedRealtimeNanos())
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SCREEN_CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                // A window flag, not a wake lock: no permission is required,
                // and Android drops it automatically when the activity is no
                // longer in the foreground — so a crash mid-session can never
                // leave the user's screen pinned on.
                "keepAwake" -> {
                    val keepAwake = call.arguments as? Boolean ?: false
                    runOnUiThread {
                        if (keepAwake) {
                            window.addFlags(
                                WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                            )
                        } else {
                            window.clearFlags(
                                WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                            )
                        }
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
}
