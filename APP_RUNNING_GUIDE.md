# Kampung AI Quest - Running App Guide

## How to See Your App Running

### Step 1: Start Android Emulator

1. **Open Android Studio**
2. **Click on Device Manager** (phone icon in top-right toolbar) or go to **Tools → AVD Manager**
3. **Click the green Play button** (▶) next to your virtual device
4. **Wait for emulator to fully boot** (you'll see Android home screen)

### Step 2: Install and Run the App

**Option A: Use the Script (Easiest)**
- Double-click `run_kampung_app.bat` in your POC folder
- The script will automatically install and launch the app

**Option B: Manual Installation**
1. Open Command Prompt
2. Navigate to: `cd C:\Users\Hacker7\Documents\POC\KampungAIQuest`
3. Run: `gradlew installDebug`
4. Find "Kampung AI Quest" in the emulator's app drawer and tap to open

### Step 3: What You'll See When App is Running

## Screen Flow

### 1. **Splash Screen** (2 seconds)
- Purple gradient background
- "Kampung AI Quest" logo
- Loading animation

### 2. **Welcome Screen** (First screen you'll interact with)
```
┌─────────────────────────────┐
│                             │
│    [App Icon]               │
│                             │
│    Kampung AI Quest         │
│                             │
│  Welcome to Your            │
│  AI Companion               │
│                             │
│  Your friendly companion    │
│  for daily adventures       │
│                             │
│   [Get Started Button]      │
│                             │
└─────────────────────────────┘
```
- Large, readable text (elderly-friendly)
- Purple color scheme
- Single prominent button

### 3. **Permission Requests** (After clicking Get Started)
The app will request:
- Microphone (for voice chat)
- Camera (for future features)
- Location (for local activities)
- Notifications (for reminders)

### 4. **Main Dashboard**
```
┌─────────────────────────────┐
│  Good Morning, User    ☰   │
├─────────────────────────────┤
│                             │
│  How are you feeling today? │
│                             │
│  ┌─────────┐  ┌─────────┐  │
│  │  Chat   │  │ Friends │  │
│  │   💬    │  │   👥    │  │
│  └─────────┘  └─────────┘  │
│                             │
│  Today's Quests             │
│  ┌───────────────────────┐  │
│  │ 🌅 Morning Walk       │  │
│  │ ⏰ 8:00 AM           │  │
│  └───────────────────────┘  │
│  ┌───────────────────────┐  │
│  │ 💊 Medication Time    │  │
│  │ ⏰ 10:00 AM          │  │
│  └───────────────────────┘  │
│                             │
└─────────────────────────────┘
```

### 5. **AI Chat Screen** (When you tap Chat)
```
┌─────────────────────────────┐
│  ← AI Companion        🔊   │
├─────────────────────────────┤
│                             │
│  ┌───────────────────────┐  │
│  │ Hello! How can I help │  │
│  │ you today?            │  │
│  └───────────────────────┘  │
│                             │
│  Quick Suggestions:         │
│  [How are you?] [Weather]  │
│  [Tell story] [Activities] │
│                             │
│├─────────────────────────────┤
│  Type a message...      🎤  │
└─────────────────────────────┘
```
- Tap microphone (🎤) to speak
- AI responds with text and voice
- Large, clear text bubbles

### 6. **Navigation Bar** (Bottom)
```
┌─────────────────────────────┐
│  🏠        💬        ⚙️     │
│ Home     Chat    Settings   │
└─────────────────────────────┘
```

## How to Interact with the App

### Voice Chat Feature
1. Tap the **microphone button** in chat
2. Speak your message clearly
3. The app will convert speech to text
4. AI companion responds with both text and voice

### Test Conversations
Try saying:
- "Hello" → AI responds with warm greeting
- "How's the weather?" → Gets weather-related response
- "I'm feeling lonely" → Receives empathetic response
- "Tell me a story" → AI shares a brief story

### Current Features Working
✅ Welcome flow
✅ Navigation between screens
✅ Chat interface with mock AI responses
✅ Voice input (requires permission)
✅ Text-to-speech responses
✅ Friends list display
✅ Settings page
✅ Quest/activity cards

## Troubleshooting

### If you don't see the app:
1. Check if emulator is fully booted
2. Look in app drawer (swipe up from bottom)
3. Search for "Kampung AI Quest"

### If app crashes:
1. Check Android Studio Logcat for errors
2. Make sure all permissions are granted
3. Try uninstalling and reinstalling:
   ```
   adb uninstall com.kampung.aiquest
   gradlew installDebug
   ```

### To see app logs:
```bash
adb logcat | grep -i kampung
```

### To take screenshots:
- Press camera button in emulator toolbar
- Or: `adb shell screencap /sdcard/screenshot.png`
- Then: `adb pull /sdcard/screenshot.png`

## Visual Indicators the App is Running

1. **App appears in recent apps** (square button on emulator)
2. **"Kampung AI Quest" shown in status bar** when active
3. **Notification may appear** for background services
4. **Purple-themed UI** is visible
5. **Large text and buttons** optimized for elderly users

## Next Steps

Once you see the app running:
1. Test all navigation paths
2. Try voice commands in chat
3. Check responsive design by rotating emulator
4. Test all permission flows
5. Verify Firebase connection (check Firebase Console)

---

**Remember:** The app currently uses mock responses instead of real API calls. To enable real AI responses, you'll need to verify the API keys are working and Firebase is properly configured.