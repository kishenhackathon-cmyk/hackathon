@echo off
echo ========================================
echo   Kampung AI Quest - Launch App
echo ========================================
echo.

set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set ADB_PATH=C:\Users\Hacker7\AppData\Local\Android\Sdk\platform-tools
set PATH=%JAVA_HOME%\bin;%ADB_PATH%;%PATH%

cd /d "C:\Users\Hacker7\Documents\POC\KampungAIQuest"

echo Step 1: Checking for connected Android devices...
echo ----------------------------------------
adb devices
echo.

echo If no emulator is shown above, please:
echo 1. Open Android Studio
echo 2. Go to Tools - AVD Manager
echo 3. Click the Play button on your virtual device
echo 4. Wait for it to fully boot
echo 5. Then run this script again
echo.
pause
echo.

echo Step 2: Installing Kampung AI Quest...
echo ----------------------------------------
adb install -r app\build\outputs\apk\debug\app-debug.apk

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Installation failed! Trying with Gradle...
    call gradlew.bat installDebug
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo ERROR: Could not install the app.
        echo Please make sure your emulator is running.
        pause
        exit /b 1
    )
)

echo.
echo Step 3: Launching Kampung AI Quest...
echo ----------------------------------------
adb shell am start -n com.kampung.aiquest/.MainActivity

echo.
echo ========================================
echo   APP LAUNCHED SUCCESSFULLY!
echo ========================================
echo.
echo You should now see Kampung AI Quest running on your emulator!
echo.
echo What you should see:
echo - Welcome screen with "Kampung AI Quest" title
echo - "Welcome to Your AI Companion" subtitle
echo - A "Get Started" button
echo - Elderly-friendly large text and simple design
echo.
echo After clicking "Get Started":
echo - Permission requests (microphone, location, etc.)
echo - Main dashboard with chat, friends, and quests options
echo.
echo To stop the app: Press the Home or Back button on the emulator
echo To uninstall: adb uninstall com.kampung.aiquest
echo.
pause