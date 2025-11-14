@echo off
echo ========================================
echo   Direct Build (Without Gradle Wrapper)
echo ========================================
echo.
echo This will build using system Gradle or
echo Android Studio's Gradle...
echo.

:: Try to find Gradle in common locations
set GRADLE_CMD=

:: Check if gradle is in PATH
where gradle >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    set GRADLE_CMD=gradle
    echo Found gradle in PATH
    goto :build
)

:: Check Android Studio's Gradle
if exist "%LOCALAPPDATA%\Android\gradle" (
    for /d %%i in ("%LOCALAPPDATA%\Android\gradle\gradle-*") do (
        if exist "%%i\bin\gradle.bat" (
            set GRADLE_CMD=%%i\bin\gradle.bat
            echo Found Android Studio Gradle: %%i
            goto :build
        )
    )
)

:: Check Program Files
if exist "C:\Program Files\Android\Android Studio\gradle" (
    for /d %%i in ("C:\Program Files\Android\Android Studio\gradle\gradle-*") do (
        if exist "%%i\bin\gradle.bat" (
            set GRADLE_CMD=%%i\bin\gradle.bat
            echo Found Android Studio Gradle: %%i
            goto :build
        )
    )
)

:: Check Gradle home
if defined GRADLE_HOME (
    if exist "%GRADLE_HOME%\bin\gradle.bat" (
        set GRADLE_CMD=%GRADLE_HOME%\bin\gradle.bat
        echo Found Gradle at GRADLE_HOME
        goto :build
    )
)

:: If no Gradle found
if "%GRADLE_CMD%"=="" (
    echo ========================================
    echo   Gradle Not Found
    echo ========================================
    echo.
    echo Option 1: Install Gradle
    echo   1. Download: https://gradle.org/releases/
    echo   2. Choose version 8.2 or 8.3
    echo   3. Extract to C:\gradle
    echo   4. Add C:\gradle\bin to PATH
    echo.
    echo Option 2: Use Android Studio
    echo   1. Open the project in Android Studio
    echo   2. Click Build -^> Rebuild Project
    echo   3. Or click the green Run button
    echo.
    echo Option 3: Fix Gradle Wrapper
    echo   Run: setup_gradle_wrapper.bat
    echo.
    pause
    exit /b 1
)

:build
echo.
echo Using Gradle: %GRADLE_CMD%
echo.

:: Set JAVA_HOME if not set
if not defined JAVA_HOME (
    echo Setting JAVA_HOME...
    if exist "C:\Program Files\Android\Android Studio\jbr" (
        set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
    ) else if exist "C:\Program Files\Java\jdk-17" (
        set JAVA_HOME=C:\Program Files\Java\jdk-17
    ) else if exist "C:\Program Files\Java\jdk-11" (
        set JAVA_HOME=C:\Program Files\Java\jdk-11
    )
    echo JAVA_HOME: %JAVA_HOME%
)

echo.
echo Cleaning old build...
"%GRADLE_CMD%" clean

echo.
echo Building APK...
echo This may take 3-5 minutes on first run...
echo.

"%GRADLE_CMD%" assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo APK created at: app\build\outputs\apk\debug\app-debug.apk
    echo.

    :: Try to install
    if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" (
        "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" devices | findstr "device" >nul
        if %ERRORLEVEL% EQU 0 (
            echo Installing on device...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r app\build\outputs\apk\debug\app-debug.apk

            echo Launching app...
            "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" shell am start -n com.kampung.aiquest/.MainActivity
        ) else (
            echo No device found. Start emulator and run again.
        )
    )
) else (
    echo.
    echo BUILD FAILED
    echo Check error messages above.
)

echo.
pause