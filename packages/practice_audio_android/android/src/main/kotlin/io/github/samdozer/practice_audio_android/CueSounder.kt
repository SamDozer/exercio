package io.github.samdozer.practice_audio_android

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioTrack

/**
 * Plays a single cue, whether or not the metronome is running.
 *
 * Two paths, one rule: **never disturb the beat.**
 *
 * - Metronome running — the cue is mixed into the engine's existing output, so
 *   the beat phase is untouched. No stop, restart, or resynchronise.
 * - Metronome silent — a short-lived static track plays the cue and releases.
 *   A silent metronome is *not* kept running to carry cues; that would burn
 *   battery to solve a problem that does not exist.
 *
 * This is used both by the plugin (foreground cues) and by the alarm receiver
 * (background cues), so both make exactly the same sound.
 */
object CueSounder {

    private const val FALLBACK_SAMPLE_RATE = 48_000

    /**
     * Sounds [spec], falling back when it is unrenderable.
     *
     * A null spec means the wire form was unsupported — an asset sound, or
     * something malformed. Rather than render silence, a plain audible tone is
     * used: a cue the user does not hear is a cue that did not happen.
     */
    fun play(context: Context, spec: SoundSpec?) {
        val sound = spec ?: fallback()

        if (MetronomeEngine.isRunning) {
            MetronomeEngine.playCue(CUE_NAME, sound)
            return
        }

        playStandalone(context, sound)
    }

    /**
     * The last-resort cue.
     *
     * Deliberately plain. It exists so that an unsupported theme sound still
     * produces a noise at the right moment.
     */
    fun fallback(): SoundSpec = SoundSpec.Synth(
        frequencyHz = 880.0,
        durationMs = 180,
        gain = 0.7,
        character = "soft"
    )

    private fun playStandalone(context: Context, spec: SoundSpec) {
        val sampleRate = nativeSampleRate(context)
        val samples = spec.render(sampleRate)
        if (samples.isEmpty()) return

        val track = AudioTrack.Builder()
            .setAudioAttributes(
                AudioAttributes.Builder()
                    // A practice cue is an alert about a timer, not music. This
                    // usage also lets it through where media would be ducked.
                    .setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build()
            )
            .setAudioFormat(
                AudioFormat.Builder()
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .setSampleRate(sampleRate)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                    .build()
            )
            .setTransferMode(AudioTrack.MODE_STATIC)
            .setBufferSizeInBytes(samples.size * 2)
            .build()

        track.write(samples, 0, samples.size)
        track.setNotificationMarkerPosition(samples.size)
        track.setPlaybackPositionUpdateListener(
            object : AudioTrack.OnPlaybackPositionUpdateListener {
                override fun onMarkerReached(released: AudioTrack?) {
                    // Released on completion rather than after a sleep: the
                    // receiver's window is short and must not be held open.
                    runCatching { released?.release() }
                }

                override fun onPeriodicNotification(track: AudioTrack?) = Unit
            }
        )
        track.play()
    }

    private fun nativeSampleRate(context: Context): Int {
        val manager =
            context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
                ?: return FALLBACK_SAMPLE_RATE
        return manager.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
            ?.toIntOrNull() ?: FALLBACK_SAMPLE_RATE
    }

    private const val CUE_NAME = "deadline"
}
