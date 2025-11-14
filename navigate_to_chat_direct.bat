@echo off
echo Navigating directly to Chat Screen...

REM Force navigate to chat screen using deep link
"C:\Users\Hacker7\AppData\Local\Android\Sdk\platform-tools\adb.exe" -s emulator-5556 shell am start -n com.kampung.aiquest/.MainActivity -e "android.intent.extra.TEXT" "chat"

timeout /t 2 /nobreak > nul

echo.
echo ===========================================
echo  CHAT SCREEN SHOULD NOW BE VISIBLE!
echo ===========================================
echo.
echo Look for:
echo 1. "Companion" title at the top with robot icon
echo 2. Welcome message "Hello Margaret, It's lovely to see you today!"
echo 3. Microphone icon instruction
echo 4. Suggestion chips like "Tell me a story", "What's the weather?"
echo.
echo At the BOTTOM you should see a different navigation bar with:
echo [Home] [Activities] [Community] [Assistant (Microphone)]
echo.
echo The 4th icon (Assistant) with the microphone is what you tap to start voice!
echo.
pause