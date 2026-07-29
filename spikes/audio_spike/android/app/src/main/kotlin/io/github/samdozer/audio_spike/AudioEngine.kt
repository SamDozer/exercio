package io.github.samdozer.audio_spike

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioTrack
import android.os.Build
import android.os.SystemClock
import java.util.concurrent.ConcurrentLinkedQueue
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger
import kotlin.math.PI
import kotlin.math.exp
import kotlin.math.roundToInt
import kotlin.math.sin

/**
 * SPIKE ONLY. Sample-scheduled metronome and practice cues on a single
 * AudioTrack.
 *
 * Beats are written at computed sample offsets, so tempo is defined by the
 * sample clock rather than by any Dart or UI timer. That removes scheduling
 * jitter from the path; it does not by itself prove accuracy, which is what the
 * device measurements are for.
 *
 * The sounds here are throwaway. Real sounds come from the theme AudioProfile.
 */
object AudioEngine {

    // --- semantic sound identities (spike stand-ins) ----------------------
    enum class Sound { REGULAR_BEAT, ACCENTED_BEAT, EXERCISE_CUE, SECTION_CUE }

    private const val DEFAULT_SAMPLE_RATE = 48_000

    @Volatile private var sampleRate = DEFAULT_SAMPLE_RATE
    @Volatile private var bufferFrames = 0

    private val running = AtomicBoolean(false)
    private val bpm = AtomicInteger(120)
    private val beatsPerBar = AtomicInteger(4)

    private var track: AudioTrack? = null
    private var writer: Thread? = null

    /** One-shot cues requested from Dart, mixed into the next buffer. */
    private val pendingCues = ConcurrentLinkedQueue<Sound>()

    // --- rendered sound tables -------------------------------------------
    private lateinit var regularBeat: ShortArray
    private lateinit var accentedBeat: ShortArray
    private lateinit var exerciseCue: ShortArray
    private lateinit var sectionCue: ShortArray

    // --- diagnostics ------------------------------------------------------
    @Volatile var beatCount: Long = 0; private set
    @Volatile var lastDriftMs: Double = 0.0; private set
    @Volatile var underrunCount: Int = 0; private set
    @Volatile var lastBpmApplied: Int = 120; private set
    private var firstBeatNanos: Long = 0
    private var beatsSinceStart: Long = 0

    val isRunning: Boolean get() = running.get()

    fun diagnostics(): Map<String, Any> = mapOf(
        "running" to running.get(),
        "sampleRate" to sampleRate,
        "bufferFrames" to bufferFrames,
        "bpm" to bpm.get(),
        "beatsPerBar" to beatsPerBar.get(),
        "beatCount" to beatCount,
        "driftMs" to lastDriftMs,
        "underrunCount" to underrunCount,
        "framesPerBeat" to framesPerBeat(bpm.get())
    )

    private fun framesPerBeat(currentBpm: Int): Int =
        (sampleRate.toDouble() * 60.0 / currentBpm.toDouble()).roundToInt()

    fun prepare(context: Context) {
        if (::regularBeat.isInitialized) return
        sampleRate = queryNativeSampleRate(context)
        regularBeat = renderClick(1000.0, 0.018, 0.85)
        accentedBeat = renderClick(1600.0, 0.022, 1.0)
        exerciseCue = renderTwoTone(660.0, 990.0, 0.090, 0.7)
        sectionCue = renderDoubleTone(440.0, 0.120, 0.060, 0.75)
    }

    private fun queryNativeSampleRate(context: Context): Int {
        val am = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
            ?: return DEFAULT_SAMPLE_RATE
        val value = am.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
        return value?.toIntOrNull() ?: DEFAULT_SAMPLE_RATE
    }

