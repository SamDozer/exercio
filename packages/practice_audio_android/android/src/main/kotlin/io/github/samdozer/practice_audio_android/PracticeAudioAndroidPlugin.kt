package io.github.samdozer.practice_audio_android

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry

/**
 * Bridges `practice_audio_api` calls to [MetronomeEngine].
 *
 * Dart sends intent; Kotlin owns timing. Every failure is reported with a
 * stable error code the Dart side maps onto a semantic `AudioFailure`, so no
 * platform exception ever escapes the API.
 */
class PracticeAudioAndroidPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    ActivityAware,
    PluginRegistry.RequestPermissionsResultListener {

    private companion object {
        const val CHANNEL = "io.github.samdozer.practice_audio/engine"

        const val ERROR_ENGINE = "engine_unavailable"
        const val ERROR_CONFIG = "invalid_configuration"

        const val REQUEST_NOTIFICATIONS = 5102
    }

    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    private var activityBinding: ActivityPluginBinding? = null
    private var askedForNotifications = false

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activityBinding = binding
        binding.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivity() {
        activityBinding?.removeRequestPermissionsResultListener(this)
        activityBinding = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    /**
     * Asks, once per run, to show the notification that carries Stop.
     *
     * Asked when the metronome first plays, because that is when the answer
     * means something. Playback never waits for it: a refusal hides the
     * notification and changes nothing else.
     */
    private fun askToShowNotification() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return
        val activity = activityBinding?.activity ?: return
        if (askedForNotifications) return
        if (activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED
        ) return
        askedForNotifications = true
        activity.requestPermissions(
            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
            REQUEST_NOTIFICATIONS
        )
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ): Boolean {
        if (requestCode != REQUEST_NOTIFICATIONS) return false
        // Posted again: the first attempt happened before it was allowed.
        if (grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED &&
            MetronomeEngine.isRunning
        ) {
            MetronomeService.start(context)
        }
        return true
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, CHANNEL)
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        MetronomeEngine.stop()
        MetronomeEngine.clearCueCache()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {
                "start" -> start(call, result)
                "stop" -> {
                    MetronomeEngine.stop()
                    MetronomeService.stop(context)
                    result.success(null)
                }
                "setBpm" -> {
                    val bpm = call.argument<Int>("bpm")
                        ?: return result.error(ERROR_CONFIG, "Missing bpm", null)
                    MetronomeEngine.setBpm(bpm)
                    result.success(null)
                }
                "setAccentPattern" -> setAccentPattern(call, result)
                "playCue" -> playCue(call, result)
                "preloadCues" -> preloadCues(call, result)
                "status" -> result.success(MetronomeEngine.status())
                else -> result.notImplemented()
            }
        } catch (error: Throwable) {
            // Never let a native failure cross as an unhandled crash: the Dart
            // side converts this into an AudioException.
            result.error(
                ERROR_ENGINE,
                error.message ?: "Audio engine failure",
                null
            )
        }
    }

    private fun start(call: MethodCall, result: MethodChannel.Result) {
        val bpm = call.argument<Int>("bpm")
            ?: return result.error(ERROR_CONFIG, "Missing bpm", null)

        val pattern = (call.argument<List<Int>>("accentPattern") ?: emptyList())
            .toIntArray()
        if (pattern.isEmpty()) {
            return result.error(ERROR_CONFIG, "Empty accent pattern", null)
        }

        val regular = SoundSpec.fromWire(call.argument<Map<*, *>>("regularBeat"))
        val accented = SoundSpec.fromWire(call.argument<Map<*, *>>("accentedBeat"))
        if (regular == null || accented == null) {
            return result.error(ERROR_CONFIG, "Invalid beat sound", null)
        }

        // Foreground first: from Android 17 an app in the background may only
        // write audio while a while-in-use foreground service is running, and
        // the service only gains that capability if it was started while the
        // app was visible. Starting it before playback is what buys the
        // metronome the right to keep sounding once the screen locks.
        //
        // Failure here is NOT fatal to playback. Android 12+ refuses a
        // background service start outright, and a visible app can still make
        // a noise — refusing to start the metronome as well would turn a
        // backgrounding restriction into a silent metronome in the user's
        // hands.
        call.argument<Map<String, String>>("notification")?.let {
            MetronomeService.words = it
        }
        MetronomeEngine.foregroundService = MetronomeService.start(context)
        MetronomeEngine.start(context, bpm, pattern, regular, accented)
        askToShowNotification()
        result.success(null)
    }

    private fun setAccentPattern(call: MethodCall, result: MethodChannel.Result) {
        val pattern = (call.argument<List<Int>>("accentPattern") ?: emptyList())
            .toIntArray()
        if (pattern.isEmpty()) {
            return result.error(ERROR_CONFIG, "Empty accent pattern", null)
        }
        MetronomeEngine.setAccentPattern(pattern)
        result.success(null)
    }

    private fun playCue(call: MethodCall, result: MethodChannel.Result) {
        val cue = call.argument<String>("cue")
            ?: return result.error(ERROR_CONFIG, "Missing cue", null)
        // A null spec means an unsupported wire form. CueSounder substitutes an
        // audible fallback rather than letting the moment pass in silence.
        val spec = SoundSpec.fromWire(call.argument<Map<*, *>>("sound"))

        // Routed through CueSounder, never straight at the engine: with the
        // metronome off the engine has no consumer, and a cue queued there
        // would be inaudible now and replayed in a burst later.
        val played = CueSounder.play(context, cue, spec)
        if (!played) {
            return result.error(ERROR_ENGINE, "Could not play cue $cue", null)
        }
        result.success(null)
    }

    private fun preloadCues(call: MethodCall, result: MethodChannel.Result) {
        val sounds = call.argument<Map<String, Map<*, *>>>("sounds")
            ?: return result.success(null)

        // Known before anything is rendered, so the cache holds samples at the
        // rate they will be played at.
        MetronomeEngine.outputRate(context)
        for ((cue, wire) in sounds) {
            // Skip anything malformed rather than failing the whole preload:
            // one bad sound must not prevent the others being ready.
            SoundSpec.fromWire(wire)?.let {
                // Cached under the same identity playback will ask for, or the
                // preload would warm a key nothing ever reads.
                MetronomeEngine.preloadCue(CueSounder.cacheKey(cue, it), it)
            }
        }
        result.success(null)
    }
}
