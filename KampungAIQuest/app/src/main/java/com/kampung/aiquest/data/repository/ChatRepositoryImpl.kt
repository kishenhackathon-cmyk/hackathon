package com.kampung.aiquest.data.repository

import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.firestore.FirebaseFirestore
import com.kampung.aiquest.data.model.*
import com.kampung.aiquest.domain.repository.ChatRepository
import com.kampung.aiquest.services.AICompanionService
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.callbackFlow
import kotlinx.coroutines.tasks.await
// import javax.inject.Inject
// import javax.inject.Singleton

// @Singleton (Hilt temporarily disabled)
class ChatRepositoryImpl(
    private val firestore: FirebaseFirestore,
    private val auth: FirebaseAuth,
    private val aiCompanionService: AICompanionService
) : ChatRepository {

    private val userId: String
        get() = auth.currentUser?.uid ?: "anonymous"

    private val conversationCollection
        get() = firestore.collection("users")
            .document(userId)
            .collection("conversations")

    override suspend fun sendMessageToLLM(
        message: String,
        context: ConversationContext
    ): ConversationMessage {
        // Get user profile (simplified version)
        val userProfile = getUserProfile()

        // Process with AI service
        val aiResponse = aiCompanionService.processUserInput(
            userInput = message,
            context = context,
            userProfile = userProfile
        )

        // Save the response to Firestore
        saveMessage(aiResponse)

        return aiResponse
    }

    override suspend fun getConversationHistory(): Flow<List<ConversationMessage>> =
        callbackFlow {
            val listener = conversationCollection
                .orderBy("timestamp")
                .limit(50)
                .addSnapshotListener { snapshot, error ->
                    if (error != null) {
                        close(error)
                        return@addSnapshotListener
                    }

                    val messages = snapshot?.documents?.mapNotNull { doc ->
                        doc.toObject(ConversationMessage::class.java)?.copy(id = doc.id)
                    } ?: emptyList()

                    trySend(messages)
                }

            awaitClose { listener.remove() }
        }

    override suspend fun saveMessage(message: ConversationMessage) {
        try {
            if (message.id.isEmpty()) {
                // Create new message
                conversationCollection.add(message).await()
            } else {
                // Update existing message
                conversationCollection.document(message.id).set(message).await()
            }
        } catch (e: Exception) {
            // Handle error - might want to save locally as fallback
            e.printStackTrace()
        }
    }

    override suspend fun deleteMessage(messageId: String) {
        try {
            conversationCollection.document(messageId).delete().await()
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    override suspend fun clearConversationHistory() {
        try {
            val documents = conversationCollection.get().await()
            documents.documents.forEach { doc ->
                doc.reference.delete().await()
            }
            aiCompanionService.clearConversationHistory()
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    override suspend fun saveEmotionReaction(messageId: String, emotion: Emotion) {
        try {
            conversationCollection.document(messageId)
                .update("userReaction", emotion.name)
                .await()
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    override suspend fun getMessageById(messageId: String): ConversationMessage? {
        return try {
            conversationCollection.document(messageId)
                .get()
                .await()
                .toObject(ConversationMessage::class.java)
        } catch (e: Exception) {
            null
        }
    }

    private suspend fun getUserProfile(): UserProfile {
        return try {
            val doc = firestore.collection("users")
                .document(userId)
                .get()
                .await()

            doc.toObject(UserProfile::class.java) ?: createDefaultUserProfile()
        } catch (e: Exception) {
            createDefaultUserProfile()
        }
    }

    private fun createDefaultUserProfile(): UserProfile {
        return UserProfile(
            id = userId,
            name = "User",
            age = 65,
            preferredLanguage = "en",
            voiceEnabled = true,
            caregiverAlerts = false
        )
    }
}