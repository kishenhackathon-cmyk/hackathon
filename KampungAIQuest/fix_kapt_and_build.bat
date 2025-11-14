@echo off
echo ========================================
echo   Fixing Kotlin KAPT Module Issues
echo ========================================
echo.
echo This will fix Java module access errors
echo.

echo Step 1: Stopping Gradle daemon...
call gradlew.bat --stop

echo.
echo Step 2: Cleaning build and cache...
if exist .gradle (
    echo Removing .gradle folder...
    rmdir /s /q .gradle 2>nul
)
if exist app\build (
    echo Removing app\build folder...
    rmdir /s /q app\build 2>nul
)

echo.
echo Step 3: Setting up Java compatibility...
if not defined JAVA_HOME (
    echo Setting JAVA_HOME...
    if exist "C:\Program Files\Android\Android Studio\jbr" (
        set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"
    ) else if exist "C:\Program Files\Java\jdk-17" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-17"
    ) else if exist "C:\Program Files\Java\jdk-11" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-11"
    )
)

echo Using JAVA_HOME: %JAVA_HOME%

echo.
echo Step 4: Building with fixed module exports...
echo This may take 3-5 minutes on first run...
echo.

call gradlew.bat clean assembleDebug --no-daemon --refresh-dependencies

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo   Alternative Fix - Using Java 11
    echo ========================================
    echo.
    echo The build failed. Trying with Java 11 compatibility...

    :: Try to find Java 11
    if exist "C:\Program Files\Java\jdk-11" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-11"
        echo Using Java 11: %JAVA_HOME%
        call gradlew.bat clean assembleDebug --no-daemon -Dorg.gradle.java.home="%JAVA_HOME%"
    ) else (
        echo.
        echo Java 11 not found. To fix this issue:
        echo.
        echo Option 1: Install Java 11 (recommended)
        echo   Download from: https://adoptium.net/temurin/releases/?version=11
        echo.
        echo Option 2: Use Android Studio's bundled JDK
        echo   Set JAVA_HOME to: C:\Program Files\Android\Android Studio\jbr
        echo.
    )
) else (
    echo.
    echo ========================================
    echo   BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo The KAPT module issue has been fixed!
    echo APK created at: app\build\outputs\apk\debug\app-debug.apk
    echo.

    :: Check for ADB and offer to install
    if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" (
        echo Install on emulator? (Y/N)
        choice /C YN /T 10 /D N
        if errorlevel 2 goto :end
        if errorlevel 1 (
            echo.
            echo Installing app...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r app\build\outputs\apk\debug\app-debug.apk

            echo.
            echo Launching app...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" shell am start -n com.kampung.aiquest/.MainActivity
        )
    )
)

:end
echo.
pause