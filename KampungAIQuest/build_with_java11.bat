@echo off
echo ========================================
echo   Building with Java 11 (Most Compatible)
echo ========================================
echo.

:: Check for Java 11 installations
set JAVA11_PATH=

if exist "C:\Program Files\Java\jdk-11" (
    set "JAVA11_PATH=C:\Program Files\Java\jdk-11"
) else if exist "C:\Program Files\Eclipse Adoptium\jdk-11" (
    set "JAVA11_PATH=C:\Program Files\Eclipse Adoptium\jdk-11"
) else if exist "C:\Program Files\OpenJDK\jdk-11" (
    set "JAVA11_PATH=C:\Program Files\OpenJDK\jdk-11"
) else if exist "C:\Program Files (x86)\Java\jdk-11" (
    set "JAVA11_PATH=C:\Program Files (x86)\Java\jdk-11"
) else if exist "C:\Program Files\Android\Android Studio\jbr" (
    :: Use Android Studio's JDK as fallback
    set "JAVA11_PATH=C:\Program Files\Android\Android Studio\jbr"
    echo Using Android Studio JDK (should work fine)
)

if "%JAVA11_PATH%"=="" (
    echo ========================================
    echo   Java 11 Not Found - Installing Guide
    echo ========================================
    echo.
    echo Java 11 is the most compatible version for Android development.
    echo.
    echo To install Java 11:
    echo.
    echo 1. Go to: https://adoptium.net/temurin/releases/?version=11
    echo 2. Download: Windows x64 MSI installer
    echo 3. Install with default settings
    echo 4. Run this script again
    echo.
    echo Alternative: Use Android Studio's bundled JDK:
    echo   set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
    echo   gradlew.bat assembleDebug
    echo.
    pause
    exit /b 1
)

echo Found compatible Java at: %JAVA11_PATH%
echo.

:: Stop Gradle daemon to ensure clean build
echo Stopping Gradle daemon...
call gradlew.bat --stop 2>nul

echo.
echo Cleaning previous builds...
call gradlew.bat clean 2>nul

echo.
echo Building with Java 11...
echo This may take 2-5 minutes...
echo.

:: Build with specific Java home
call gradlew.bat assembleDebug -Dorg.gradle.java.home="%JAVA11_PATH%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo APK Location: app\build\outputs\apk\debug\app-debug.apk
    echo.

    :: Offer to install
    if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" (
        "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" devices | findstr "device" >nul
        if %ERRORLEVEL% EQU 0 (
            echo Installing on emulator/device...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r app\build\outputs\apk\debug\app-debug.apk

            echo.
            echo Launching Kampung AI Quest...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" shell am start -n com.kampung.aiquest/.MainActivity

            echo.
            echo App should now be running!
        ) else (
            echo No device/emulator detected.
            echo Start an emulator and run this script again to install.
        )
    )
) else (
    echo.
    echo BUILD FAILED
    echo.
    echo Try these fixes:
    echo 1. Delete .gradle folder and try again
    echo 2. Check internet connection
    echo 3. Run: gradlew.bat build --stacktrace
    echo    (to see detailed error)
)

echo.
pause