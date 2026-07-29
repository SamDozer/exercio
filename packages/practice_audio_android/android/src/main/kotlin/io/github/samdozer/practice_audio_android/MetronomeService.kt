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

        private const val CHANNEL_ID = "practice_metronome"
        private const val NOTIFICATION_ID = 5101

        fun start(context: Context) {
            val intent = Intent(context, MetronomeService::class.java)
                .setAction(ACTION_START)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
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
            else -> promoteToForeground()
        }
        return START_STICKY
    }

    private fun promoteToForeground() {
        createChannel()

        val stopIntent = PendingIntent.getService(
            this,
            0,
            Intent(this, MetronomeService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val notification: Notification =
            Notification.Builder(this, CHANNEL_ID)
                .setContentTitle("Metronome")
                .setContentText("Playing")
                .setSmallIcon(android.R.drawable.ic_media_play)
                .setOngoing(true)
                .addAction(
                    Notification.Action.Builder(null, "Stop", stopIntent).build()
                )
                .build()

        // The notification is required regardless of POST_NOTIFICATIONS: from
        // API 33 that permission controls VISIBILITY only. Audio must never be
        // gated on it, so nothing here checks whether it was granted.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    private fun createChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = getSystemService(NotificationManager::class.java)
        if (manager.getNotificationChannel(CHANNEL_ID) != null) return
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                "Metronome",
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