    fun start(context: Context, startBpm: Int, bar: Int) {
        prepare(context)
        if (running.get()) {
            setBpm(startBpm)
            return
        }
        bpm.set(startBpm.coerceIn(20, 400))
        beatsPerBar.set(bar.coerceIn(1, 16))

        val minBytes = AudioTrack.getMinBufferSize(
            sampleRate,
            AudioFormat.CHANNEL_OUT_MONO,
            AudioFormat.ENCODING_PCM_16BIT
        )
        val bufferBytes = if (minBytes > 0) minBytes * 2 else sampleRate
        bufferFrames = bufferBytes / 2

        val audioTrack = AudioTrack.Builder()
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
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
            .setBufferSizeInBytes(bufferBytes)
            .setTransferMode(AudioTrack.MODE_STREAM)
            .build()

        track = audioTrack
        beatCount = 0
        beatsSinceStart = 0
        firstBeatNanos = 0
        lastDriftMs = 0.0
        underrunCount = 0
        pendingCues.clear()

        running.set(true)
        audioTrack.play()

        writer = Thread({ renderLoop(audioTrack) }, "spike-audio-writer").also {
            it.priority = Thread.MAX_PRIORITY
            it.start()
        }
    }

    fun stop() {
        if (!running.getAndSet(false)) return
        writer?.join(500)
        writer = null
        track?.let {
            // Pause before flush so the hardware buffer is dropped rather than
            // drained: a stop that plays out a tail is a stop that feels laggy.
            runCatching { it.pause() }
            runCatching { it.flush() }
            runCatching { it.stop() }
            runCatching { it.release() }
        }
        track = null
    }

    fun setBpm(newBpm: Int) {
        bpm.set(newBpm.coerceIn(20, 400))
    }

    fun setBeatsPerBar(bar: Int) {
        beatsPerBar.set(bar.coerceIn(1, 16))
    }

    fun triggerCue(sound: Sound) {
        pendingCues.add(sound)
    }

