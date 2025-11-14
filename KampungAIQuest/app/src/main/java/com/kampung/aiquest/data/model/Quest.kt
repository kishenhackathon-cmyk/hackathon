package com.kampung.aiquest.data.model

import java.io.Serializable

data class Quest(
    val id: String = "",
    val title: String = "",
    val description: String = "",
    val category: QuestCategory = QuestCategory.SOCIAL,
    val location: Location? = null,
    val duration: Int = 30, // minutes
    val difficulty: Difficulty = Difficulty.EASY,
    val imageUrl: String = "",
    val participants: List<String> = emptyList(),
    val maxParticipants: Int = 10,
    val scheduledTime: Long? = null,
    val isRecurring: Boolean = false,
    val recurringDays: List<Int> = emptyList(), // 1-7 for days of week
    val points: Int = 10,
    val requirements: List<String> = emptyList(),
    val benefits: List<String> = emptyList(),
    val createdBy: String = "",
    val isActive: Boolean = true
) : Serializable

data class Location(
    val name: String = "",
    val address: String = "",
    val latitude: Double = 0.0,
    val longitude: Double = 0.0,
    val distance: Float = 0f // in miles
) : Serializable

enum class QuestCategory {
    ALL,
    SOCIAL,
    OUTDOORS,
    EDUCATIONAL,
    HEALTH,
    WELLNESS,
    ENTERTAINMENT,
    VOLUNTEER
}

enum class Difficulty {
    EASY,
    MODERATE,
    CHALLENGING
}

data class QuestParticipation(
    val id: String = "",
    val questId: String = "",
    val userId: String = "",
    val status: ParticipationStatus = ParticipationStatus.INTERESTED,
    val joinedAt: Long = System.currentTimeMillis(),
    val completedAt: Long? = null,
    val rating: Int? = null,
    val feedback: String? = null
) : Serializable

enum class ParticipationStatus {
    INTERESTED,
    JOINED,
    IN_PROGRESS,
    COMPLETED,
    CANCELLED
}