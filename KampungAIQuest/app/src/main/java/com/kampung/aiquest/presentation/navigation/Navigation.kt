package com.kampung.aiquest.presentation.navigation

import androidx.compose.runtime.Composable
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import com.kampung.aiquest.ui.welcome.WelcomeScreen
import com.kampung.aiquest.ui.dashboard.DashboardScreen
import com.kampung.aiquest.ui.chat.ChatScreen
import com.kampung.aiquest.ui.friends.FriendsScreen
import com.kampung.aiquest.ui.settings.SettingsScreen

sealed class Screen(val route: String) {
    object Welcome : Screen("welcome")
    object Dashboard : Screen("dashboard")
    object Chat : Screen("chat")
    object Friends : Screen("friends")
    object Settings : Screen("settings")
    object QuestDetails : Screen("quest/{questId}") {
        fun createRoute(questId: String) = "quest/$questId"
    }
    object Profile : Screen("profile")
}

@Composable
fun KampungNavHost(
    navController: NavHostController,
    startDestination: String = Screen.Welcome.route
) {
    NavHost(
        navController = navController,
        startDestination = startDestination
    ) {
        composable(Screen.Welcome.route) {
            WelcomeScreen(navController)
        }

        composable(Screen.Dashboard.route) {
            DashboardScreen(navController)
        }

        composable(Screen.Chat.route) {
            ChatScreen(navController)
        }

        composable(Screen.Friends.route) {
            FriendsScreen(navController)
        }

        composable(Screen.Settings.route) {
            SettingsScreen(navController)
        }

        composable(Screen.QuestDetails.route) { backStackEntry ->
            val questId = backStackEntry.arguments?.getString("questId")
            // TODO: Implement QuestDetailsScreen
        }

        composable(Screen.Profile.route) {
            // TODO: Implement ProfileScreen
        }
    }
}