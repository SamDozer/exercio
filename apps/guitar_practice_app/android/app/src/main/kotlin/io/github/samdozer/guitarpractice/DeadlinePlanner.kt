package io.github.samdozer.guitarpractice

/**
 * How an alarm should be handed to the system.
 *
 * EXACT_WHILE_IDLE fires at the moment asked for even in Doze. INEXACT_WHILE_IDLE
 * still fires while idle but the system may shift it — the honest degradation
 * when the user has not granted exact-alarm access.
 */
enum class AlarmMode { EXACT_WHILE_IDLE, INEXACT_WHILE_IDLE }

/** What the app reports back to Dart as its background-cue capability. */
enum class DeadlineCapability(val wire: String) {
    AVAILABLE("available"),
    NEEDS_PERMISSION("needsPermission"),
    UNSUPPORTED("unsupported")
}

/**
 * One scheduled deadline, decoded and validated.
 *
 * [sound] stays an opaque map: this class must not know how a sound is
 * rendered, only that it is carried to the receiver intact.
 */
data class DeadlineRequest(
    val id: String,
    val type: String,
    val triggerAtElapsedMs: Long,
    val cue: String,
    val sound: Map<*, *>,
    val sessionToken: String
)

/**
 * Every decision the scheduler makes that does not need the Android framework.
 *
 * Deliberately free of `android.*` imports so it can be unit-tested on the JVM.
 * The Android-touching part is a thin shell around this — the parts worth
 * getting wrong are all here.
 */
object DeadlinePlanner {

    /** The two deadline kinds practice has. Anything else is not scheduled. */
    val SUPPORTED_TYPES = setOf("sectionTarget", "exerciseTarget")

    /**
     * A stable request code for a deadline id.
     *
     * PendingIntent identity is what makes rescheduling *replace* rather than
     * duplicate, so this must be a pure function of the id and must not change
     * between calls or app runs. Kept non-negative because request codes are
     * compared as ints and a negative one reads as an error in logs.
     */
    fun requestCodeFor(deadlineId: String): Int = deadlineId.hashCode() and 0x7FFFFFFF

    /**
     * Decodes a payload from Dart.
     *
     * Returns null for anything malformed rather than throwing: a bad payload
     * must degrade background cues, never crash a practice session.
     */
    fun parse(payload: Map<*, *>?): DeadlineRequest? {
        if (payload == null) return null

        val id = (payload["id"] as? String)?.takeIf { it.isNotBlank() } ?: return null
        val type = payload["type"] as? String ?: return null
        if (type !in SUPPORTED_TYPES) return null

        val triggerAt = (payload["triggerAtElapsedMs"] as? Number)?.toLong() ?: return null
        if (triggerAt < 0) return null

        val cue = payload["cue"] as? String ?: return null
        val sound = payload["sound"] as? Map<*, *> ?: return null
        val token = (payload["sessionToken"] as? String)
            ?.takeIf { it.isNotBlank() } ?: return null

        return DeadlineRequest(
            id = id,
            type = type,
            triggerAtElapsedMs = triggerAt,
            cue = cue,
            sound = sound,
            sessionToken = token
        )
    }

    /**
     * Whether exact scheduling may be used.
     *
     * Before Android 12 exact alarms need no special access. From 12 onwards
     * SCHEDULE_EXACT_ALARM is a user-revocable special access, so the answer
     * must be asked of the system rather than assumed.
     */
    fun mode(sdkInt: Int, canScheduleExact: Boolean): AlarmMode =
        if (sdkInt < 31 || canScheduleExact) {
            AlarmMode.EXACT_WHILE_IDLE
        } else {
            AlarmMode.INEXACT_WHILE_IDLE
        }

    /**
     * What the settings screen shows.
     *
     * Inexact delivery is reported as [NEEDS_PERMISSION] rather than as working:
     * a target cue that arrives some minutes late is not the feature.
     */
    fun capability(sdkInt: Int, canScheduleExact: Boolean): DeadlineCapability =
        when (mode(sdkInt, canScheduleExact)) {
            AlarmMode.EXACT_WHILE_IDLE -> DeadlineCapability.AVAILABLE
            AlarmMode.INEXACT_WHILE_IDLE -> DeadlineCapability.NEEDS_PERMISSION
        }

    /**
     * Whether a fired alarm still belongs to the session that armed it.
     *
     * An alarm outliving its session — app updated, session ended, process
     * killed and restarted — must be discarded silently rather than sounding
     * into an unrelated moment.
     */
    fun isCurrent(payloadToken: String?, activeToken: String?): Boolean =
        payloadToken != null && activeToken != null && payloadToken == activeToken
}

/**
 * Remembers which deadlines native has already sounded.
 *
 * The set is drained by Dart: a background cue and a resuming Dart tick must
 * produce one audible cue, and this is the bookkeeping that decides it. Storage
 * is injected so the logic is testable without Android.
 */
class DeadlineLedger(private val store: Store) {

    /** Somewhere durable enough to survive the process the alarm woke. */
    interface Store {
        fun read(): Set<String>
        fun write(ids: Set<String>)
        fun readToken(): String?
        fun writeToken(token: String?)
    }

    fun recordDelivered(deadlineId: String) {
        store.write(store.read() + deadlineId)
    }

    /** Returns what native has sounded and forgets it in one step. */
    fun takeDelivered(): Set<String> {
        val delivered = store.read()
        if (delivered.isNotEmpty()) store.write(emptySet())
        return delivered
    }

    fun activeToken(): String? = store.readToken()

    /**
     * Adopts the session a deadline belongs to.
     *
     * Only a *change* of session clears the delivered set — a cue from a
     * previous session must never suppress the first cue of the next one, but
     * scheduling within one session must not lose what has already sounded.
     */
    fun noteSession(token: String) {
        if (store.readToken() == token) return
        store.writeToken(token)
        store.write(emptySet())
    }

    fun endSession() {
        store.writeToken(null)
        store.write(emptySet())
    }
}
