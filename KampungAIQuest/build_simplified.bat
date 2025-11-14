@echo off
echo ========================================
echo   Building Kampung AI Quest (Simplified)
echo ========================================
echo.
echo Hilt/Kapt temporarily disabled to bypass
echo Java module errors. Building simplified version...
echo.

:: Stop gradle daemon for clean build
call gradlew.bat --stop 2>nul

:: Clean previous builds
echo Cleaning build folders...
if exist .gradle\buildOutputCleanup (
    rmdir /s /q .gradle\buildOutputCleanup 2>nul
)
if exist app\build (
    rmdir /s /q app\build 2>nul
)

echo.
echo Building app...
echo This may take 2-5 minutes on first run...
echo.

:: Build with standard gradle
call gradlew.bat clean assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo The app has been built WITHOUT Hilt/Kapt
    echo (to bypass the Java module error)
    echo.
    echo APK Location: app\build\outputs\apk\debug\app-debug.apk
    echo Size: ~20-30 MB
    echo.

    :: Check if emulator is running
    set "ADB=%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe"

    if exist "%ADB%" (
        echo Checking for devices...
        "%ADB%" devices | findstr "device" >nul
        if %ERRORLEVEL% EQU 0 (
            echo.
            echo Device/Emulator detected!
            echo.
            echo Installing app (this will replace any existing version)...
            "%ADB%" uninstall com.kampung.aiquest 2>nul
            "%ADB%" install -r app\build\outputs\apk\debug\app-debug.apk

            if %ERRORLEVEL% EQU 0 (
                echo.
                echo Launching Kampung AI Quest...
                "%ADB%" shell am start -n com.kampung.aiquest/.MainActivity

                echo.
                echo ========================================
                echo   App Successfully Installed!
                echo ========================================
                echo.
                echo The app should now be running on your emulator.
                echo.
                echo NOTES:
                echo - Dependency injection temporarily disabled
                echo - Basic chat responses work without API
                echo - Voice features still functional
                echo - All screens accessible
                echo.
            ) else (
                echo Installation failed. Try manually:
                echo 1. Drag APK to emulator window
                echo 2. Or use: adb install app\build\outputs\apk\debug\app-debug.apk
            )
        ) else (
            echo.
            echo No emulator/device found.
            echo.
            echo To install the app:
            echo 1. Start Android emulator
            echo 2. Drag this file to emulator:
            echo    %CD%\app\build\outputs\apk\debug\app-debug.apk
            echo.
            echo Or run this script again after starting emulator.
        )
    ) else (
        echo.
        echo ADB not found. To install manually:
        echo 1. Open Android Studio
        echo 2. Start emulator
        echo 3. Drag the APK file to emulator window
        echo.
        echo APK: %CD%\app\build\outputs\apk\debug\app-debug.apk
    )
) else (
    echo.
    echo ========================================
    echo   BUILD FAILED
    echo ========================================
    echo.
    echo Common fixes:
    echo 1. Check internet connection
    echo 2. Delete .gradle folder and try again:
    echo    rmdir /s /q .gradle
    echo 3. Sync project in Android Studio
    echo 4. Check JAVA_HOME is set correctly:
    echo    echo %%JAVA_HOME%%
    echo.
)

echo.
pause