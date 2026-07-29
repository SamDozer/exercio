package io.github.samdozer.audio_spike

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
 * SPIKE ONLY. Keeps the process foregrounded so audio survives screen lock and
 * backgrounding.
 *
 * The service does not own timing or state — [AudioEngine] does. This exists
 * purely to hold the process alive and to satisfy Android's requirement that
 * background audio run inside a foreground service.
 */
class MetronomeService : Service() {

    companion object {
        const val ACTION_START = "io.github.samdozer.audio_spike.START"
        const val ACTION_STOP = "io.github.samdozer.audio_spike.STOP"
        private const val CHANNEL_ID = "audio_spike_metronome"
        private const val NOTIFICATION_ID = 4201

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
            context.startService(
                Intent(context, MetronomeService::class.java)
                    .setAction(ACTION_STOP)
            )
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                AudioEngine.stop()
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
                .setContentTitle("Audio spike")
                .setContentText("Metronome running")
                .setSmallIcon(android.R.drawable.ic_media_play)
                .setOngoing(true)
                .addAction(
                    Notification.Action.Builder(
                        null,
                        "Stop",
                        stopIntent
                    ).build()
                )
                .build()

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
        AudioEngine.stop()
        super.onDestroy()
    }

    /**
     * Task-swipe behaviour is one of the things the device checklist measures.
     * Stopping here makes swiping the app away also stop the audio, which is
     * the least surprising behaviour for a spike.
     */
    override fun onTaskRemoved(rootIntent: Intent?) {
        AudioEngine.stop()
        stopSelf()
        super.onTaskRemoved(rootIntent)
    }
}
