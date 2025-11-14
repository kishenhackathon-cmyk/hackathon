package com.kampung.aiquest.presentation.viewmodel

import android.app.Application
import android.speech.RecognizerIntent
import android.speech.SpeechRecognizer
import android.speech.tts.TextToSpeech
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.kampung.aiquest.data.model.*
// import com.kampung.aiquest.domain.repository.ChatRepository
import com.kampung.aiquest.utils.voice.VoiceRecognitionManager
// import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import java.util.*
// import javax.inject.Inject

// @HiltViewModel (temporarily disabled)
class ChatViewModel(
    application: Application
) : AndroidViewModel(application) {

    // Temporarily creating instances directly (will use DI later)
    private val voiceRecognitionManager = VoiceRecognitionManager(application)

    private val _messages = MutableStateFlow<List<ConversationMessage>>(emptyList())
    val messages: StateFlow<List<ConversationMessage>> = _messages.asStateFlow()

    private val _conversationState = MutableStateFlow(ConversationState())
    val conversationState: StateFlow<ConversationState> = _conversationState.asStateFlow()

    private val _isListening = MutableStateFlow(false)
    val isListening: StateFlow<Boolean> = _isListening.asStateFlow()

    private val _isSpeaking = MutableStateFlow(false)
    val isSpeaking: StateFlow<Boolean> = _isSpeaking.asStateFlow()

    private val _currentTranscript = MutableStateFlow("")
    val currentTranscript: StateFlow<String> = _currentTranscript.asStateFlow()

    private var textToSpeech: TextToSpeech? = null
    private var speechRecognizer: SpeechRecognizer? = null

    init {
        initializeTextToSpeech()
        initializeSpeechRecognizer()
        loadConversationHistory()
    }

    private fun initializeTextToSpeech() {
        textToSpeech = TextToSpeech(getApplication()) { status ->
            if (status == TextToSpeech.SUCCESS) {
                textToSpeech?.language = Locale.US
                textToSpeech?.setSpeechRate(0.9f) // Slower speech for elderly users
                textToSpeech?.setPitch(1.0f)
            }
        }
    }

    private fun initializeSpeechRecognizer() {
        speechRecognizer = SpeechRecognizer.createSpeechRecognizer(getApplication())
        voiceRecognitionManager.setupRecognizer(speechRecognizer!!) { transcript ->
            _currentTranscript.value = transcript
        }
    }

    private fun loadConversationHistory() {
        // Temporarily disabled - will load from repository when DI is fixed
        _messages.value = emptyList()
    }

    fun startListening() {
        if (!_isListening.value) {
            _isListening.value = true
            _conversationState.value = _conversationState.value.copy(
                state = ConversationState.State.LISTENING
            )
            voiceRecognitionManager.startListening {
                // On final result
                val finalTranscript = _currentTranscript.value
                if (finalTranscript.isNotEmpty()) {
                    sendMessage(finalTranscript)
                }
                _currentTranscript.value = ""
                _isListening.value = false
            }
        }
    }

    fun stopListening() {
        _isListening.value = false
        _conversationState.value = _conversationState.value.copy(
            state = ConversationState.State.IDLE
        )
        voiceRecognitionManager.stopListening()

        // Process any remaining transcript
        val transcript = _currentTranscript.value
        if (transcript.isNotEmpty()) {
            sendMessage(transcript)
            _currentTranscript.value = ""
        }
    }

    fun sendMessage(content: String) {
        viewModelScope.launch {
            // Add user message
            val userMessage = ConversationMessage(
                id = UUID.randomUUID().toString(),
                userId = "current_user",
                content = content,
                timestamp = System.currentTimeMillis(),
                isUser = true
            )
            _messages.value = _messages.value + userMessage

            // Update state to processing
            _conversationState.value = _conversationState.value.copy(
                state = ConversationState.State.PROCESSING
            )

            // Simulate AI response (temporarily without repository)
            try {
                // Create a simple AI response
                val aiResponse = ConversationMessage(
                    id = UUID.randomUUID().toString(),
                    userId = "ai",
                    content = generateSimpleResponse(content),
                    timestamp = System.currentTimeMillis(),
                    isUser = false,
                    emotion = Emotion.HAPPY
                )

                // Add AI response
                _messages.value = _messages.value + aiResponse

                // Speak the response
                speakResponse(aiResponse.content)

            } catch (e: Exception) {
                handleError("I'm sorry, I couldn't process that. Could you please try again?")
            }
        }
    }

    private fun generateSimpleResponse(userInput: String): String {
        // Simple responses for testing without API
        return when {
            userInput.contains("hello", true) || userInput.contains("hi", true) ->
                "Hello! It's wonderful to hear from you. How are you feeling today?"
            userInput.contains("how are you", true) ->
                "I'm doing well, thank you for asking! I'm here to chat with you."
            userInput.contains("weather", true) ->
                "It looks like a lovely day outside. Perfect for a walk in the park!"
            userInput.contains("story", true) ->
                "Once upon a time, in a beautiful kampung, neighbors gathered every evening to share stories and laughter..."
            else ->
                "That's interesting! Tell me more about that."
        }
    }

    private fun buildConversationContext(): ConversationContext {
        return ConversationContext(
            userId = "current_user",
            recentMessages = _messages.value.takeLast(10),
            userMood = detectUserMood(),
            timeOfDay = getCurrentTimeOfDay(),
            recentActivities = listOf(), // TODO: Fetch from activity history
            weather = null // TODO: Fetch current weather
        )
    }

    private fun detectUserMood(): Emotion {
        // Simple mood detection based on recent messages
        val recentUserMessages = _messages.value
            .filter { it.isUser }
            .takeLast(3)
            .map { it.content.lowercase() }

        return when {
            recentUserMessages.any { it.contains("happy") || it.contains("great") } -> Emotion.HAPPY
            recentUserMessages.any { it.contains("sad") || it.contains("lonely") } -> Emotion.SAD
            recentUserMessages.any { it.contains("worried") || it.contains("anxious") } -> Emotion.WORRIED
            else -> Emotion.NEUTRAL
        }
    }

    private fun getCurrentTimeOfDay(): TimeOfDay {
        val hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY)
        return when (hour) {
            in 5..7 -> TimeOfDay.EARLY_MORNING
            in 8..11 -> TimeOfDay.MORNING
            in 12..16 -> TimeOfDay.AFTERNOON
            in 17..20 -> TimeOfDay.EVENING
            else -> TimeOfDay.NIGHT
        }
    }

    private fun speakResponse(text: String) {
        _isSpeaking.value = true
        _conversationState.value = _conversationState.value.copy(
            state = ConversationState.State.SPEAKING
        )

        textToSpeech?.setOnUtteranceCompletedListener {
            _isSpeaking.value = false
            _conversationState.value = _conversationState.value.copy(
                state = ConversationState.State.IDLE
            )
        }

        val params = HashMap<String, String>()
        params[TextToSpeech.Engine.KEY_PARAM_UTTERANCE_ID] = "messageId"
        textToSpeech?.speak(text, TextToSpeech.QUEUE_FLUSH, params)
    }

    fun reactWithEmotion(emotion: Emotion) {
        // Update the last AI message with user's reaction
        val lastMessage = _messages.value.lastOrNull { !it.isUser }
        if (lastMessage != null) {
            // Temporarily just log the reaction
            // Will save to repository when DI is fixed
        }
    }

    private fun handleError(errorMessage: String) {
        _conversationState.value = _conversationState.value.copy(
            state = ConversationState.State.ERROR,
            error = errorMessage
        )

        // Add error message as AI response
        val errorResponse = ConversationMessage(
            id = UUID.randomUUID().toString(),
            content = errorMessage,
            timestamp = System.currentTimeMillis(),
            isUser = false,
            emotion = Emotion.WORRIED
        )
        _messages.value = _messages.value + errorResponse

        speakResponse(errorMessage)
    }

    override fun onCleared() {
        super.onCleared()
        textToSpeech?.stop()
        textToSpeech?.shutdown()
        speechRecognizer?.destroy()
    }
}