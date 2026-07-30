package io.github.samdozer.guitarpractice

import io.github.samdozer.practice_audio_android.CueSounder
import io.github.samdozer.practice_audio_android.SoundSpec
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * Cue identity and sound decoding, tested without a device.
 *
 * These prove the mapping and the cache keys. They prove nothing about whether
 * a speaker makes a noise — that remains pending physical validation.
 */
class CueIdentityTest {

    private val sectionSound = SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120)
    private val focusSound = SoundSpec.Synth(frequencyHz = 990.0, durationMs = 200)

    @Test
    fun `the two target roles never share a cache key`() {
        // The bug this replaces: both were cached under the constant "deadline",
        // so after the first background cue a focus target played the section
        // target's samples.
        assertNotEquals(
            CueSounder.cacheKey("sectionTargetCue", sectionSound),
            CueSounder.cacheKey("exerciseTargetCue", focusSound)
        )
    }

    @Test
    fun `the same role with different sounds gets different keys`() {
        assertNotEquals(
            CueSounder.cacheKey("sectionTargetCue", sectionSound),
            CueSounder.cacheKey("sectionTargetCue", focusSound)
        )
    }

    @Test
    fun `the same role and sound gets one stable key`() {
        val first = CueSounder.cacheKey("sectionTargetCue", sectionSound)
        val second = CueSounder.cacheKey(
            "sectionTargetCue",
            SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120)
        )

        // Caching depends on this: an identical sound must reuse its PCM.
        assertEquals(first, second)
    }

    @Test
    fun `a key includes the role even when the sound is unrenderable`() {
        val section = CueSounder.cacheKey("sectionTargetCue", null)
        val focus = CueSounder.cacheKey("exerciseTargetCue", null)

        assertNotEquals(section, focus)
    }

    @Test
    fun `a fingerprint reflects every part of the configuration`() {
        val base = SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120)
        val variants = listOf(
            SoundSpec.Synth(frequencyHz = 661.0, durationMs = 120),
            SoundSpec.Synth(frequencyHz = 660.0, durationMs = 121),
            SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120, gain = 0.5),
            SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120, decay = 20.0),
            SoundSpec.Synth(frequencyHz = 660.0, durationMs = 120, gapMs = 40),
            SoundSpec.Synth(
                frequencyHz = 660.0,
                durationMs = 120,
                secondFrequencyHz = 880.0
            ),
            SoundSpec.Synth(
                frequencyHz = 660.0,
                durationMs = 120,
                character = "digital"
            )
        )

        for (variant in variants) {
            assertNotEquals(
                "changing one field must change the fingerprint",
                base.fingerprint(),
                variant.fingerprint()
            )
        }
    }

    @Test
    fun `the fallback cue is audible rather than silent`() {
        val fallback = CueSounder.fallback()
        val rendered = fallback.render(48_000)

        // A cue the user cannot hear is a cue that did not happen.
        assertTrue("renders samples", rendered.isNotEmpty())
        assertTrue("some sample is non-zero", rendered.any { it.toInt() != 0 })
    }

    @Test
    fun `a synth sound renders non-silent audio`() {
        val rendered = sectionSound.render(48_000)

        assertTrue(rendered.isNotEmpty())
        val peak = rendered.maxOf { kotlin.math.abs(it.toInt()) }
        // Amplitude the speaker can actually reproduce, not a whisper.
        assertTrue("peak amplitude $peak is audible", peak > 1000)
    }

    @Test
    fun `an asset sound stays unsupported rather than rendering silence`() {
        val decoded = SoundSpec.fromWire(
            mapOf("type" to "asset", "path" to "assets/click.wav")
        )

        // Returning null makes the caller fall back to something audible.
        assertNull(decoded)
    }

    @Test
    fun `malformed sounds decode to null rather than throwing`() {
        assertNull(SoundSpec.fromWire(null))
        assertNull(SoundSpec.fromWire(mapOf("type" to "synth")))
        assertNull(
            SoundSpec.fromWire(
                mapOf("type" to "synth", "frequencyHz" to 0.0, "durationMs" to 100)
            )
        )
        assertNull(
            SoundSpec.fromWire(
                mapOf(
                    "type" to "synth",
                    "frequencyHz" to 440.0,
                    "durationMs" to 0
                )
            )
        )
        assertNull(
            SoundSpec.fromWire(
                mapOf(
                    "type" to "synth",
                    "frequencyHz" to 440.0,
                    "durationMs" to 100,
                    "gain" to 0.0
                )
            )
        )
    }

    @Test
    fun `a well formed synth wire decodes with its values intact`() {
        val decoded = SoundSpec.fromWire(
            mapOf(
                "type" to "synth",
                "frequencyHz" to 880.0,
                "durationMs" to 150,
                "gain" to 0.6,
                "character" to "metallic"
            )
        ) as SoundSpec.Synth

        assertEquals(880.0, decoded.frequencyHz, 0.001)
        assertEquals(150, decoded.durationMs)
        assertEquals(0.6, decoded.gain, 0.001)
        assertEquals("metallic", decoded.character)
    }
}
