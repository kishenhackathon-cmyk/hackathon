package com.kampung.aiquest.data.model

import java.io.Serializable

data class UserProfile(
    val id: String = "",
    val name: String = "",
    val age: Int = 0,
    val photoUrl: String? = null,
    val interests: List<String> = emptyList(),
    val healthConditions: List<String> = emptyList(),
    val emergencyContacts: List<Contact> = emptyList(),
    val preferredLanguage: String = "en",
    val textSize: TextSize = TextSize.MEDIUM,
    val voiceEnabled: Boolean = true,
    val caregiverAlerts: Boolean = false,
    val createdAt: Long = System.currentTimeMillis(),
    val lastActive: Long = System.currentTimeMillis()
) : Serializable

data class Contact(
    val id: String = "",
    val name: String = "",
    val phoneNumber: String = "",
    val email: String = "",
    val photoUrl: String? = null,
    val relationship: String = "",
    val isEmergencyContact: Boolean = false,
    val isTrustedContact: Boolean = false,
    val isOnline: Boolean = false
) : Serializable

enum class TextSize {
    SMALL,
    MEDIUM,
    LARGE,
    EXTRA_LARGE
}

data class UserPreferences(
    val userId: String = "",
    val eventReminders: Boolean = true,
    val dailyCheckIn: Boolean = true,
    val musicDuringChat: Boolean = false,
    val wakeWordEnabled: Boolean = true,
    val wakeWord: String = "Hey Kampung",
    val voiceSpeed: Float = 1.0f,
    val autoTranslate: Boolean = false,
    val locationSharing: Boolean = true,
    val dataSharing: Boolean = false,
    val aiMonitoring: Boolean = true
) : Serializable