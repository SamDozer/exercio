package io.github.samdozer.practice_audio_android

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioTrack
import android.os.Handler
import android.os.Looper
import android.util.Log
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Plays a single cue, whether or not the metronome is running.
 *
 * Two paths, one rule: **never disturb the beat.**
 *
 * - Metronome running — the cue is mixed into the engine's existing output, so
 *   the beat phase is untouched. No stop, restart, flush, or resynchronise.
 * - Metronome silent — a short-lived track plays the cue and releases. A silent
 *   metronome is never kept running to carry cues, and a cue is never queued
 *   waiting for a metronome that may never start.
 *
 * Used by both the plugin (foreground cues) and the alarm receiver (background
 * cues), so both make exactly the same sound.
 */
object CueSounder {

    private const val TAG = "CueSounder"
    private const val FALLBACK_SAMPLE_RATE = 48_000

    /** Longest a one-shot cue may hold a track before it is reclaimed. */
    private const val MAX_CUE_MS = 4_000L

    /**
     * A cache key that identifies the SOUND, not the occasion.
     *
     * Both the role and a fingerprint of the sound's configuration are included:
     * an exercise target and a section target must never resolve to the same
     * cached PCM merely because both were requested by a deadline. Deliberately
     * not derived from a theme id — the engine knows nothing about themes.
     */
    fun cacheKey(cue: String, spec: SoundSpec?): String =
        "$cue:${spec?.fingerprint() ?: "fallback"}"

    /**
     * Sounds [spec] for role [cue], falling back when it is unrenderable.
     *
     * A null spec means the wire form was unsupported — an asset sound, or
     * something malformed. Rather than render silence, a plain audible tone is
     * used: a cue the user does not hear is a cue that did not happen.
     *
     * Returns false only when nothing could be played at all.
     */
    fun play(context: Context, cue: String, spec: SoundSpec?): Boolean {
        val sound = spec ?: fallback()
        val key = cacheKey(cue, sound)

        // Mixed into the live stream when running, so the beat is untouched.
        if (MetronomeEngine.playCue(key, sound)) return true

        return playStandalone(context, key, sound)
    }

    /**
     * The last-resort cue.
     *
     * Deliberately plain. It exists so an unsupported theme sound still
     * produces a noise at the right moment.
     */
    fun fallback(): SoundSpec = SoundSpec.Synth(
        frequencyHz = 880.0,
        durationMs = 180,
        gain = 0.7,
        character = "soft"
    )

    private fun playStandalone(
        context: Context,
        key: String,
        spec: SoundSpec
    ): Boolean {
        val sampleRate = nativeSampleRate(context)
        val samples = MetronomeEngine.renderFor(key, spec)
            ?: spec.render(sampleRate)
        if (samples.isEmpty()) return false

        var track: AudioTrack? = null
        try {
            track = AudioTrack.Builder()
                .setAudioAttributes(
                    AudioAttributes.Builder()
                        // A practice cue is an alert about a timer, not music.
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

            val doomed = track
            // Release exactly once, whichever of these arrives first: the
            // completion marker, the failsafe timer, or an exception below.
            // Never depending on the marker alone is what stops a one-shot
            // track surviving indefinitely.
            val releaseOnce = AtomicBoolean(false)
            val release = {
                if (releaseOnce.compareAndSet(false, true)) {
                    runCatching { doomed.pause() }
                    runCatching { doomed.flush() }
                    runCatching { doomed.release() }
                }
            }

            track.write(samples, 0, samples.size)
            track.setNotificationMarkerPosition(samples.size)
            track.setPlaybackPositionUpdateListener(
                object : AudioTrack.OnPlaybackPositionUpdateListener {
                    override fun onMarkerReached(reached: AudioTrack?) = release()
                    override fun onPeriodicNotification(t: AudioTrack?) = Unit
                }
            )

            // The failsafe. A marker that never arrives — no Looper, a frozen
            // process, a vendor quirk — must not leak a global audio resource.
            val clipMs = (samples.size * 1000L / sampleRate) + 500L
            handler().postDelayed(release, clipMs.coerceAtMost(MAX_CUE_MS))

            track.play()
            return true
        } catch (error: Throwable) {
            Log.w(TAG, "Could not play cue $key", error)
            runCatching { track?.release() }
            return false
        }
    }

    private fun handler(): Handler =
        Handler(Looper.myLooper() ?: Looper.getMainLooper())

    private fun nativeSampleRate(context: Context): Int {
        val manager =
            context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
                ?: return FALLBACK_SAMPLE_RATE
        return manager.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
            ?.toIntOrNull() ?: FALLBACK_SAMPLE_RATE
    }
}
