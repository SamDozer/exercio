package io.github.samdozer.guitarpractice

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.util.Log
import io.github.samdozer.practice_audio_android.CueSounder
import io.github.samdozer.practice_audio_android.SoundSpec

/** [DeadlineLedger.Store] backed by preferences, so it survives the process. */
class PreferenceLedgerStore(context: Context) : DeadlineLedger.Store {

    private val prefs: SharedPreferences = context.applicationContext
        .getSharedPreferences("practice_deadlines", Context.MODE_PRIVATE)

    override fun read(): Set<String> =
        prefs.getStringSet(KEY_DELIVERED, emptySet())?.toSet() ?: emptySet()

    override fun write(ids: Set<String>) {
        prefs.edit().putStringSet(KEY_DELIVERED, ids).apply()
    }

    override fun readToken(): String? = prefs.getString(KEY_TOKEN, null)

    override fun writeToken(token: String?) {
        prefs.edit().apply {
            if (token == null) remove(KEY_TOKEN) else putString(KEY_TOKEN, token)
        }.apply()
    }

    private companion object {
        const val KEY_DELIVERED = "delivered"
        const val KEY_TOKEN = "session_token"
    }
}

/**
 * Arms and cancels practice deadlines through `AlarmManager`.
 *
 * Deliberately separate from the metronome's foreground service: a target cue
 * must sound with the metronome silent, so the two share no lifetime.
 *
 * Every decision worth getting wrong lives in [DeadlinePlanner]; this is the
 * thin Android shell around it.
 */
class PracticeDeadlines(private val context: Context) {

    private val alarms: AlarmManager? =
        context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager

    private val ledger = DeadlineLedger(PreferenceLedgerStore(context))

    /** Ids this process armed, so [cancelAll] can reach every one of them. */
    private val armed = mutableSetOf<String>()

    fun capability(): DeadlineCapability {
        if (alarms == null) return DeadlineCapability.UNSUPPORTED
        return DeadlinePlanner.capability(Build.VERSION.SDK_INT, canScheduleExact())
    }

    /**
     * Arms one deadline, replacing any previous alarm with the same id.
     *
     * Returns whether an alarm is now armed. False is a degradation, not a
     * failure: the foreground reducer still delivers the cue on its own tick.
     */
    fun schedule(payload: Map<*, *>?): Map<String, Any?> {
        val request = DeadlinePlanner.parse(payload)
        val manager = alarms
        if (request == null || manager == null) {
            return result(false, capability())
        }

        ledger.noteSession(request.sessionToken)

        val mode = DeadlinePlanner.mode(Build.VERSION.SDK_INT, canScheduleExact())
        val intent = pendingIntent(request, PendingIntent.FLAG_UPDATE_CURRENT)

        return try {
            when (mode) {
                // ELAPSED_REALTIME_WAKEUP counts the same clock the reducers
                // use — it includes device suspend — and wakes the device to
                // deliver. Converting to wall time would break both.
                AlarmMode.EXACT_WHILE_IDLE -> manager.setExactAndAllowWhileIdle(
                    AlarmManager.ELAPSED_REALTIME_WAKEUP,
                    request.triggerAtElapsedMs,
                    intent
                )
                AlarmMode.INEXACT_WHILE_IDLE -> manager.setAndAllowWhileIdle(
                    AlarmManager.ELAPSED_REALTIME_WAKEUP,
                    request.triggerAtElapsedMs,
                    intent
                )
            }
            armed.add(request.id)
            result(true, capability())
        } catch (error: SecurityException) {
            // Access revoked between the check and the call. Practice carries
            // on; only background precision is lost.
            Log.w(TAG, "Exact alarm refused for ${request.id}", error)
            result(false, DeadlineCapability.NEEDS_PERMISSION)
        } catch (error: Throwable) {
            Log.w(TAG, "Could not schedule ${request.id}", error)
            result(false, capability())
        }
    }

    fun cancel(deadlineId: String?) {
        if (deadlineId.isNullOrBlank()) return
        val manager = alarms ?: return

        // A no-create lookup: if nothing is armed there is nothing to cancel,
        // and this must not mint a new PendingIntent to find that out.
        val existing = PendingIntent.getBroadcast(
            context,
            DeadlinePlanner.requestCodeFor(deadlineId),
            Intent(context, PracticeDeadlineReceiver::class.java)
                .setAction(ACTION_DEADLINE)
                .setData(Uri.parse("practice-deadline://$deadlineId")),
            PendingIntent.FLAG_NO_CREATE or PendingIntent.FLAG_IMMUTABLE
        )

        if (existing != null) {
            manager.cancel(existing)
            existing.cancel()
        }
        armed.remove(deadlineId)
    }

