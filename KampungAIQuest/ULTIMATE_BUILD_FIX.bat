@echo off
echo =====================================
echo   ULTIMATE BUILD FIX for Kampung AI Quest
echo =====================================
echo.
echo This script will fix ALL build issues:
echo - Missing Gradle wrapper
echo - Java configuration
echo - Build the app
echo.
pause

:: Step 1: Check/Create gradle wrapper
echo.
echo [1] Checking Gradle wrapper...
if not exist gradle\wrapper\gradle-wrapper.jar (
    echo Gradle wrapper missing! Downloading...
    if not exist gradle\wrapper mkdir gradle\wrapper

    :: Try PowerShell download
    powershell -Command "try { Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host 'Downloaded successfully' -ForegroundColor Green } catch { Write-Host 'Download failed' -ForegroundColor Red }"

    if not exist gradle\wrapper\gradle-wrapper.jar (
        echo.
        echo MANUAL DOWNLOAD REQUIRED:
        echo 1. Download: https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar
        echo 2. Save to: %CD%\gradle\wrapper\gradle-wrapper.jar
        echo 3. Run this script again
        echo.
        pause
        exit /b 1
    )
) else (
    echo Gradle wrapper found!
)

:: Step 2: Check Java
echo.
echo [2] Checking Java...
if not defined JAVA_HOME (
    echo Setting JAVA_HOME...
    if exist "C:\Program Files\Android\Android Studio\jbr" (
        set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"
    ) else if exist "C:\Program Files\Java\jdk-17" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-17"
    ) else if exist "C:\Program Files\Java\jdk-11" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-11"
    ) else (
        echo WARNING: Java not found. Build may fail.
    )
)
echo JAVA_HOME: %JAVA_HOME%

:: Step 3: Clean old builds
echo.
echo [3] Cleaning old builds...
if exist .gradle\buildOutputCleanup rmdir /s /q .gradle\buildOutputCleanup 2>nul
if exist app\build rmdir /s /q app\build 2>nul

:: Step 4: Test wrapper
echo.
echo [4] Testing Gradle wrapper...
call gradlew.bat --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Gradle wrapper not working. Trying direct gradle...

    :: Try to find system gradle
    where gradle >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo Using system Gradle...
        gradle clean assembleDebug
        goto :check_build
    ) else (
        echo.
        echo ERROR: Cannot run Gradle!
        echo.
        echo Please try:
        echo 1. Open project in Android Studio
        echo 2. Android Studio will fix Gradle automatically
        echo 3. Click Build -^> Rebuild Project
        echo.
        pause
        exit /b 1
    )
) else (
    echo Gradle wrapper working!
)

:: Step 5: Build the app
echo.
echo [5] Building Kampung AI Quest...
echo This may take 3-5 minutes...
echo.

call gradlew.bat clean assembleDebug --no-daemon

:check_build
if %ERRORLEVEL% EQU 0 (
    echo.
    echo =====================================
    echo   BUILD SUCCESSFUL!
    echo =====================================
    echo.
    echo APK Location: app\build\outputs\apk\debug\app-debug.apk
    echo.

    :: Try to install
    if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" (
        echo [6] Checking for emulator/device...
        "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" devices | findstr "device" >nul
        if %ERRORLEVEL% EQU 0 (
            echo Device found! Installing...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" uninstall com.kampung.aiquest 2>nul
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r app\build\outputs\apk\debug\app-debug.apk

            if %ERRORLEVEL% EQU 0 (
                echo.
                echo [7] Launching app...
                "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" shell am start -n com.kampung.aiquest/.MainActivity

                echo.
                echo =====================================
                echo   APP IS RUNNING!
                echo =====================================
                echo.
                echo Look for the Kampung icon on your emulator
            )
        ) else (
            echo.
            echo No device found.
            echo.
            echo To install:
            echo 1. Start Android emulator
            echo 2. Drag this file to emulator:
            echo    %CD%\app\build\outputs\apk\debug\app-debug.apk
        )
    )
) else (
    echo.
    echo =====================================
    echo   BUILD FAILED - Troubleshooting
    echo =====================================
    echo.
    echo Try these fixes:
    echo.
    echo 1. Open in Android Studio:
    echo    - File -^> Open -^> Select KampungAIQuest folder
    echo    - Android Studio will auto-fix most issues
    echo    - Click Build -^> Rebuild Project
    echo.
    echo 2. Manual Gradle wrapper fix:
    echo    - Download: https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar
    echo    - Save to: gradle\wrapper\gradle-wrapper.jar
    echo.
    echo 3. Install Java 11 (most compatible):
    echo    - Download: https://adoptium.net/temurin/releases/?version=11
    echo    - Install and run this script again
    echo.
)

echo.
pause