    /**
     * Fills buffers continuously. Beat positions are tracked in frames, so a
     * BPM change takes effect at the next beat boundary without shifting the
     * current beat's phase — no gap, no double-trigger.
     */
    private fun renderLoop(audioTrack: AudioTrack) {
        val chunkFrames = (bufferFrames / 2).coerceAtLeast(256)
        val buffer = ShortArray(chunkFrames)

        // Frames remaining until the next beat lands. Zero fires immediately.
        var framesToNextBeat = 0

        // Sounds currently sounding: table + how far into it we are.
        val active = ArrayList<ActiveSound>(8)

        while (running.get()) {
            java.util.Arrays.fill(buffer, 0)

            var offset = 0
            while (offset < chunkFrames) {
                if (framesToNextBeat <= 0) {
                    val currentBpm = bpm.get()
                    lastBpmApplied = currentBpm

                    val isAccent = beatsPerBar.get() > 1 &&
                        (beatsSinceStart % beatsPerBar.get().toLong() == 0L)
                    active.add(
                        ActiveSound(
                            if (isAccent) accentedBeat else regularBeat,
                            offset
                        )
                    )

                    recordBeatTiming(currentBpm)
                    framesToNextBeat = framesPerBeat(currentBpm)
                }
                val advance = minOf(framesToNextBeat, chunkFrames - offset)
                offset += advance
                framesToNextBeat -= advance
            }

            // One-shot cues start at the top of this buffer.
            while (true) {
                val cue = pendingCues.poll() ?: break
                active.add(ActiveSound(tableFor(cue), 0))
            }

            mixInto(buffer, active)

            val written = audioTrack.write(buffer, 0, buffer.size)
            if (written < 0) break

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                underrunCount = audioTrack.underrunCount
            }
        }
    }

    private fun recordBeatTiming(currentBpm: Int) {
        val now = SystemClock.elapsedRealtimeNanos()
        if (beatsSinceStart == 0L) {
            firstBeatNanos = now
        } else {
            val expectedNs =
                (beatsSinceStart.toDouble() * 60_000_000_000.0 / currentBpm.toDouble())
            val actualNs = (now - firstBeatNanos).toDouble()
            lastDriftMs = (actualNs - expectedNs) / 1_000_000.0
        }
        beatsSinceStart++
        beatCount = beatsSinceStart
    }

    private fun tableFor(sound: Sound): ShortArray = when (sound) {
        Sound.REGULAR_BEAT -> regularBeat
        Sound.ACCENTED_BEAT -> accentedBeat
        Sound.EXERCISE_CUE -> exerciseCue
        Sound.SECTION_CUE -> sectionCue
    }

    /** Additive mix with clipping, so a cue over a beat never wraps around. */
    private fun mixInto(buffer: ShortArray, active: MutableList<ActiveSound>) {
        val iterator = active.iterator()
        while (iterator.hasNext()) {
            val sound = iterator.next()
            var i = sound.startFrame
            while (i < buffer.size && sound.position < sound.table.size) {
                val sum = buffer[i].toInt() + sound.table[sound.position].toInt()
                buffer[i] = sum.coerceIn(-32768, 32767).toShort()
                sound.position++
                i++
            }
            sound.startFrame = 0
            if (sound.position >= sound.table.size) iterator.remove()
        }
    }

    private class ActiveSound(val table: ShortArray, var startFrame: Int) {
        var position: Int = 0
    }

    // --- sound rendering --------------------------------------------------

    /** Short percussive click: sine with a steep exponential decay. */
    private fun renderClick(
        frequency: Double,
        seconds: Double,
        gain: Double
    ): ShortArray {
        val frames = (sampleRate * seconds).toInt()
        val out = ShortArray(frames)
        for (i in 0 until frames) {
            val t = i.toDouble() / sampleRate
            val envelope = exp(-t * 45.0)
            val sample = sin(2.0 * PI * frequency * t) * envelope * gain
            out[i] = (sample * Short.MAX_VALUE).toInt()
                .coerceIn(-32768, 32767).toShort()
        }
        return out
    }

    /**
     * Rising two-tone. Longer and melodic so it stays separable from the
     * percussive clicks while a guitar is playing.
     */
    private fun renderTwoTone(
        first: Double,
        second: Double,
        segmentSeconds: Double,
        gain: Double
    ): ShortArray {
        val segment = (sampleRate * segmentSeconds).toInt()
        val out = ShortArray(segment * 2)
        for (i in out.indices) {
            val inSecond = i >= segment
            val frequency = if (inSecond) second else first
            val local = if (inSecond) i - segment else i
            val t = local.toDouble() / sampleRate
            val envelope = shortFade(local, segment)
            val sample = sin(2.0 * PI * frequency * t) * envelope * gain
            out[i] = (sample * Short.MAX_VALUE).toInt()
                .coerceIn(-32768, 32767).toShort()
        }
        return out
    }

    /** Low double-tone with a gap: obviously not a click and not the cue above. */
    private fun renderDoubleTone(
        frequency: Double,
        toneSeconds: Double,
        gapSeconds: Double,
        gain: Double
    ): ShortArray {
        val tone = (sampleRate * toneSeconds).toInt()
        val gap = (sampleRate * gapSeconds).toInt()
        val out = ShortArray(tone * 2 + gap)
        for (pass in 0 until 2) {
            val base = if (pass == 0) 0 else tone + gap
            for (i in 0 until tone) {
                val t = i.toDouble() / sampleRate
                val envelope = shortFade(i, tone)
                val sample = sin(2.0 * PI * frequency * t) * envelope * gain
                out[base + i] = (sample * Short.MAX_VALUE).toInt()
                    .coerceIn(-32768, 32767).toShort()
            }
        }
        return out
    }

    /** Linear fade in and out, avoiding the click a hard edge would produce. */
    private fun shortFade(index: Int, total: Int): Double {
        val fade = (total * 0.08).toInt().coerceAtLeast(1)
        return when {
            index < fade -> index.toDouble() / fade
            index > total - fade -> (total - index).toDouble() / fade
            else -> 1.0
        }
    }
}
