package com.kampung.aiquest

import android.app.Application
import com.google.firebase.FirebaseApp
// import dagger.hilt.android.HiltAndroidApp

// @HiltAndroidApp (temporarily disabled)
class KampungApplication : Application() {

    override fun onCreate() {
        super.onCreate()
        initializeFirebase()
        initializeSpeechRecognition()
    }

    private fun initializeFirebase() {
        FirebaseApp.initializeApp(this)
    }

    private fun initializeSpeechRecognition() {
        // Initialize speech recognition settings
        // This will be configured based on device capabilities
    }

    companion object {
        const val TAG = "KampungAIQuest"
    }
}