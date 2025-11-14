# Kampung AI Quest - Build Instructions

## Prerequisites Setup

### 1. Install Android Studio
- Download Android Studio from https://developer.android.com/studio
- Install Android SDK 34 (API Level 34)
- Install Android Build Tools 34.0.0

### 2. Configure JDK
- Ensure JDK 17 is installed
- Set JAVA_HOME environment variable

### 3. Firebase Setup
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project named "KampungAIQuest"
3. Enable the following services:
   - Authentication (Email/Password)
   - Cloud Firestore
   - Cloud Storage
   - Cloud Functions

4. Add Android app:
   - Package name: `com.kampung.aiquest`
   - App nickname: Kampung AI Quest
   - Download `google-services.json`
   - Place it in `app/` directory

### 4. API Keys Configuration

#### OpenAI API Key (Option 1)
1. Visit https://platform.openai.com/api-keys
2. Create a new API key
3. Add to `AICompanionService.kt`:
```kotlin
private const val OPENAI_API_KEY = "sk-your-actual-key-here"
```

#### Google Gemini API Key (Option 2)
1. Visit https://makersuite.google.com/app/apikey
2. Create a new API key
3. Add to `AICompanionService.kt`:
```kotlin
private const val GEMINI_API_KEY = "your-gemini-key-here"
```

## Build Steps

### 1. Clone and Setup
```bash
# Navigate to the project
cd KampungAIQuest

# Copy local.properties template
cp local.properties.example local.properties

# Edit local.properties with your SDK path
# Update: sdk.dir=YOUR_ANDROID_SDK_PATH
```

### 2. Sync Project
```bash
# Sync Gradle files
./gradlew sync

# Download dependencies
./gradlew dependencies
```

### 3. Build Debug APK
```bash
# Build debug version
./gradlew assembleDebug

# The APK will be in: app/build/outputs/apk/debug/app-debug.apk
```

### 4. Install on Device/Emulator
```bash
# Install on connected device
./gradlew installDebug

# Or use ADB directly
adb install app/build/outputs/apk/debug/app-debug.apk
```

## Running in Android Studio

1. **Open Project**
   - File → Open → Select `KampungAIQuest` folder
   - Wait for Gradle sync to complete

2. **Configure Emulator**
   - Tools → AVD Manager
   - Create Virtual Device
   - Recommended: Pixel 6, API 34, with Google Play Services

3. **Run Application**
   - Select device/emulator
   - Click "Run" button (green play icon)
   - Or press Shift+F10

## Common Issues & Solutions

### Issue: Gradle sync failed
**Solution:**
```bash
# Clear Gradle cache
./gradlew clean
./gradlew --stop
rm -rf ~/.gradle/caches
```

### Issue: Firebase not connecting
**Solution:**
- Verify `google-services.json` is in `app/` directory
- Check Firebase project settings match package name
- Ensure internet connectivity

### Issue: Voice recognition not working
**Solution:**
- Grant microphone permissions in app settings
- Ensure Google App is installed and updated
- Check device language settings

### Issue: Build failed with memory error
**Solution:**
Add to `gradle.properties`:
```properties
org.gradle.jvmargs=-Xmx4096m -XX:MaxPermSize=1024m
```

## Testing the App

### 1. First Launch
- Grant all requested permissions
- Complete onboarding flow
- Test voice interaction

### 2. Key Features to Test
- [ ] Voice assistant responds to "Hey Kampung"
- [ ] Dashboard loads community activities
- [ ] Friends list displays contacts
- [ ] Chat interface accepts voice input
- [ ] Settings save properly

### 3. Voice Commands to Try
- "Hello, how are you?"
- "Tell me a story"
- "What's the weather like?"
- "Show me activities nearby"
- "I'm feeling lonely"

## Release Build

### 1. Generate Signing Key
```bash
keytool -genkey -v -keystore kampung-release.keystore \
        -alias kampung -keyalg RSA -keysize 2048 -validity 10000
```

### 2. Configure Signing
Add to `app/build.gradle.kts`:
```kotlin
signingConfigs {
    create("release") {
        storeFile = file("../kampung-release.keystore")
        storePassword = "your-password"
        keyAlias = "kampung"
        keyPassword = "your-password"
    }
}
```

### 3. Build Release APK
```bash
./gradlew assembleRelease
```

## Troubleshooting Checklist

- [ ] Android SDK 34 installed
- [ ] JDK 17 configured
- [ ] google-services.json present
- [ ] API keys configured
- [ ] Internet connection active
- [ ] Emulator has Google Play Services
- [ ] All permissions granted

## Support

For build issues:
1. Check the [README](README.md)
2. Review Android Studio logs: View → Tool Windows → Build
3. Run with verbose logging: `./gradlew build --info`

## Next Steps

After successful build:
1. Test all screens thoroughly
2. Verify voice interaction works
3. Check Firebase data syncing
4. Test with different text sizes
5. Validate accessibility features

---
**Last Updated**: November 2024
**Build Version**: 1.0.0