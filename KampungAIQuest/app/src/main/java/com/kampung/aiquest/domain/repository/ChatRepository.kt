package com.kampung.aiquest.domain.repository

import com.kampung.aiquest.data.model.ConversationContext
import com.kampung.aiquest.data.model.ConversationMessage
import com.kampung.aiquest.data.model.Emotion
import kotlinx.coroutines.flow.Flow

interface ChatRepository {
    suspend fun sendMessageToLLM(
        message: String,
        context: ConversationContext
    ): ConversationMessage

    suspend fun getConversationHistory(): Flow<List<ConversationMessage>>

    suspend fun saveMessage(message: ConversationMessage)

    suspend fun deleteMessage(messageId: String)

    suspend fun clearConversationHistory()

    suspend fun saveEmotionReaction(messageId: String, emotion: Emotion)

    suspend fun getMessageById(messageId: String): ConversationMessage?
}