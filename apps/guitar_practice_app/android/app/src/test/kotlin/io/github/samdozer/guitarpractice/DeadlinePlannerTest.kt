package io.github.samdozer.guitarpractice

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * The scheduling decisions, tested without a device.
 *
 * These prove the logic, not the delivery. Doze behaviour, screen-lock wake-up
 * and OEM battery policies cannot be established from the JVM and remain
 * pending physical validation.
 */
class DeadlinePlannerTest {

    private fun payload(
        id: String = "section:abc",
        type: String = "sectionTarget",
        triggerAt: Any? = 600_000L,
        cue: String = "sectionTargetCue",
        sound: Any? = mapOf("type" to "synth", "frequencyHz" to 880.0),
        token: String? = "session-1"
    ): Map<String, Any?> = buildMap {
        put("id", id)
        put("type", type)
        put("triggerAtElapsedMs", triggerAt)
        put("cue", cue)
        put("sound", sound)
        put("sessionToken", token)
    }

    // --- request codes -------------------------------------------------------

    @Test
    fun `a deadline id maps to a stable request code`() {
        val first = DeadlinePlanner.requestCodeFor("section:abc")
        val second = DeadlinePlanner.requestCodeFor("section:abc")

        // PendingIntent identity is what makes rescheduling replace rather than
        // duplicate, so this must not vary between calls.
        assertEquals(first, second)
    }

    @Test
    fun `different deadlines get different request codes`() {
        assertNotEquals(
            DeadlinePlanner.requestCodeFor("section:abc"),
            DeadlinePlanner.requestCodeFor("focus:abc")
        )
        assertNotEquals(
            DeadlinePlanner.requestCodeFor("section:one"),
            DeadlinePlanner.requestCodeFor("section:two")
        )
    }

    @Test
    fun `request codes are never negative`() {
        // Ids whose hash is negative are common; a negative request code reads
        // as an error in logs and invites sign-handling bugs.
        for (id in listOf("section:zzz", "focus:9f2a", "section:été")) {
            assertTrue(id, DeadlinePlanner.requestCodeFor(id) >= 0)
        }
    }

    // --- payload parsing -----------------------------------------------------

    @Test
    fun `a well formed payload parses`() {
        val request = DeadlinePlanner.parse(payload())!!

        assertEquals("section:abc", request.id)
        assertEquals("sectionTarget", request.type)
        assertEquals(600_000L, request.triggerAtElapsedMs)
        assertEquals("session-1", request.sessionToken)
    }

    @Test
    fun `both practice deadline types are accepted`() {
        assertEquals(
            "exerciseTarget",
            DeadlinePlanner.parse(
                payload(id = "focus:1", type = "exerciseTarget")
            )!!.type
        )
        assertEquals(setOf("sectionTarget", "exerciseTarget"), DeadlinePlanner.SUPPORTED_TYPES)
    }

    @Test
    fun `an unknown deadline type is refused`() {
        // A BPM target, say. Refusing is how an unsupported kind stays silent
        // rather than sounding the wrong cue.
        assertNull(DeadlinePlanner.parse(payload(type = "bpmTarget")))
    }

    @Test
    fun `malformed payloads are refused rather than thrown`() {
        assertNull("null payload", DeadlinePlanner.parse(null))
        assertNull("blank id", DeadlinePlanner.parse(payload(id = "")))
        assertNull("missing trigger", DeadlinePlanner.parse(payload(triggerAt = null)))
        assertNull("trigger not a number", DeadlinePlanner.parse(payload(triggerAt = "soon")))
        assertNull("negative trigger", DeadlinePlanner.parse(payload(triggerAt = -1L)))
        assertNull("missing sound", DeadlinePlanner.parse(payload(sound = null)))
        assertNull("sound not a map", DeadlinePlanner.parse(payload(sound = "beep")))
        assertNull("missing token", DeadlinePlanner.parse(payload(token = null)))
        assertNull("blank token", DeadlinePlanner.parse(payload(token = " ")))
    }

    @Test
    fun `an int trigger time is accepted as well as a long`() {
        // Dart sends whatever the codec chose; both are valid milliseconds.
        assertEquals(5_000L, DeadlinePlanner.parse(payload(triggerAt = 5_000))!!.triggerAtElapsedMs)
    }

    @Test
    fun `the sound is carried through untouched`() {
        val sound = mapOf("type" to "synth", "frequencyHz" to 1320.0, "gain" to 0.5)
        val request = DeadlinePlanner.parse(payload(sound = sound))!!

        // The planner must not interpret sounds — that is the renderer's job.
        assertEquals(sound, request.sound)
    }

    // --- exact alarm capability ---------------------------------------------

