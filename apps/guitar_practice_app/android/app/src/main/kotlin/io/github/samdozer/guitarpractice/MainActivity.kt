package io.github.samdozer.guitarpractice

import android.content.Intent
import android.os.Build
import android.os.SystemClock
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private companion object {
        const val CLOCK_CHANNEL = "io.github.samdozer.guitarpractice/clock"
        const val SCREEN_CHANNEL = "io.github.samdozer.guitarpractice/screen"
        const val DEADLINE_CHANNEL = "io.github.samdozer.guitarpractice/deadlines"
        const val SYSTEM_CHANNEL = "io.github.samdozer.guitarpractice/system"
    }

    private val deadlines by lazy { PracticeDeadlines(applicationContext) }
    private val documents by lazy { DocumentPicker(this) }

    @Deprecated("The platform activity API; FlutterActivity has no other.")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (documents.onActivityResult(requestCode, resultCode, data)) return
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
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

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SYSTEM_CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "appInfo" -> result.success(
                    mapOf(
                        "version" to packageManager
                            .getPackageInfo(packageName, 0).versionName,
                        "android" to Build.VERSION.RELEASE
                    )
                )
                "saveDocument" -> documents.save(
                    name = call.argument<String>("name") ?: "backup.json",
                    text = call.argument<String>("text") ?: "",
                    result = result
                )
                "openDocument" -> documents.open(result)
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DEADLINE_CHANNEL
        ).setMethodCallHandler { call, result ->
            // Nothing here touches practice state. It arms sounds, cancels
            // them, and reports what already sounded — Dart owns everything
            // else and re-derives it from monotonic time on resume.
            when (call.method) {
                "capability" -> result.success(deadlines.capability().wire)
                "schedule" ->
                    result.success(deadlines.schedule(call.arguments as? Map<*, *>))
                "cancel" -> {
                    deadlines.cancel(call.argument<String>("id"))
                    result.success(null)
                }
                "cancelAll" -> {
                    deadlines.cancelAll()
                    result.success(null)
                }
                "takeDelivered" -> result.success(deadlines.takeDelivered())
                "openSystemSettings" -> {
                    deadlines.openSystemSettings()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
}
