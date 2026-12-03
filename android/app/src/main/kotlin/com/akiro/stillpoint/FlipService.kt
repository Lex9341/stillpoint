package com.akiro.stillpoint

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import kotlin.math.sqrt

/**
 * Flip mode while the screen is off or the app is in the background.
 *
 * Android stops delivering accelerometer readings to an app whose screen is
 * off, so a foreground service holds a partial wake lock and reads the
 * sensor itself. It reports face-down / face-up changes to [listener] (the
 * Flutter side, through MainActivity's EventChannel) and shows the
 * notification the Dart side asks for, e.g. the strict-mode countdown.
 */
class FlipService : Service(), SensorEventListener {
    companion object {
        const val ACTION_START = "start"
        const val ACTION_STATUS = "status"
        const val ACTION_ALERT = "alert"
        const val EXTRA_TITLE = "title"
        const val EXTRA_BODY = "body"

        private const val SESSION_CHANNEL = "flip_session"
        private const val ALERT_CHANNEL = "flip_alerts"
        private const val SESSION_ID = 7101
        private const val ALERT_ID = 7102

        /** Receives true for face down, false for face up. Main thread. */
        @Volatile
        var listener: ((Boolean) -> Unit)? = null

        /** Last settled state, replayed to a listener that attaches late. */
        @Volatile
        var lastFaceDown: Boolean? = null
            private set

        fun start(context: Context, title: String, body: String) {
            val intent = Intent(context, FlipService::class.java)
                .setAction(ACTION_START)
                .putExtra(EXTRA_TITLE, title)
                .putExtra(EXTRA_BODY, body)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun send(context: Context, action: String, title: String?, body: String?) {
            context.startService(
                Intent(context, FlipService::class.java)
                    .setAction(action)
                    .putExtra(EXTRA_TITLE, title)
                    .putExtra(EXTRA_BODY, body),
            )
        }

        fun stop(context: Context) {
            context.stopService(Intent(context, FlipService::class.java))
        }
    }

    private val main = Handler(Looper.getMainLooper())
    private val machine = FlipStateMachine()
    private var wakeLock: PowerManager.WakeLock? = null
    private var sensorManager: SensorManager? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val title = intent?.getStringExtra(EXTRA_TITLE)
        val body = intent?.getStringExtra(EXTRA_BODY)
        when (intent?.action) {
            ACTION_START -> begin(title ?: "", body ?: "")
            ACTION_STATUS -> notifySession(title ?: "", body ?: "")
            ACTION_ALERT -> alert(title, body)
        }
        // A killed session can't be resumed by the system on its own; the
        // Dart side restores runs and restarts the service if needed.
        return START_NOT_STICKY
    }

    private fun begin(title: String, body: String) {
        createChannels()
        val notification = sessionNotification(title, body)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(
                SESSION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE,
            )
        } else {
            startForeground(SESSION_ID, notification)
        }
        if (wakeLock == null) {
            val power = getSystemService(Context.POWER_SERVICE) as PowerManager
            wakeLock = power.newWakeLock(
                PowerManager.PARTIAL_WAKE_LOCK,
                "Stillpoint:flip",
            ).apply {
                setReferenceCounted(false)
                // Longest session the app allows (24 h) plus slack; released
                // in onDestroy long before that in practice.
                acquire(25 * 60 * 60 * 1000L)
            }
        }
        if (sensorManager == null) {
            val manager = getSystemService(Context.SENSOR_SERVICE) as SensorManager
            // A wake-up sensor keeps reporting even if the CPU would doze.
            val sensor = manager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER, true)
                ?: manager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
            if (sensor != null) {
                manager.registerListener(this, sensor, SensorManager.SENSOR_DELAY_UI)
                sensorManager = manager
            }
        }
    }

    override fun onSensorChanged(event: SensorEvent) {
        val (x, y, z) = Triple(event.values[0], event.values[1], event.values[2])
        val g = sqrt(x * x + y * y + z * z)
        val change = machine.add(z, g, SystemClock.elapsedRealtime()) ?: return
        lastFaceDown = change
        main.post { listener?.invoke(change) }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    override fun onDestroy() {
        sensorManager?.unregisterListener(this)
        sensorManager = null
        wakeLock?.let { if (it.isHeld) it.release() }
        wakeLock = null
        lastFaceDown = null
        // The alert (e.g. "Session failed") outlives the service on purpose;
        // the Dart side clears it.
        super.onDestroy()
    }

    private fun manager() =
        getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

    private fun createChannels() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        manager().createNotificationChannel(
            NotificationChannel(
                SESSION_CHANNEL,
                "Flip mode",
                NotificationManager.IMPORTANCE_LOW,
            ).apply { setShowBadge(false) },
        )
        manager().createNotificationChannel(
            NotificationChannel(
                ALERT_CHANNEL,
                "Strict mode",
                NotificationManager.IMPORTANCE_HIGH,
            ),
        )
    }

    private fun openApp(): PendingIntent = PendingIntent.getActivity(
        this,
        0,
        packageManager.getLaunchIntentForPackage(packageName)
            ?.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun builder(channel: String): Notification.Builder =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, channel)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }

    private fun sessionNotification(title: String, body: String): Notification =
        builder(SESSION_CHANNEL)
            .setSmallIcon(R.drawable.ic_stat_stillpoint)
            .setContentTitle(title)
            .setContentText(body)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(openApp())
            .build()

    private fun notifySession(title: String, body: String) {
        manager().notify(SESSION_ID, sessionNotification(title, body))
    }

    /** Heads-up for strict mode; a null title clears it. */
    private fun alert(title: String?, body: String?) {
        if (title == null) {
            manager().cancel(ALERT_ID)
            return
        }
        manager().notify(
            ALERT_ID,
            builder(ALERT_CHANNEL)
                .setSmallIcon(R.drawable.ic_stat_stillpoint)
                .setContentTitle(title)
                .setContentText(body)
                .setOnlyAlertOnce(true)
                .setAutoCancel(true)
                .setCategory(Notification.CATEGORY_ALARM)
                .setContentIntent(openApp())
                .build(),
        )
    }
}

/**
 * Face-down / face-up from gravity. Uses the share of gravity on the screen
 * axis (z / |a|), so a phone on a slanted desk or a soft sofa still reads
 * as face down, and a shake (|a| far from 1 g) is ignored. Mirrors
 * FlipStateMachine in lib/data/services/flip_detector.dart.
 */
class FlipStateMachine(
    private val downRatio: Float = -0.75f,
    private val upRatio: Float = -0.35f,
    private val downHoldMs: Long = 400,
    private val upHoldMs: Long = 300,
) {
    var isFaceDown = false
        private set
    private var candidateSince: Long? = null

    fun add(z: Float, g: Float, atMs: Long): Boolean? {
        if (g < 4f || g > 16f) return null // in motion: not a resting reading
        val ratio = z / g
        val wantsDown = !isFaceDown && ratio < downRatio
        val wantsUp = isFaceDown && ratio > upRatio
        if (!wantsDown && !wantsUp) {
            candidateSince = null
            return null
        }
        val since = candidateSince ?: atMs.also { candidateSince = it }
        if (atMs - since < if (wantsDown) downHoldMs else upHoldMs) return null
        candidateSince = null
        isFaceDown = wantsDown
        return isFaceDown
    }
}
