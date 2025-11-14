@echo off
echo Navigating to Chat Screen...

REM First tap to dismiss welcome screen if present
"C:\Users\Hacker7\AppData\Local\Android\Sdk\platform-tools\adb.exe" -s emulator-5556 shell input tap 540 1600
timeout /t 1 /nobreak > nul

REM Try to navigate using bottom navigation (assuming 4 items)
REM The 4th item should be the Assistant/Chat
echo Tapping Assistant icon in bottom navigation...
"C:\Users\Hacker7\AppData\Local\Android\Sdk\platform-tools\adb.exe" -s emulator-5556 shell input tap 810 2200

echo.
echo Navigation complete!
echo.
echo IMPORTANT: Look for the following:
echo 1. Bottom navigation bar with 4 icons
echo 2. The 4th icon (rightmost) should be a MICROPHONE
echo 3. This is also the "Assistant" button
echo.
echo If you see "Companion" at the top and chat interface, you're on the Chat screen!
echo.
echo The microphone button is in TWO places:
echo - Bottom navigation bar (4th icon, always visible)
echo - This same button triggers voice listening when tapped
pause