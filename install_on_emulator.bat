@echo off
echo ========================================
echo   Kampung AI Quest - Install on Emulator
echo ========================================
echo.

set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set PATH=%JAVA_HOME%\bin;%PATH%

cd /d "C:\Users\Hacker7\Documents\POC\KampungAIQuest"

echo Checking for connected devices/emulators...
echo ----------------------------------------
adb devices

echo.
echo Installing Kampung AI Quest on emulator...
echo ----------------------------------------

REM Try to install using gradlew
echo Method 1: Using Gradle...
call gradlew.bat installDebug
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   APP INSTALLED SUCCESSFULLY!
    echo ========================================
    echo.
    echo The app has been installed on your emulator.
    echo Look for "Kampung AI Quest" in the app drawer.
    echo.
    pause
    exit /b 0
)

echo.
echo Method 1 failed. Trying Method 2...
echo.

REM Try direct APK install
echo Method 2: Direct APK installation...
adb install -r app\build\outputs\apk\debug\app-debug.apk
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   APP INSTALLED SUCCESSFULLY!
    echo ========================================
    echo.
    echo The app has been installed on your emulator.
    echo Look for "Kampung AI Quest" in the app drawer.
    echo.
    echo To launch the app from command line:
    echo adb shell am start -n com.kampung.aiquest/.MainActivity
    echo.
    pause
    exit /b 0
)

echo.
echo ========================================
echo   INSTALLATION FAILED
echo ========================================
echo.
echo Please ensure:
echo 1. Your Android emulator is running
echo 2. ADB is properly configured
echo 3. The APK was built successfully
echo.
echo You can manually install the APK located at:
echo app\build\outputs\apk\debug\app-debug.apk
echo.
pause