    /** Drops every alarm this app armed and forgets the session entirely. */
    fun cancelAll() {
        for (id in armed.toList()) cancel(id)
        armed.clear()
        ledger.endSession()
    }

    fun takeDelivered(): List<String> = ledger.takeDelivered().toList()

    /**
     * Opens the system "Alarms & reminders" screen.
     *
     * Only ever reached from an explicit tap in settings — never at launch,
     * and never repeated after a refusal.
     */
    fun openSystemSettings() {
        if (Build.VERSION.SDK_INT < 31) return
        try {
            context.startActivity(
                Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
                    .setData(Uri.parse("package:${context.packageName}"))
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
        } catch (error: Throwable) {
            Log.w(TAG, "No alarms & reminders screen on this device", error)
        }
    }

    private fun canScheduleExact(): Boolean {
        val manager = alarms ?: return false
        if (Build.VERSION.SDK_INT < 31) return true
        return try {
            manager.canScheduleExactAlarms()
        } catch (error: Throwable) {
            false
        }
    }

    private fun pendingIntent(request: DeadlineRequest, flags: Int): PendingIntent {
        val intent = Intent(context, PracticeDeadlineReceiver::class.java)
            .setAction(ACTION_DEADLINE)
            // Distinct data per deadline: without it, two deadlines would
            // compare equal as intents and the second would replace the first.
            .setData(Uri.parse("practice-deadline://${request.id}"))
            .putExtra(EXTRA_ID, request.id)
            .putExtra(EXTRA_TYPE, request.type)
            .putExtra(EXTRA_CUE, request.cue)
            .putExtra(EXTRA_TOKEN, request.sessionToken)
            .putExtra(EXTRA_SOUND, HashMap(request.sound.toStringKeyed()))

        return PendingIntent.getBroadcast(
            context,
            DeadlinePlanner.requestCodeFor(request.id),
            intent,
            flags or PendingIntent.FLAG_IMMUTABLE
        )
    }

    private fun result(scheduled: Boolean, capability: DeadlineCapability) =
        mapOf("scheduled" to scheduled, "capability" to capability.wire)

    companion object {
        const val TAG = "PracticeDeadlines"
        const val ACTION_DEADLINE = "io.github.samdozer.guitarpractice.DEADLINE"
        const val EXTRA_ID = "id"
        const val EXTRA_TYPE = "type"
        const val EXTRA_CUE = "cue"
        const val EXTRA_TOKEN = "sessionToken"
        const val EXTRA_SOUND = "sound"
    }
}

/** Only string-keyed entries survive; anything else was never valid wire. */
private fun Map<*, *>.toStringKeyed(): Map<String, java.io.Serializable?> =
    entries.mapNotNull { (key, value) ->
        val name = key as? String ?: return@mapNotNull null
        name to (value as? java.io.Serializable)
    }.toMap()

/**
 * Sounds one deadline.
 *
 * A broadcast receiver rather than an in-process listener, because the alarm
 * must fire after the Activity — and possibly the process — is gone.
 *
 * **It changes no practice state.** It does not advance a section, finish an
 * attempt, write history, or touch `SessionState`. When Flutter resumes, the
 * reducers re-derive all of that from monotonic time.
 */
class PracticeDeadlineReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != PracticeDeadlines.ACTION_DEADLINE) return

        val id = intent.getStringExtra(PracticeDeadlines.EXTRA_ID) ?: return
        val token = intent.getStringExtra(PracticeDeadlines.EXTRA_TOKEN)
        val ledger = DeadlineLedger(PreferenceLedgerStore(context))

        // An alarm from a session that has ended is discarded silently. This
        // is what stops a stale PendingIntent sounding into an unrelated day.
        if (!DeadlinePlanner.isCurrent(token, ledger.activeToken())) return

        @Suppress("DEPRECATION")
        val sound = intent.getSerializableExtra(PracticeDeadlines.EXTRA_SOUND)
            as? Map<*, *>

        // Recorded BEFORE playing: if playback fails, Dart must still know the
        // deadline was consumed, and a silent duplicate is better than a
        // double cue.
        ledger.recordDelivered(id)

        val cue = intent.getStringExtra(PracticeDeadlines.EXTRA_CUE)
            ?: "sectionTargetCue"

        try {
            // Brief work only. No service is started: playing a short cue does
            // not need one, and starting one here would couple the scheduler to
            // the metronome's lifetime.
            //
            // The role is passed through so a focus target and a section target
            // never share a cached buffer.
            CueSounder.play(context, cue, SoundSpec.fromWire(sound))
        } catch (error: Throwable) {
            Log.w(PracticeDeadlines.TAG, "Could not sound $id", error)
        }
    }
}
