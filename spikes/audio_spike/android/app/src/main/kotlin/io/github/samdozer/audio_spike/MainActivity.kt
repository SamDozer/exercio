package io.github.samdozer.audio_spike

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * SPIKE ONLY. Thin MethodChannel bridge to [AudioEngine].
 *
 * Dart sends intent; the native side owns timing. Nothing here is production
 * architecture — S5 replaces it with the `practice_audio_api` contracts.
 */
class MainActivity : FlutterActivity() {

    private companion object {
        const val CHANNEL = "io.github.samdozer.audio_spike/engine"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val bpm = call.argument<Int>("bpm") ?: 120
                    val beatsPerBar = call.argument<Int>("beatsPerBar") ?: 4
                    MetronomeService.start(applicationContext)
                    AudioEngine.start(applicationContext, bpm, beatsPerBar)
                    result.success(null)
                }

                "stop" -> {
                    AudioEngine.stop()
                    MetronomeService.stop(applicationContext)
                    result.success(null)
                }

                "setBpm" -> {
                    AudioEngine.setBpm(call.argument<Int>("bpm") ?: 120)
                    result.success(null)
                }

                "setBeatsPerBar" -> {
                    AudioEngine.setBeatsPerBar(
                        call.argument<Int>("beatsPerBar") ?: 4
                    )
                    result.success(null)
                }

                "cue" -> {
                    val name = call.argument<String>("sound") ?: "EXERCISE_CUE"
                    AudioEngine.prepare(applicationContext)
                    val sound = runCatching { AudioEngine.Sound.valueOf(name) }
                        .getOrDefault(AudioEngine.Sound.EXERCISE_CUE)
                    AudioEngine.triggerCue(sound)
                    result.success(null)
                }

                "diagnostics" -> result.success(AudioEngine.diagnostics())

                else -> result.notImplemented()
            }
        }
    }
}