    @Test
    fun `before Android 12 exact scheduling needs no special access`() {
        assertEquals(
            AlarmMode.EXACT_WHILE_IDLE,
            DeadlinePlanner.mode(sdkInt = 30, canScheduleExact = false)
        )
        assertEquals(
            DeadlineCapability.AVAILABLE,
            DeadlinePlanner.capability(sdkInt = 30, canScheduleExact = false)
        )
    }

    @Test
    fun `from Android 12 granted access allows exact scheduling`() {
        assertEquals(
            AlarmMode.EXACT_WHILE_IDLE,
            DeadlinePlanner.mode(sdkInt = 34, canScheduleExact = true)
        )
        assertEquals(
            DeadlineCapability.AVAILABLE,
            DeadlinePlanner.capability(sdkInt = 34, canScheduleExact = true)
        )
    }

    @Test
    fun `denied access degrades to inexact rather than to nothing`() {
        assertEquals(
            AlarmMode.INEXACT_WHILE_IDLE,
            DeadlinePlanner.mode(sdkInt = 34, canScheduleExact = false)
        )
        // Reported honestly: a cue some minutes late is not the feature, so the
        // user is told it needs permission rather than told it works.
        assertEquals(
            DeadlineCapability.NEEDS_PERMISSION,
            DeadlinePlanner.capability(sdkInt = 34, canScheduleExact = false)
        )
    }

    // --- stale sessions ------------------------------------------------------

    @Test
    fun `an alarm from the running session is current`() {
        assertTrue(DeadlinePlanner.isCurrent("session-1", "session-1"))
    }

    @Test
    fun `an alarm from an older session is not current`() {
        // A reboot, an app update, or simply a session that ended: the alarm
        // must be discarded rather than sounded into an unrelated moment.
        assertFalse(DeadlinePlanner.isCurrent("session-1", "session-2"))
        assertFalse("no session running", DeadlinePlanner.isCurrent("session-1", null))
        assertFalse("payload without a token", DeadlinePlanner.isCurrent(null, "session-1"))
        assertFalse("neither", DeadlinePlanner.isCurrent(null, null))
    }
}

/** In-memory [DeadlineLedger.Store], standing in for preferences. */
private class FakeStore : DeadlineLedger.Store {
    var delivered: Set<String> = emptySet()
    var token: String? = null

    override fun read() = delivered
    override fun write(ids: Set<String>) { delivered = ids }
    override fun readToken() = token
    override fun writeToken(token: String?) { this.token = token }
}

class DeadlineLedgerTest {

    @Test
    fun `a delivered deadline is reported once and then forgotten`() {
        val store = FakeStore()
        val ledger = DeadlineLedger(store)
        ledger.noteSession("session-1")

        ledger.recordDelivered("section:abc")

        assertEquals(setOf("section:abc"), ledger.takeDelivered())
        // Draining is what stops one background cue silencing every later one.
        assertEquals(emptySet<String>(), ledger.takeDelivered())
    }

    @Test
    fun `several deliveries accumulate`() {
        val ledger = DeadlineLedger(FakeStore())
        ledger.noteSession("session-1")

        ledger.recordDelivered("section:abc")
        ledger.recordDelivered("focus:def")

        assertEquals(setOf("section:abc", "focus:def"), ledger.takeDelivered())
    }

    @Test
    fun `scheduling again within a session keeps what already sounded`() {
        val ledger = DeadlineLedger(FakeStore())
        ledger.noteSession("session-1")
        ledger.recordDelivered("section:abc")

        ledger.noteSession("session-1")

        // Dart has not reconciled it yet; losing it here would produce a
        // duplicate cue on resume.
        assertEquals(setOf("section:abc"), ledger.takeDelivered())
    }

    @Test
    fun `a new session starts with a clean slate`() {
        val ledger = DeadlineLedger(FakeStore())
        ledger.noteSession("session-1")
        ledger.recordDelivered("section:abc")

        ledger.noteSession("session-2")

        // Otherwise a stale delivery would silence the new session's first cue.
        assertEquals(emptySet<String>(), ledger.takeDelivered())
        assertEquals("session-2", ledger.activeToken())
    }

    @Test
    fun `ending a session leaves nothing behind`() {
        val store = FakeStore()
        val ledger = DeadlineLedger(store)
        ledger.noteSession("session-1")
        ledger.recordDelivered("section:abc")

        ledger.endSession()

        assertNull(ledger.activeToken())
        assertEquals(emptySet<String>(), ledger.takeDelivered())
    }

    @Test
    fun `an alarm arriving after the session ended is not current`() {
        val ledger = DeadlineLedger(FakeStore())
        ledger.noteSession("session-1")
        ledger.endSession()

        assertFalse(DeadlinePlanner.isCurrent("session-1", ledger.activeToken()))
    }
}
