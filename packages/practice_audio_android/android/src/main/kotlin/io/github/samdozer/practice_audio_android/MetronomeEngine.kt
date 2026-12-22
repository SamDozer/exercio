package io.github.samdozer.practice_audio_android

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioTrack
import android.os.Build
import java.util.concurrent.ConcurrentLinkedQueue
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger
import java.util.concurrent.atomic.AtomicReference
import kotlin.math.roundToInt

/**
 * Sample-scheduled metronome with mixed-in practice cues.
 *
 * One AudioTrack, one writer thread, one continuously increasing frame
 * position. Beats are placed at computed frame offsets, so tempo is defined by
 * the sample clock rather than by any Dart or UI timer.
 *
 * The engine knows nothing about themes: it receives resolved [SoundSpec]
 * configuration. There is no theme id here and no branch on one.
 *
 * Provisional: AudioTrack is isolated behind `practice_audio_api` so it can be
 * replaced after physical validation without touching callers.
 *
 * ## Interruptions
 *
 * There is deliberately **no audio focus handling** in the MVP. A metronome is
 * a tool, not media: pausing it because a notification chimed would interrupt
 * practice, and ducking a click track makes it useless. So the engine neither
 * requests focus nor listens for focus changes.
 *
 * The exact behaviour, so it is a decision rather than an oversight:
 *
 * - **Incoming call / another app takes focus** — the metronome keeps
 *   playing. The system may duck or mute it at the mixer; nothing here reacts.
 *   When the interruption ends, the beat is still where it was.
 * - **Headphones unplugged, Bluetooth connected or dropped** — playback
 *   follows the new route. `ACTION_AUDIO_BECOMING_NOISY` is not handled, so
 *   the click continues on the speaker rather than pausing.
 * - **The track dies** — a mediaserver restart, a route change, or a platform
 *   restriction can make [AudioTrack.write] return a negative error. The
 *   render loop then clears `running` and releases the track, so the engine
 *   reports itself stopped and the next [start] builds a fresh one. This is
 *   the recovery that matters: leaving `running` set would make every later
 *   start take the reconfigure path against a dead track, and the metronome
 *   could never be recovered without killing the app.
 * - **Backgrounding** — playback continues inside [MetronomeService]. If the
 *   service could not start, [foregroundService] is false and Android 17 may
 *   silence the stream once the app is no longer visible.
 */
object MetronomeEngine {

    private const val DEFAULT_SAMPLE_RATE = 48_000

    @Volatile private var sampleRate = DEFAULT_SAMPLE_RATE
    private var sampleRateKnown = false
    @Volatile private var bufferFrames = 0

    private val running = AtomicBoolean(false)
    private val bpm = AtomicInteger(120)

    /**
     * Accent placement comes ENTIRELY from this pattern.
     *
     * The engine never computes accents from a bar length — that would
     * hard-code 4/4 and make [1,0,1,0,0] impossible without an engine change.
     */
    private val accentPattern = AtomicReference(intArrayOf(1, 0, 0, 0))

    private val regularBeat = AtomicReference<ShortArray>(ShortArray(0))
    private val accentedBeat = AtomicReference<ShortArray>(ShortArray(0))

    /** Cues requested from Dart, mixed into the next buffer. */
    private val pendingCues = ConcurrentLinkedQueue<ShortArray>()

    /** Rendered cue sounds, by [io.flutter] cue name. */
    private val cueCache = HashMap<String, ShortArray>()

    /**
     * The track the engine currently owns.
     *
     * Each writer runs only while this is still ITS track. The `running` flag
     * alone is not enough: switched off and on again quickly, an old writer
     * would see it true once more and carry on beside the new one.
     */
    @Volatile private var track: AudioTrack? = null
    private var writer: Thread? = null

    /** Guards [releaseTrack] so a track is never released twice. */
    private val releaseLock = Any()
    private val released = HashSet<AudioTrack>()

    @Volatile private var beatCount: Long = 0
    @Volatile private var underrunCount: Int = 0

    /**
     * The last negative return from [AudioTrack.write], or 0.
     *
     * Reported through [status] so a silent metronome can be diagnosed as a
     * dead track rather than guessed at. `ERROR_DEAD_OBJECT` is -6.
     */
    @Volatile private var writeError: Int = 0

