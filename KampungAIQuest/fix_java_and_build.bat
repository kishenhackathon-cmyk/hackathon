@echo off
echo ========================================
echo   Kampung AI Quest - Java Fix & Build
echo ========================================
echo.
echo This script will:
echo   1. Check/Setup JAVA_HOME
echo   2. Build the app
echo   3. Install on emulator
echo.
pause

:: Check if JAVA_HOME is set
if not defined JAVA_HOME (
    echo JAVA_HOME not found. Setting it up...
    echo.

    :: Try Android Studio's JDK first
    if exist "C:\Program Files\Android\Android Studio\jbr\bin\java.exe" (
        set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"
        echo Found Android Studio JDK
    ) else if exist "C:\Program Files\Android\Android Studio\jre\bin\java.exe" (
        set "JAVA_HOME=C:\Program Files\Android\Android Studio\jre"
        echo Found Android Studio JRE
    ) else if exist "C:\Program Files\Java\jdk-17\bin\java.exe" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-17"
        echo Found JDK 17
    ) else if exist "C:\Program Files\Java\jdk-11\bin\java.exe" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-11"
        echo Found JDK 11
    ) else (
        echo ERROR: No Java installation found!
        echo Please run setup_java_home.bat first
        pause
        exit /b 1
    )

    echo Setting JAVA_HOME to: %JAVA_HOME%
    setx JAVA_HOME "%JAVA_HOME%" >nul 2>&1
    echo.
)

echo Current JAVA_HOME: %JAVA_HOME%
echo.

:: Verify Java works
"%JAVA_HOME%\bin\java.exe" -version 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java not working properly
    echo Please run setup_java_home.bat
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Building Kampung AI Quest
echo ========================================
echo.

:: Clean previous builds
echo Cleaning old builds...
call gradlew.bat clean 2>nul

:: Build the app
echo Building app (this may take 2-5 minutes)...
call gradlew.bat assembleDebug

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo   Build Failed - Troubleshooting
    echo ========================================
    echo.
    echo Trying to fix common issues...
    echo.

    :: Try with local Java
    echo Attempting build with local Java settings...
    call gradlew.bat assembleDebug -Dorg.gradle.java.home="%JAVA_HOME%"

    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo Build still failing. Common fixes:
        echo.
        echo 1. Check internet connection (for downloading dependencies)
        echo 2. Run: gradlew.bat --refresh-dependencies
        echo 3. Delete .gradle folder and try again
        echo 4. Check JAVA_HOME_SETUP_GUIDE.md for manual setup
        echo.
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo   Build Successful!
echo ========================================
echo.
echo APK created at: app\build\outputs\apk\debug\app-debug.apk
echo.

:: Check for ADB
set "ADB_PATH=%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe"

if not exist "%ADB_PATH%" (
    echo Android SDK not found.
    echo The APK has been built successfully.
    echo.
    echo To install manually:
    echo 1. Open Android Studio
    echo 2. Run the emulator
    echo 3. Drag the APK file to the emulator window
    echo.
    echo APK Location: %CD%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    pause
    exit /b 0
)

:: Check for running emulator
echo Checking for emulator/device...
"%ADB_PATH%" devices | findstr "device" >nul
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo No emulator/device found.
    echo.
    echo Please:
    echo 1. Start Android Studio
    echo 2. Open AVD Manager (phone icon in toolbar)
    echo 3. Start an emulator
    echo 4. Run this script again
    echo.
    echo Or drag the APK to the emulator:
    echo %CD%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    pause
    exit /b 0
)

:: Install the app
echo.
echo Installing app on device...
"%ADB_PATH%" uninstall com.kampung.aiquest 2>nul
"%ADB_PATH%" install -r app\build\outputs\apk\debug\app-debug.apk

if %ERRORLEVEL% NEQ 0 (
    echo Installation failed. Trying alternative method...
    "%ADB_PATH%" install app\build\outputs\apk\debug\app-debug.apk
)

:: Launch the app
echo.
echo Launching Kampung AI Quest...
"%ADB_PATH%" shell am start -n com.kampung.aiquest/.MainActivity

echo.
echo ========================================
echo   Success! App is running
echo ========================================
echo.
echo The app should now be open on your emulator.
echo Look for the green Kampung icon.
echo.
echo First time setup:
echo - Grant microphone permission for voice chat
echo - Grant location permission for activities
echo - Grant notification permission for alerts
echo.
pause