# Kampung AI Quest - Android App

## Overview
Kampung AI Quest is an Android application designed specifically for elderly users, providing an AI-powered conversational companion along with community features to combat loneliness and enhance social connections.

## Key Features

### 🎙️ Voice-First AI Companion
- Natural language conversations powered by GPT-4/Gemini
- Voice recognition and text-to-speech capabilities
- Context-aware responses with emotional intelligence
- Multi-language support (English, Malay, Chinese dialects)

### 👥 Community Features
- Find and join local activities (Quests)
- Connect with friends and neighbors
- Event scheduling and reminders
- Social activity tracking

### 🔒 Safety & Care
- Caregiver alerts and monitoring
- Emergency contact management
- Medication reminders
- Fall detection capabilities

### ♿ Accessibility
- Large, readable text (18sp minimum)
- Simple navigation
- High contrast colors
- Voice guidance throughout

## Technical Stack

- **Language**: Kotlin
- **UI**: Jetpack Compose
- **Architecture**: MVVM with Clean Architecture
- **Dependency Injection**: Hilt
- **Backend**: Firebase (Auth, Firestore, Functions)
- **LLM Integration**: OpenAI GPT-4 / Google Gemini
- **Voice**: Android Speech Recognition & TTS

## Project Structure

```
KampungAIQuest/
├── app/
│   ├── src/main/java/com/kampung/aiquest/
│   │   ├── ui/               # UI screens (Compose)
│   │   ├── data/             # Data models and repositories
│   │   ├── domain/           # Business logic
│   │   ├── presentation/     # ViewModels and navigation
│   │   ├── services/         # AI and voice services
│   │   ├── utils/            # Utility classes
│   │   └── di/               # Dependency injection
│   └── src/main/res/         # Resources
└── build.gradle.kts          # Build configuration
```

## Setup Instructions

### Prerequisites
1. Android Studio Arctic Fox or later
2. JDK 17
3. Android SDK 34
4. Firebase project setup
5. API keys for OpenAI or Google Gemini

### Configuration

1. **Clone the repository**
```bash
git clone <repository-url>
cd KampungAIQuest
```

2. **Add Firebase configuration**
- Download `google-services.json` from Firebase Console
- Place it in `app/` directory

3. **Configure API Keys**
In `AICompanionService.kt`, replace with your actual keys:
```kotlin
private const val OPENAI_API_KEY = "YOUR_OPENAI_API_KEY"
private const val GEMINI_API_KEY = "YOUR_GEMINI_API_KEY"
```

4. **Build and run**
```bash
./gradlew assembleDebug
```

## App Screens

1. **Welcome Screen** - Onboarding with community introduction
2. **Dashboard** - Browse and join community activities
3. **Friends** - Manage trusted contacts
4. **Chat** - AI companion with voice interaction
5. **Settings** - Preferences, safety, and privacy controls

## Voice Commands

The AI companion responds to natural language. Examples:
- "Tell me a story"
- "What's the weather like?"
- "I'm feeling lonely"
- "Remind me to take my medicine"
- "Call my daughter"
- "Show me activities nearby"

## Accessibility Features

- **Text Size**: Adjustable from 18sp to 26sp
- **Voice Control**: Complete app navigation via voice
- **High Contrast**: WCAG AAA compliant colors
- **Simple Layout**: Maximum 3-level navigation depth
- **Clear Feedback**: Audio and visual confirmations

## Safety Features

- **Caregiver Alerts**: Automatic notifications for unusual activity
- **Emergency Contacts**: Quick access to help
- **Activity Monitoring**: Optional AI-powered safety checks
- **Privacy Controls**: Granular data sharing settings

## Development Guidelines

### Code Style
- Follow Kotlin coding conventions
- Use Compose for all UI
- Implement accessibility features in every screen
- Test with TalkBack enabled

### Testing
- Unit tests for ViewModels and repositories
- UI tests with Espresso
- Voice recognition testing
- Accessibility testing with elderly users

## Deployment

### Release Checklist
- [ ] Update version in `build.gradle.kts`
- [ ] Test on multiple devices
- [ ] Verify accessibility features
- [ ] Update API keys for production
- [ ] Generate signed APK
- [ ] Submit to Google Play Store

## Performance Targets

- App launch: < 3 seconds
- Voice response: < 2 seconds
- LLM response: < 5 seconds
- Battery usage: < 5% daily
- Offline mode: Core features available

## Support

For issues or questions:
- Create an issue in the repository
- Contact: support@kampungaiquest.com

## License

This project is proprietary software. All rights reserved.

---

**Version**: 1.0.0
**Last Updated**: November 2024
**Status**: Development Complete