    /**
     * Whether the last start also got a foreground service.
     *
     * Diagnostic only. False means playback is alive but loses the right to
     * continue once the app is backgrounded on Android 17.
     */
    @Volatile var foregroundService: Boolean = false

    val isRunning: Boolean get() = running.get()

    fun status(): Map<String, Any> = mapOf(
        "isRunning" to running.get(),
        "bpm" to bpm.get(),
        "beatCount" to beatCount.toInt(),
        "sampleRate" to if (running.get()) sampleRate else 0,
        "bufferFrames" to if (running.get()) bufferFrames else 0,
        "underrunCount" to underrunCount,
        "writeError" to writeError,
        "foregroundService" to foregroundService
    )

    private fun framesPerBeat(currentBpm: Int): Int =
        (sampleRate.toDouble() * 60.0 / currentBpm.toDouble()).roundToInt()
            .coerceAtLeast(1)

    /**
     * Starts, or reconfigures a running engine.
     *
     * Reconfiguring never creates a second engine and never resets beat phase:
     * it swaps the sounds and pattern on the running stream.
     */
    @Synchronized
    fun start(
        context: Context,
        startBpm: Int,
        pattern: IntArray,
        regular: SoundSpec,
        accented: SoundSpec
    ) {
        outputRate(context)

        bpm.set(startBpm.coerceIn(20, 400))
        if (pattern.isNotEmpty()) accentPattern.set(pattern)
        regularBeat.set(regular.render(sampleRate))
        accentedBeat.set(accented.render(sampleRate))

        // Already running: the new configuration applies to the live stream.
        if (running.get()) return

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
        underrunCount = 0
        writeError = 0
        pendingCues.clear()

        // Running is claimed only once the track is actually playing. Setting
        // it first would leave the engine believing it was live after a failed
        // play(), and every later start would then take the reconfigure path.
        try {
            audioTrack.play()
        } catch (error: Throwable) {
            track = null
            runCatching { audioTrack.release() }
            throw error
        }

        running.set(true)
        writer = Thread({ renderLoop(audioTrack) }, "practice-audio-writer")
            .also {
                it.priority = Thread.MAX_PRIORITY
                it.start()
            }
    }

    /**
     * Idempotent, and **never blocks the caller**.
     *
     * This runs on the platform thread from a MethodChannel handler, so it must
     * not wait on the writer. Previously it joined for up to 500 ms while the
     * writer sat inside a blocking `AudioTrack.write`, stalling the Android
     * main thread and freezing the UI on every stop and on End Session.
     *
     * Instead: clear the running flag, pause the track so the in-flight write
     * returns promptly, and let the writer thread release everything as it
     * exits. Ownership of the track moves to the writer at that moment.
     */
    @Synchronized
    fun stop() {
        if (!running.getAndSet(false)) return

        // Pausing unblocks the writer's pending write and drops the queued
        // audio rather than draining it, so a stop is immediate rather than
        // playing out a tail.
        runCatching { track?.pause() }
        runCatching { track?.flush() }

        // The writer owns teardown now; nothing here waits for it.
        writer?.interrupt()
        writer = null
        track = null
        pendingCues.clear()
    }

    /**
     * Releases a track from the writer thread once its loop has exited.
     *
     * Idempotent, and the only place a track is released, so a stop racing a
     * natural loop exit cannot double-release.
     */
    private fun releaseTrack(audioTrack: AudioTrack) {
        synchronized(releaseLock) {
            if (!released.add(audioTrack)) return
        }
        runCatching { audioTrack.pause() }
        runCatching { audioTrack.flush() }
        runCatching { audioTrack.stop() }
        runCatching { audioTrack.release() }
        synchronized(releaseLock) { released.remove(audioTrack) }
    }

    fun setBpm(newBpm: Int) {
        bpm.set(newBpm.coerceIn(20, 400))
    }

    fun setAccentPattern(pattern: IntArray) {
        if (pattern.isNotEmpty()) accentPattern.set(pattern)
    }

    /**
     * Queues a cue for the next buffer.
     *
     * Deliberately does nothing to the metronome: no stop, restart, flush,
     * resynchronise, or phase change. The cue is mixed into the same output.
     */
    fun playCue(name: String, spec: SoundSpec?): Boolean {
        // A stopped engine has no consumer for the queue. Accumulating here
        // made every foreground cue inaudible with the metronome off, and then
        // replayed the whole backlog at once when it next started.
        if (!running.get()) return false

        val rendered = renderFor(name, spec) ?: return false
        pendingCues.add(rendered)
        return true
    }

