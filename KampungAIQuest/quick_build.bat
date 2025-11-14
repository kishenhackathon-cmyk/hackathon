@echo off
echo ========================================
echo   Quick Build - Kampung AI Quest
echo ========================================
echo.
echo Building app...

gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo BUILD SUCCESSFUL!
    echo.
    echo APK location: app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo To install on emulator:
    echo 1. Make sure emulator is running
    echo 2. Run: adb install -r app\build\outputs\apk\debug\app-debug.apk
    echo.
) else (
    echo.
    echo BUILD FAILED - Check error messages above
    echo.
)

pause