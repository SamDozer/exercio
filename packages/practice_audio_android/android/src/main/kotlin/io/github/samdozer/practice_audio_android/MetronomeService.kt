package io.github.samdozer.practice_audio_android

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.util.Log

/**
 * Keeps the process foregrounded so the metronome survives screen lock and
 * backgrounding.
 *
 * The service holds no timing and no state — [MetronomeEngine] owns both. Its
 * single responsibility is keeping the process alive and satisfying Android's
 * requirement that background audio run inside a foreground service.
 *
 * Deliberately separate from any deadline scheduling. Firing a cue while the
 * metronome is silent and the phone is locked is Stage 10's problem, and
 * conflating the two here would tie cue delivery to the metronome being on.
 */
class MetronomeService : Service() {

    companion object {
        const val ACTION_START = "io.github.samdozer.practice_audio.START"
        const val ACTION_STOP = "io.github.samdozer.practice_audio.STOP"

        private const val TAG = "MetronomeService"
        private const val CHANNEL_ID = "practice_metronome"
        private const val NOTIFICATION_ID = 5101

        /**
         * The notification's words, in the language chosen in the app. Android
         * would only know the phone's.
         */
        @Volatile
        var words: Map<String, String> = emptyMap()

        /**
         * Starts the service, reporting whether it actually started.
         *
         * From Android 12 a background start throws
         * `ForegroundServiceStartNotAllowedException`; from Android 14 a
         * mismatched type throws too. Neither should stop a visible app from
         * making a sound, so the caller gets a boolean rather than an
         * exception.
         */
        fun start(context: Context): Boolean {
            val intent = Intent(context, MetronomeService::class.java)
                .setAction(ACTION_START)
            return runCatching {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    context.startForegroundService(intent)
                } else {
                    context.startService(intent)
                }
            }.onFailure {
                Log.w(TAG, "Foreground service refused; playback stays in-app", it)
            }.isSuccess
        }

        fun stop(context: Context) {
            runCatching {
                context.startService(
                    Intent(context, MetronomeService::class.java)
                        .setAction(ACTION_STOP)
                )
            }
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                MetronomeEngine.stop()
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
            else -> if (!promoteToForeground()) {
                // Could not become a foreground service. Stopping immediately
                // is required: a service started with startForegroundService()
                // that never calls startForeground() is killed with an ANR.
                // The metronome itself is unaffected — it just loses the right
                // to keep sounding once the app is backgrounded.
                stopSelf()
                return START_NOT_STICKY
            }
        }
        // Not sticky: a restarted service has no engine behind it, and would
        // only show "Playing" over silence.
        return START_NOT_STICKY
    }

    private fun promoteToForeground(): Boolean {
        createChannel()

        val stopIntent = PendingIntent.getService(
            this,
            0,
            Intent(this, MetronomeService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val openIntent = packageManager.getLaunchIntentForPackage(packageName)?.let {
            PendingIntent.getActivity(this, 1, it, PendingIntent.FLAG_IMMUTABLE)
        }

        // The channel constructor only exists from API 26. Calling it on
        // Android 7 crashed the app the moment the metronome was switched on.
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }

        val notification: Notification =
            builder
                .setContentIntent(openIntent)
                .setContentTitle(words["title"] ?: "Metronome")
                .setContentText(words["playing"] ?: "Playing")
                .setSmallIcon(android.R.drawable.ic_media_play)
                .setOngoing(true)
                .addAction(
                    Notification.Action.Builder(
                        null,
                        words["stop"] ?: "Stop",
                        stopIntent
                    ).build()
                )
                .build()

        // The notification is required regardless of POST_NOTIFICATIONS: from
        // API 33 that permission controls VISIBILITY only. Audio must never be
        // gated on it, so nothing here checks whether it was granted.
        return runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                startForeground(
                    NOTIFICATION_ID,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK
                )
            } else {
                startForeground(NOTIFICATION_ID, notification)
            }
        }.onFailure {
            // API 31+ ForegroundServiceStartNotAllowedException, API 34+
            // type/permission exceptions. None of them may crash the app.
            Log.w(TAG, "Could not promote to foreground", it)
        }.isSuccess
    }

    /** Idempotent, and safe to call on every start. */
    private fun createChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = getSystemService(NotificationManager::class.java) ?: return
        // Creating it again only updates its name, which may be in a new language.
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                words["title"] ?: "Metronome",
                NotificationManager.IMPORTANCE_LOW
            ).apply { setShowBadge(false) }
        )
    }

    override fun onDestroy() {
        MetronomeEngine.stop()
        super.onDestroy()
    }

    /**
     * Swiping the app away stops playback.
     *
     * PENDING physical validation — the behaviour is defined here but has not
     * been observed on the reference device.
     */
    override fun onTaskRemoved(rootIntent: Intent?) {
        MetronomeEngine.stop()
        stopSelf()
        super.onTaskRemoved(rootIntent)
    }
}
