@echo off
echo ========================================
echo   Kampung AI Quest - Build Script
echo ========================================
echo.

cd /d "C:\Users\Hacker7\Documents\POC\KampungAIQuest"

echo Step 1: Cleaning previous build...
echo ----------------------------------------
call gradlew.bat clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Clean failed!
    pause
    exit /b 1
)
echo Clean successful!
echo.

echo Step 2: Building the app...
echo ----------------------------------------
call gradlew.bat assembleDebug
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Build failed!
    echo.
    echo Trying to get more details...
    call gradlew.bat assembleDebug --stacktrace
    pause
    exit /b 1
)

echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo The APK has been generated at:
echo app\build\outputs\apk\debug\app-debug.apk
echo.
echo To install on emulator:
echo 1. Make sure your emulator is running
echo 2. Run: adb install app\build\outputs\apk\debug\app-debug.apk
echo.
echo Or use: gradlew installDebug
echo.
pause