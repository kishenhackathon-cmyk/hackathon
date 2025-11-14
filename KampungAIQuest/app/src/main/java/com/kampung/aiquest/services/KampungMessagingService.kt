package com.kampung.aiquest.services

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import com.google.firebase.messaging.FirebaseMessagingService
import com.google.firebase.messaging.RemoteMessage
import com.kampung.aiquest.MainActivity

class KampungMessagingService : FirebaseMessagingService() {

    override fun onNewToken(token: String) {
        super.onNewToken(token)
        // Send token to your server
        sendTokenToServer(token)
    }

    override fun onMessageReceived(remoteMessage: RemoteMessage) {
        super.onMessageReceived(remoteMessage)

        // Handle FCM messages here
        remoteMessage.notification?.let {
            showNotification(it.title ?: "", it.body ?: "")
        }

        // Handle data payload
        if (remoteMessage.data.isNotEmpty()) {
            handleDataPayload(remoteMessage.data)
        }
    }

    private fun showNotification(title: String, body: String) {
        val channelId = "kampung_notifications"
        val notificationId = System.currentTimeMillis().toInt()

        val intent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
        }

        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        // Create notification channel for Android O and above
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId,
                "Kampung Notifications",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Notifications from Kampung AI Quest"
                enableLights(true)
                enableVibration(true)
            }
            notificationManager.createNotificationChannel(channel)
        }

        val notification = NotificationCompat.Builder(this, channelId)
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setContentTitle(title)
            .setContentText(body)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setContentIntent(pendingIntent)
            .setAutoCancel(true)
            .build()

        notificationManager.notify(notificationId, notification)
    }

    private fun handleDataPayload(data: Map<String, String>) {
        // Handle custom data payload
        when (data["type"]) {
            "caregiver_alert" -> handleCaregiverAlert(data)
            "quest_reminder" -> handleQuestReminder(data)
            "friend_request" -> handleFriendRequest(data)
            else -> {
                // Handle other types
            }
        }
    }

    private fun handleCaregiverAlert(data: Map<String, String>) {
        // Handle caregiver alert
        showNotification(
            "Caregiver Alert",
            data["message"] ?: "Your caregiver needs your attention"
        )
    }

    private fun handleQuestReminder(data: Map<String, String>) {
        // Handle quest reminder
        showNotification(
            "Quest Reminder",
            data["message"] ?: "You have an upcoming quest!"
        )
    }

    private fun handleFriendRequest(data: Map<String, String>) {
        // Handle friend request
        showNotification(
            "New Friend Request",
            data["message"] ?: "Someone wants to connect with you!"
        )
    }

    private fun sendTokenToServer(token: String) {
        // Implement token upload to your server
        // This is typically done through your API service
    }
}