package com.kampung.aiquest.di

// Hilt/Dagger temporarily disabled - this file is not used
// When re-enabling Hilt, uncomment all code below

/*
import android.content.Context
import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.firestore.FirebaseFirestore
import com.google.firebase.storage.FirebaseStorage
import com.kampung.aiquest.data.api.GeminiService
import com.kampung.aiquest.data.api.LLMService
import com.kampung.aiquest.data.repository.ChatRepositoryImpl
import com.kampung.aiquest.domain.repository.ChatRepository
import com.kampung.aiquest.services.AICompanionService
import com.kampung.aiquest.utils.PermissionManager
import com.kampung.aiquest.utils.voice.VoiceRecognitionManager
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.android.qualifiers.ApplicationContext
import dagger.hilt.components.SingletonComponent
import okhttp3.OkHttpClient
import okhttp3.logging.HttpLoggingInterceptor
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import java.util.concurrent.TimeUnit
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
object AppModule {

    @Provides
    @Singleton
    fun provideOkHttpClient(): OkHttpClient {
        val loggingInterceptor = HttpLoggingInterceptor().apply {
            level = HttpLoggingInterceptor.Level.BODY
        }

        return OkHttpClient.Builder()
            .addInterceptor(loggingInterceptor)
            .connectTimeout(30, TimeUnit.SECONDS)
            .readTimeout(30, TimeUnit.SECONDS)
            .writeTimeout(30, TimeUnit.SECONDS)
            .build()
    }

    @Provides
    @Singleton
    fun provideLLMService(okHttpClient: OkHttpClient): LLMService {
        return Retrofit.Builder()
            .baseUrl("https://api.openai.com/")
            .client(okHttpClient)
            .addConverterFactory(GsonConverterFactory.create())
            .build()
            .create(LLMService::class.java)
    }

    @Provides
    @Singleton
    fun provideGeminiService(okHttpClient: OkHttpClient): GeminiService {
        return Retrofit.Builder()
            .baseUrl("https://generativelanguage.googleapis.com/")
            .client(okHttpClient)
            .addConverterFactory(GsonConverterFactory.create())
            .build()
            .create(GeminiService::class.java)
    }

    @Provides
    @Singleton
    fun provideFirebaseAuth(): FirebaseAuth {
        return FirebaseAuth.getInstance()
    }

    @Provides
    @Singleton
    fun provideFirebaseFirestore(): FirebaseFirestore {
        return FirebaseFirestore.getInstance()
    }

    @Provides
    @Singleton
    fun provideFirebaseStorage(): FirebaseStorage {
        return FirebaseStorage.getInstance()
    }

    @Provides
    @Singleton
    fun provideAICompanionService(
        llmService: LLMService,
        geminiService: GeminiService
    ): AICompanionService {
        return AICompanionService(llmService, geminiService)
    }

    @Provides
    @Singleton
    fun provideChatRepository(
        firestore: FirebaseFirestore,
        auth: FirebaseAuth,
        aiCompanionService: AICompanionService
    ): ChatRepository {
        return ChatRepositoryImpl(firestore, auth, aiCompanionService)
    }

    @Provides
    @Singleton
    fun provideVoiceRecognitionManager(
        @ApplicationContext context: Context
    ): VoiceRecognitionManager {
        return VoiceRecognitionManager(context)
    }

    @Provides
    @Singleton
    fun providePermissionManager(
        @ApplicationContext context: Context
    ): PermissionManager {
        return PermissionManager(context)
    }
}
*/