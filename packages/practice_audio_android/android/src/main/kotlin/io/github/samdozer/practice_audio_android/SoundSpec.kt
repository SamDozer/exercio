package io.github.samdozer.practice_audio_android

import kotlin.math.PI
import kotlin.math.exp
import kotlin.math.sin

/**
 * A sound described by the Dart side, decoded from its wire form.
 *
 * The engine knows nothing about themes. It receives resolved configuration and
 * renders it — there is deliberately no theme id here and no branch on one.
 */
sealed class SoundSpec {

    /** Renders the sound to mono PCM16 at [sampleRate]. */
    abstract fun render(sampleRate: Int): ShortArray

    companion object {
        /**
         * Decodes a wire map. Returns null for anything unrecognised or
         * malformed so the caller can fall back rather than crash.
         */
        @Suppress("UNCHECKED_CAST")
        fun fromWire(wire: Map<*, *>?): SoundSpec? {
            if (wire == null) return null
            return when (wire["type"] as? String) {
                "synth" -> Synth.fromWire(wire)
                "asset" -> Asset.fromWire(wire)
                else -> null
            }
        }
    }

    /**
     * A bundled audio file.
     *
     * Decoding is accepted so the contract is complete, but rendering is not
     * implemented yet: no theme currently ships audio files, and every shipped
     * sound is a [Synth]. Returning silence rather than throwing keeps a future
     * asset-based theme from killing the engine.
     */
    data class Asset(val assetPath: String) : SoundSpec() {
        override fun render(sampleRate: Int): ShortArray = ShortArray(0)

        companion object {
            fun fromWire(wire: Map<*, *>): Asset? {
                val path = wire["assetPath"] as? String ?: return null
                return if (path.isBlank()) null else Asset(path)
            }
        }
    }

    /** A tone synthesised at render time. */
    data class Synth(
        val frequencyHz: Double,
        val durationMs: Int,
        val secondFrequencyHz: Double? = null,
        val gapMs: Int = 0,
        val gain: Double = 0.8,
        val decay: Double = 45.0,
        val character: String = "percussive"
    ) : SoundSpec() {

        override fun render(sampleRate: Int): ShortArray {
            val firstFrames = (sampleRate * durationMs / 1000.0).toInt()
            val second = secondFrequencyHz
            if (second == null) {
                return renderSegment(sampleRate, frequencyHz, firstFrames)
            }

            val gapFrames = (sampleRate * gapMs / 1000.0).toInt()
            val out = ShortArray(firstFrames * 2 + gapFrames)
            val a = renderSegment(sampleRate, frequencyHz, firstFrames)
            val b = renderSegment(sampleRate, second, firstFrames)
            a.copyInto(out, 0)
            b.copyInto(out, firstFrames + gapFrames)
            return out
        }

        private fun renderSegment(
            sampleRate: Int,
            frequency: Double,
            frames: Int
        ): ShortArray {
            if (frames <= 0) return ShortArray(0)
            val out = ShortArray(frames)
            // Sustained characters fade rather than decay, so a cue reads as a
            // tone while a click reads as a transient.
            val sustained = character == "soft" || character == "warm"
            val fade = (frames * 0.08).toInt().coerceAtLeast(1)

            for (i in 0 until frames) {
                val t = i.toDouble() / sampleRate
                val envelope = if (sustained) {
                    when {
                        i < fade -> i.toDouble() / fade
                        i > frames - fade -> (frames - i).toDouble() / fade
                        else -> 1.0
                    }
                } else {
                    exp(-t * decay)
                }
                val wave = when (character) {
                    // Square-ish for retro digital, sine for everything else.
                    "digital" -> if (sin(2.0 * PI * frequency * t) >= 0) 0.7 else -0.7
                    "metallic" -> sin(2.0 * PI * frequency * t) * 0.8 +
                        sin(2.0 * PI * frequency * 2.76 * t) * 0.2
                    else -> sin(2.0 * PI * frequency * t)
                }
                val sample = wave * envelope * gain
                out[i] = (sample * Short.MAX_VALUE).toInt()
                    .coerceIn(-32768, 32767).toShort()
            }
            return out
        }

        companion object {
            fun fromWire(wire: Map<*, *>): Synth? {
                val frequency = (wire["frequencyHz"] as? Number)?.toDouble()
                    ?: return null
                val duration = (wire["durationMs"] as? Number)?.toInt()
                    ?: return null
                if (frequency <= 0 || frequency >= 20000 || duration <= 0) {
                    return null
                }
                val gain = (wire["gain"] as? Number)?.toDouble() ?: 0.8
                if (gain <= 0) return null

                return Synth(
                    frequencyHz = frequency,
                    durationMs = duration,
                    secondFrequencyHz =
                        (wire["secondFrequencyHz"] as? Number)?.toDouble(),
                    gapMs = ((wire["gapMs"] as? Number)?.toInt() ?: 0)
                        .coerceAtLeast(0),
                    gain = gain,
                    decay = (wire["decay"] as? Number)?.toDouble() ?: 45.0,
                    character = wire["character"] as? String ?: "percussive"
                )
            }
        }
    }
}
