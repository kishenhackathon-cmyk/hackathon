package com.kampung.aiquest.data.api

import com.kampung.aiquest.data.model.ConversationContext
import com.kampung.aiquest.data.model.ConversationMessage
import retrofit2.http.*

interface LLMService {

    @POST("v1/chat/completions")
    suspend fun getChatCompletion(
        @Header("Authorization") authorization: String,
        @Body request: ChatCompletionRequest
    ): ChatCompletionResponse

    @POST("v1/embeddings")
    suspend fun getEmbeddings(
        @Header("Authorization") authorization: String,
        @Body request: EmbeddingRequest
    ): EmbeddingResponse
}

// Request/Response models for OpenAI API
data class ChatCompletionRequest(
    val model: String = "gpt-4",
    val messages: List<ChatMessage>,
    val temperature: Float = 0.7f,
    val max_tokens: Int = 500,
    val presence_penalty: Float = 0.0f,
    val frequency_penalty: Float = 0.0f,
    val user: String? = null
)

data class ChatMessage(
    val role: String,
    val content: String
)

data class ChatCompletionResponse(
    val id: String,
    val choices: List<Choice>,
    val usage: Usage
)

data class Choice(
    val message: ChatMessage,
    val finish_reason: String,
    val index: Int
)

data class Usage(
    val prompt_tokens: Int,
    val completion_tokens: Int,
    val total_tokens: Int
)

data class EmbeddingRequest(
    val model: String = "text-embedding-ada-002",
    val input: String
)

data class EmbeddingResponse(
    val data: List<EmbeddingData>,
    val usage: Usage
)

data class EmbeddingData(
    val embedding: List<Float>,
    val index: Int
)

// Gemini API models (Alternative to OpenAI)
interface GeminiService {

    @POST("v1/models/gemini-pro:generateContent")
    suspend fun generateContent(
        @Header("x-goog-api-key") apiKey: String,
        @Body request: GeminiRequest
    ): GeminiResponse
}

data class GeminiRequest(
    val contents: List<GeminiContent>,
    val generationConfig: GenerationConfig = GenerationConfig(),
    val safetySettings: List<SafetySetting> = getDefaultSafetySettings()
)

data class GeminiContent(
    val role: String,
    val parts: List<GeminiPart>
)

data class GeminiPart(
    val text: String
)

data class GenerationConfig(
    val temperature: Float = 0.7f,
    val topK: Int = 1,
    val topP: Float = 1.0f,
    val maxOutputTokens: Int = 500,
    val stopSequences: List<String> = emptyList()
)

data class SafetySetting(
    val category: String,
    val threshold: String
)

fun getDefaultSafetySettings(): List<SafetySetting> {
    return listOf(
        SafetySetting("HARM_CATEGORY_HARASSMENT", "BLOCK_MEDIUM_AND_ABOVE"),
        SafetySetting("HARM_CATEGORY_HATE_SPEECH", "BLOCK_MEDIUM_AND_ABOVE"),
        SafetySetting("HARM_CATEGORY_SEXUALLY_EXPLICIT", "BLOCK_MEDIUM_AND_ABOVE"),
        SafetySetting("HARM_CATEGORY_DANGEROUS_CONTENT", "BLOCK_MEDIUM_AND_ABOVE")
    )
}

data class GeminiResponse(
    val candidates: List<GeminiCandidate>
)

data class GeminiCandidate(
    val content: GeminiContent,
    val finishReason: String,
    val index: Int,
    val safetyRatings: List<SafetyRating>
)

data class SafetyRating(
    val category: String,
    val probability: String
)