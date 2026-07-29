package io.github.samdozer.guitarpractice

import android.os.SystemClock
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private companion object {
        const val CLOCK_CHANNEL = "io.github.samdozer.guitarpractice/clock"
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
    }
}