    /**
     * Rendered samples for a cue, cached by identity.
     *
     * [name] must identify the sound, not merely the occasion — two roles that
     * share a cache key would make a focus target sound like a section target.
     */
    @Synchronized
    fun renderFor(name: String, spec: SoundSpec?): ShortArray? {
        cueCache[name]?.let { if (it.isNotEmpty()) return it }
        val rendered = spec?.render(sampleRate) ?: return null
        if (rendered.isEmpty()) return null
        cueCache[name] = rendered
        return rendered
    }

    fun preloadCue(name: String, spec: SoundSpec) {
        renderFor(name, spec)
    }

    @Synchronized
    fun clearCueCache() = cueCache.clear()

    /**
     * The device's own output rate, asked for once.
     *
     * Everything that renders or plays samples uses this one value. Cues used
     * to be rendered at the 48 kHz default and then played at the device rate,
     * which shifts their pitch on a 44.1 kHz phone.
     */
    @Synchronized
    fun outputRate(context: Context): Int {
        if (!sampleRateKnown) {
            sampleRate = queryNativeSampleRate(context)
            sampleRateKnown = true
        }
        return sampleRate
    }

    private fun queryNativeSampleRate(context: Context): Int {
        val manager =
            context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
                ?: return DEFAULT_SAMPLE_RATE
        return manager.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
            ?.toIntOrNull() ?: DEFAULT_SAMPLE_RATE
    }

    private fun renderLoop(audioTrack: AudioTrack) {
        val chunkFrames = (bufferFrames / 2).coerceAtLeast(256)
        val buffer = ShortArray(chunkFrames)

        // Frames until the next beat lands. Zero fires immediately.
        var framesToNextBeat = 0
        val active = ArrayList<ActiveSound>(8)

        while (running.get() && track === audioTrack) {
            java.util.Arrays.fill(buffer, 0)

            var offset = 0
            while (offset < chunkFrames) {
                if (framesToNextBeat <= 0) {
                    val currentBpm = bpm.get()
                    val pattern = accentPattern.get()

                    // Accent comes from the pattern, wrapping at its length.
                    val index = (beatCount % pattern.size).toInt()
                    val table = if (pattern[index] == 1) {
                        accentedBeat.get()
                    } else {
                        regularBeat.get()
                    }
                    if (table.isNotEmpty()) {
                        active.add(ActiveSound(table, offset))
                    }

                    beatCount++
                    // Read tempo at the beat boundary, so a BPM change takes
                    // effect cleanly without shifting the current beat.
                    framesToNextBeat = framesPerBeat(currentBpm)
                }
                val advance = minOf(framesToNextBeat, chunkFrames - offset)
                offset += advance
                framesToNextBeat -= advance
            }

            while (true) {
                val cue = pendingCues.poll() ?: break
                active.add(ActiveSound(cue, 0))
            }

            mixInto(buffer, active)

            val written = audioTrack.write(buffer, 0, buffer.size)
            if (written < 0) {
                // The track died under us: ERROR_DEAD_OBJECT after a mediaserver
                // restart, a route change, or Android 17 audio hardening
                // silencing a write. Leaving `running` set here was the bug —
                // start() would then take the "already running, reconfigure the
                // live stream" path forever and the metronome could never be
                // recovered without killing the app.
                //
                // Clearing it means the next start builds a fresh track.
                synchronized(this) {
                    // A newer track may already be playing. Its state is not
                    // this writer's to change.
                    if (track === audioTrack) {
                        writeError = written
                        running.set(false)
                    }
                }
                break
            }
            writeError = 0

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                underrunCount = audioTrack.underrunCount
            }
        }

        // The loop owns the track's end of life: stop() hands it over rather
        // than waiting, which is what keeps the platform thread free.
        releaseTrack(audioTrack)
        // Drop the engine's own references only if they still point at THIS
        // track — a stop that already handed over has cleared them, and a
        // restart may already have installed a newer one.
        synchronized(this) {
            if (track === audioTrack) {
                track = null
                writer = null
            }
        }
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
}
