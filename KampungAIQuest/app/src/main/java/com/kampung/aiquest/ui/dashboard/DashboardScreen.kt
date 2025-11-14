package com.kampung.aiquest.ui.dashboard

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import com.kampung.aiquest.data.model.Quest
import com.kampung.aiquest.data.model.QuestCategory
import com.kampung.aiquest.data.model.Location
import com.kampung.aiquest.data.model.Difficulty
import com.kampung.aiquest.presentation.navigation.Screen

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun DashboardScreen(navController: NavController) {
    var selectedCategory by remember { mutableStateOf(QuestCategory.ALL) }
    val categories = QuestCategory.values().toList()

    // Sample quests data
    val quests = remember {
        listOf(
            Quest(
                id = "1",
                title = "Morning Coffee at The Corner Cafe",
                description = "Meet new friends over a warm drink",
                category = QuestCategory.SOCIAL,
                location = Location(
                    name = "The Corner Cafe",
                    address = "123 Main Street",
                    distance = 0.5f
                ),
                duration = 60,
                difficulty = Difficulty.EASY,
                points = 15
            ),
            Quest(
                id = "2",
                title = "Park Walk & Talk",
                description = "Enjoy a gentle stroll and good conversation",
                category = QuestCategory.OUTDOORS,
                location = Location(
                    name = "Central Park",
                    address = "456 Park Avenue",
                    distance = 1.3f
                ),
                duration = 45,
                difficulty = Difficulty.EASY,
                points = 20
            ),
            Quest(
                id = "3",
                title = "Tai Chi in the Garden",
                description = "Gentle exercise for body and mind",
                category = QuestCategory.HEALTH,
                location = Location(
                    name = "Community Garden",
                    address = "789 Garden Way",
                    distance = 0.8f
                ),
                duration = 30,
                difficulty = Difficulty.MODERATE,
                points = 25
            )
        )
    }

    Scaffold(
        topBar = {
            TopAppBar(
                title = {
                    Text(
                        text = "Explore Your Community",
                        style = MaterialTheme.typography.headlineSmall,
                        fontWeight = FontWeight.Bold
                    )
                },
                actions = {
                    IconButton(onClick = { /* TODO: Notifications */ }) {
                        Icon(
                            Icons.Default.Notifications,
                            contentDescription = "Notifications"
                        )
                    }
                }
            )
        },
        bottomBar = {
            BottomNavigationBar(navController)
        }
    ) { paddingValues ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(paddingValues),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            // Category Chips
            item {
                LazyRow(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    contentPadding = PaddingValues(horizontal = 16.dp)
                ) {
                    items(categories) { category ->
                        CategoryChip(
                            category = category,
                            isSelected = selectedCategory == category,
                            onClick = { selectedCategory = category }
                        )
                    }
                }
            }

            // Quest Cards
            items(quests.filter {
                selectedCategory == QuestCategory.ALL || it.category == selectedCategory
            }) { quest ->
                QuestCard(
                    quest = quest,
                    onClick = {
                        // Navigate to quest details
                    }
                )
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CategoryChip(
    category: QuestCategory,
    isSelected: Boolean,
    onClick: () -> Unit
) {
    val icon = when (category) {
        QuestCategory.ALL -> Icons.Default.Apps
        QuestCategory.SOCIAL -> Icons.Default.Groups
        QuestCategory.OUTDOORS -> Icons.Default.Park
        QuestCategory.EDUCATIONAL -> Icons.Default.School
        QuestCategory.HEALTH -> Icons.Default.FitnessCenter
        QuestCategory.WELLNESS -> Icons.Default.Spa
        QuestCategory.ENTERTAINMENT -> Icons.Default.TheaterComedy
        QuestCategory.VOLUNTEER -> Icons.Default.VolunteerActivism
    }

    FilterChip(
        selected = isSelected,
        onClick = onClick,
        label = {
            Text(
                text = category.name.lowercase().replaceFirstChar { it.uppercase() },
                style = MaterialTheme.typography.bodyMedium
            )
        },
        leadingIcon = {
            Icon(
                imageVector = icon,
                contentDescription = null,
                modifier = Modifier.size(18.dp)
            )
        },
        colors = FilterChipDefaults.filterChipColors(
            selectedContainerColor = MaterialTheme.colorScheme.primary,
            selectedLabelColor = MaterialTheme.colorScheme.onPrimary,
            selectedLeadingIconColor = MaterialTheme.colorScheme.onPrimary
        )
    )
}

@Composable
fun QuestCard(
    quest: Quest,
    onClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp)
            .clickable { onClick() },
        shape = RoundedCornerShape(16.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surface
        ),
        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            // Image placeholder
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(160.dp)
                    .clip(RoundedCornerShape(12.dp))
                    .background(MaterialTheme.colorScheme.surfaceVariant),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = when (quest.category) {
                        QuestCategory.SOCIAL -> Icons.Default.Coffee
                        QuestCategory.OUTDOORS -> Icons.Default.Park
                        QuestCategory.HEALTH -> Icons.Default.SelfImprovement
                        else -> Icons.Default.Star
                    },
                    contentDescription = null,
                    modifier = Modifier.size(64.dp),
                    tint = MaterialTheme.colorScheme.primary
                )
            }

            // Quest Info
            Column(
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                Text(
                    text = quest.title,
                    style = MaterialTheme.typography.titleLarge.copy(
                        fontSize = 20.sp
                    ),
                    fontWeight = FontWeight.Bold
                )

                Text(
                    text = quest.description,
                    style = MaterialTheme.typography.bodyLarge,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )

                // Location and Duration
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(16.dp)
                ) {
                    Row(
                        horizontalArrangement = Arrangement.spacedBy(4.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            Icons.Default.LocationOn,
                            contentDescription = null,
                            modifier = Modifier.size(16.dp),
                            tint = MaterialTheme.colorScheme.primary
                        )
                        Text(
                            text = "${quest.location?.distance ?: 0} miles away",
                            style = MaterialTheme.typography.bodyMedium
                        )
                    }

                    Row(
                        horizontalArrangement = Arrangement.spacedBy(4.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            Icons.Default.Schedule,
                            contentDescription = null,
                            modifier = Modifier.size(16.dp),
                            tint = MaterialTheme.colorScheme.primary
                        )
                        Text(
                            text = "${quest.duration} min",
                            style = MaterialTheme.typography.bodyMedium
                        )
                    }

                    Row(
                        horizontalArrangement = Arrangement.spacedBy(4.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            Icons.Default.EmojiEvents,
                            contentDescription = null,
                            modifier = Modifier.size(16.dp),
                            tint = MaterialTheme.colorScheme.secondary
                        )
                        Text(
                            text = "${quest.points} pts",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.secondary
                        )
                    }
                }

                // Action Buttons
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    OutlinedButton(
                        onClick = { /* View Details */ },
                        modifier = Modifier.weight(1f),
                        shape = RoundedCornerShape(8.dp)
                    ) {
                        Text("View Details")
                    }

                    Button(
                        onClick = { /* Start Quest */ },
                        modifier = Modifier.weight(1f),
                        shape = RoundedCornerShape(8.dp),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = MaterialTheme.colorScheme.primary
                        )
                    ) {
                        Text("Start Quest")
                    }
                }
            }
        }
    }
}

@Composable
fun BottomNavigationBar(navController: NavController) {
    NavigationBar {
        NavigationBarItem(
            icon = { Icon(Icons.Default.Home, contentDescription = "Home") },
            label = { Text("Home") },
            selected = true,
            onClick = { navController.navigate(Screen.Dashboard.route) }
        )
        NavigationBarItem(
            icon = { Icon(Icons.Default.People, contentDescription = "Friends") },
            label = { Text("Friends") },
            selected = false,
            onClick = { navController.navigate(Screen.Friends.route) }
        )
        NavigationBarItem(
            icon = { Icon(Icons.Default.Mic, contentDescription = "Chat") },
            label = { Text("Chat") },
            selected = false,
            onClick = { navController.navigate(Screen.Chat.route) }
        )
        NavigationBarItem(
            icon = { Icon(Icons.Default.AccountCircle, contentDescription = "Profile") },
            label = { Text("Profile") },
            selected = false,
            onClick = { navController.navigate(Screen.Settings.route) }
        )
    }
}