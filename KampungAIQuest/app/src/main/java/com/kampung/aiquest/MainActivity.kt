package com.kampung.aiquest

import android.Manifest
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import androidx.lifecycle.lifecycleScope
import androidx.navigation.compose.rememberNavController
import com.kampung.aiquest.presentation.navigation.KampungNavHost
import com.kampung.aiquest.presentation.theme.KampungAIQuestTheme
import com.kampung.aiquest.utils.PermissionManager
// import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch

// @AndroidEntryPoint (temporarily disabled)
class MainActivity : ComponentActivity() {

    private lateinit var permissionManager: PermissionManager
    private var keepSplashScreen = true

    private val requestPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { permissions ->
        // Handle permission results
        handlePermissionResults(permissions)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Install splash screen
        val splashScreen = installSplashScreen()
        splashScreen.setKeepOnScreenCondition { keepSplashScreen }

        super.onCreate(savedInstanceState)

        permissionManager = PermissionManager(this)

        // Initialize app and load data
        lifecycleScope.launch {
            delay(2000) // Simulate loading
            keepSplashScreen = false
        }

        setContent {
            KampungAIQuestTheme {
                var permissionsGranted by remember { mutableStateOf(false) }

                LaunchedEffect(Unit) {
                    // Check and request permissions
                    requestNecessaryPermissions()
                    permissionsGranted = true
                }

                if (permissionsGranted) {
                    Surface(
                        modifier = Modifier.fillMaxSize(),
                        color = MaterialTheme.colorScheme.background
                    ) {
                        val navController = rememberNavController()
                        KampungNavHost(navController = navController)
                    }
                }
            }
        }
    }

    private fun requestNecessaryPermissions() {
        val permissions = arrayOf(
            Manifest.permission.RECORD_AUDIO,
            Manifest.permission.CAMERA,
            Manifest.permission.ACCESS_FINE_LOCATION,
            Manifest.permission.ACCESS_COARSE_LOCATION,
            Manifest.permission.POST_NOTIFICATIONS
        )

        val permissionsToRequest = permissions.filter {
            !permissionManager.isPermissionGranted(it)
        }

        if (permissionsToRequest.isNotEmpty()) {
            requestPermissionLauncher.launch(permissionsToRequest.toTypedArray())
        }
    }

    private fun handlePermissionResults(permissions: Map<String, Boolean>) {
        permissions.entries.forEach { entry ->
            when (entry.key) {
                Manifest.permission.RECORD_AUDIO -> {
                    // Handle audio permission result
                    if (entry.value) {
                        // Initialize voice recognition
                    }
                }
                Manifest.permission.CAMERA -> {
                    // Handle camera permission result
                }
                Manifest.permission.ACCESS_FINE_LOCATION,
                Manifest.permission.ACCESS_COARSE_LOCATION -> {
                    // Handle location permission result
                }
                Manifest.permission.POST_NOTIFICATIONS -> {
                    // Handle notification permission result
                }
            }
        }
    }
}