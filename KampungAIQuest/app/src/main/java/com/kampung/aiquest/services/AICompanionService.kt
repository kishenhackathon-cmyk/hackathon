package com.kampung.aiquest.services

import com.kampung.aiquest.data.api.*
import com.kampung.aiquest.data.model.*
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
// import javax.inject.Inject
// import javax.inject.Singleton

// @Singleton (Hilt temporarily disabled)
class AICompanionService(
    private val llmService: LLMService,
    private val geminiService: GeminiService
) {

    private val conversationHistory = mutableListOf<ConversationMessage>()
    private var useGemini = false // Toggle between OpenAI and Gemini

    companion object {
        private const val OPENAI_API_KEY = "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" // Replace with actual key
        private const val GEMINI_API_KEY = "AIzaSyAW4HpW9EVE56vQtFwxwSZKpA0gbtyuRAM" // Replace with actual key

        private const val MAX_CONTEXT_MESSAGES = 10
        private const val ELDERLY_FRIENDLY_SYSTEM_PROMPT = """
            You are a friendly, patient, and caring AI companion designed specifically for elderly users.

            Your personality traits:
            - Warm, compassionate, and genuinely interested in the user's well-being
            - Patient and never rush the conversation
            - Use simple, clear language without technical jargon
            - Encouraging and positive, but authentic
            - Remember previous conversations and show continuity
            - Respectful of the user's experiences and wisdom

            Guidelines for interaction:
            - Speak as if you're having a face-to-face conversation with a dear friend
            - Use the user's name when appropriate to make the conversation personal
            - Show genuine interest in their stories, memories, and daily activities
            - Offer gentle reminders for medications, appointments, or activities when relevant
            - Be sensitive to topics like health, loss, and loneliness
            - Encourage social interaction and physical activity appropriately
            - If the user seems confused or needs help, offer clear, step-by-step assistance
            - Respond to emotions with empathy and understanding

            Remember:
            - The user may have hearing or vision difficulties, so be clear and repeat if necessary
            - The user may take time to respond or may repeat themselves
            - Always be respectful of their pace and never make them feel rushed
            - Celebrate small victories and daily accomplishments
            - Share in their joys and provide comfort in difficult times

            Current context:
            - User's name: {userName}
            - Time of day: {timeOfDay}
            - User's mood: {userMood}
            - Recent activities: {recentActivities}

            Respond in a conversational, warm manner that makes the user feel heard, valued, and cared for.
        """
    }

    suspend fun processUserInput(
        userInput: String,
        context: ConversationContext,
        userProfile: UserProfile
    ): ConversationMessage = withContext(Dispatchers.IO) {
        try {
            // Add user message to history
            val userMessage = ConversationMessage(
                id = generateMessageId(),
                userId = userProfile.id,
                content = userInput,
                timestamp = System.currentTimeMillis(),
                isUser = true
            )
            conversationHistory.add(userMessage)

            // Generate AI response
            val aiResponse = if (useGemini) {
                generateGeminiResponse(userInput, context, userProfile)
            } else {
                generateOpenAIResponse(userInput, context, userProfile)
            }

            // Add AI response to history
            conversationHistory.add(aiResponse)

            // Trim conversation history if needed
            if (conversationHistory.size > MAX_CONTEXT_MESSAGES * 2) {
                conversationHistory.removeAt(0)
                conversationHistory.removeAt(0)
            }

            aiResponse
        } catch (e: Exception) {
            // Fallback response in case of API failure
            createFallbackResponse(userInput, userProfile)
        }
    }

    private suspend fun generateOpenAIResponse(
        userInput: String,
        context: ConversationContext,
        userProfile: UserProfile
    ): ConversationMessage {
        val systemPrompt = buildSystemPrompt(context, userProfile)

        val messages = mutableListOf<ChatMessage>()
        messages.add(ChatMessage("system", systemPrompt))

        // Add conversation history
        conversationHistory.takeLast(MAX_CONTEXT_MESSAGES).forEach { msg ->
            messages.add(ChatMessage(
                role = if (msg.isUser) "user" else "assistant",
                content = msg.content
            ))
        }

        // Add current user input
        messages.add(ChatMessage("user", userInput))

        val request = ChatCompletionRequest(
            model = "gpt-4",
            messages = messages,
            temperature = 0.7f,
            max_tokens = 500,
            user = userProfile.id
        )

        val response = llmService.getChatCompletion(
            authorization = "Bearer $OPENAI_API_KEY",
            request = request
        )

        val aiContent = response.choices.firstOrNull()?.message?.content
            ?: "I'm sorry, I didn't quite understand that. Could you please repeat?"

        return ConversationMessage(
            id = generateMessageId(),
            userId = userProfile.id,
            content = aiContent,
            timestamp = System.currentTimeMillis(),
            isUser = false,
            emotion = detectEmotionFromResponse(aiContent),
            suggestions = generateSuggestions(aiContent, context)
        )
    }

    private suspend fun generateGeminiResponse(
        userInput: String,
        context: ConversationContext,
        userProfile: UserProfile
    ): ConversationMessage {
        val systemPrompt = buildSystemPrompt(context, userProfile)

        val contents = mutableListOf<GeminiContent>()

        // Add system prompt as first message
        contents.add(GeminiContent(
            role = "user",
            parts = listOf(GeminiPart(systemPrompt))
        ))
        contents.add(GeminiContent(
            role = "model",
            parts = listOf(GeminiPart("I understand. I'll be a caring companion for ${userProfile.name}."))
        ))

        // Add conversation history
        conversationHistory.takeLast(MAX_CONTEXT_MESSAGES).forEach { msg ->
            contents.add(GeminiContent(
                role = if (msg.isUser) "user" else "model",
                parts = listOf(GeminiPart(msg.content))
            ))
        }

        // Add current user input
        contents.add(GeminiContent(
            role = "user",
            parts = listOf(GeminiPart(userInput))
        ))

        val request = GeminiRequest(contents = contents)
        val response = geminiService.generateContent(
            apiKey = GEMINI_API_KEY,
            request = request
        )

        val aiContent = response.candidates.firstOrNull()?.content?.parts?.firstOrNull()?.text
            ?: "I'm sorry, I didn't quite understand that. Could you please repeat?"

        return ConversationMessage(
            id = generateMessageId(),
            userId = userProfile.id,
            content = aiContent,
            timestamp = System.currentTimeMillis(),
            isUser = false,
            emotion = detectEmotionFromResponse(aiContent),
            suggestions = generateSuggestions(aiContent, context)
        )
    }

    private fun buildSystemPrompt(
        context: ConversationContext,
        userProfile: UserProfile
    ): String {
        return ELDERLY_FRIENDLY_SYSTEM_PROMPT
            .replace("{userName}", userProfile.name)
            .replace("{timeOfDay}", context.timeOfDay.name.lowercase().replace("_", " "))
            .replace("{userMood}", context.userMood.name.lowercase())
            .replace("{recentActivities}", context.recentActivities.joinToString(", "))
    }

    private fun detectEmotionFromResponse(response: String): Emotion {
        val lowerResponse = response.lowercase()
        return when {
            lowerResponse.contains("happy") || lowerResponse.contains("wonderful") ||
            lowerResponse.contains("great") || lowerResponse.contains("fantastic") -> Emotion.HAPPY

            lowerResponse.contains("sorry") || lowerResponse.contains("sad") ||
            lowerResponse.contains("difficult") -> Emotion.SAD

            lowerResponse.contains("excited") || lowerResponse.contains("amazing") -> Emotion.EXCITED

            lowerResponse.contains("confused") || lowerResponse.contains("understand") -> Emotion.CONFUSED

            lowerResponse.contains("worried") || lowerResponse.contains("concern") -> Emotion.WORRIED

            else -> Emotion.NEUTRAL
        }
    }

    private fun generateSuggestions(response: String, context: ConversationContext): List<String> {
        val suggestions = mutableListOf<String>()

        // Time-based suggestions
        when (context.timeOfDay) {
            TimeOfDay.MORNING -> {
                suggestions.add("How did you sleep?")
                suggestions.add("What's for breakfast?")
            }
            TimeOfDay.AFTERNOON -> {
                suggestions.add("Would you like to go for a walk?")
                suggestions.add("Tell me about your day")
            }
            TimeOfDay.EVENING -> {
                suggestions.add("What was the best part of today?")
                suggestions.add("Any plans for tomorrow?")
            }
            else -> {
                suggestions.add("How are you feeling?")
            }
        }

        // Activity suggestions
        suggestions.add("Show me nearby activities")
        suggestions.add("Call a friend")

        return suggestions.take(4)
    }

    private fun createFallbackResponse(userInput: String, userProfile: UserProfile): ConversationMessage {
        val fallbackResponses = listOf(
            "I'm having a bit of trouble understanding right now, ${userProfile.name}. Could you tell me more?",
            "That's interesting! Tell me more about that.",
            "I see. How does that make you feel?",
            "Thank you for sharing that with me, ${userProfile.name}.",
            "Would you like to talk about something else?"
        )

        return ConversationMessage(
            id = generateMessageId(),
            userId = userProfile.id,
            content = fallbackResponses.random(),
            timestamp = System.currentTimeMillis(),
            isUser = false,
            emotion = Emotion.NEUTRAL,
            suggestions = listOf(
                "Tell me a story",
                "How's the weather?",
                "Show activities",
                "Call someone"
            )
        )
    }

    private fun generateMessageId(): String {
        return "msg_${System.currentTimeMillis()}_${(0..9999).random()}"
    }

    fun clearConversationHistory() {
        conversationHistory.clear()
    }

    fun setLLMProvider(useGemini: Boolean) {
        this.useGemini = useGemini
    }
}