package com.kampung.aiquest.data.model

import java.io.Serializable

data class ConversationMessage(
    val id: String = "",
    val userId: String = "",
    val content: String = "",
    val timestamp: Long = System.currentTimeMillis(),
    val isUser: Boolean = true,
    val emotion: Emotion? = null,
    val audioUrl: String? = null,
    val transcriptionConfidence: Float? = null,
    val suggestions: List<String> = emptyList(),
    val metadata: Map<String, Any> = emptyMap()
) : Serializable

enum class Emotion {
    HAPPY,
    SAD,
    NEUTRAL,
    CONFUSED,
    EXCITED,
    WORRIED,
    ANGRY,
    PEACEFUL
}

data class ConversationContext(
    val userId: String = "",
    val recentMessages: List<ConversationMessage> = emptyList(),
    val userMood: Emotion = Emotion.NEUTRAL,
    val recentActivities: List<String> = emptyList(),
    val timeOfDay: TimeOfDay = TimeOfDay.MORNING,
    val weather: Weather? = null,
    val healthStatus: HealthStatus? = null,
    val lastInteraction: Long = System.currentTimeMillis()
) : Serializable

enum class TimeOfDay {
    EARLY_MORNING,  // 5-8 AM
    MORNING,        // 8-12 PM
    AFTERNOON,      // 12-5 PM
    EVENING,        // 5-8 PM
    NIGHT          // 8 PM-5 AM
}

data class Weather(
    val temperature: Float = 25f,
    val condition: String = "Sunny",
    val humidity: Int = 60
) : Serializable

data class HealthStatus(
    val heartRate: Int? = null,
    val bloodPressure: String? = null,
    val lastMedicationTime: Long? = null,
    val nextMedicationTime: Long? = null,
    val mood: Emotion = Emotion.NEUTRAL
) : Serializable

data class ConversationState(
    val state: State = State.IDLE,
    val currentTranscript: String = "",
    val isListening: Boolean = false,
    val isSpeaking: Boolean = false,
    val error: String? = null
) : Serializable {
    enum class State {
        IDLE,
        LISTENING,
        PROCESSING,
        SPEAKING,
        ERROR
    }
}