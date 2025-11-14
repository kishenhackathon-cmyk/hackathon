@echo off
echo ========================================
echo   Setting up Java Environment
echo ========================================
echo.

set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set PATH=%JAVA_HOME%\bin;%PATH%

echo JAVA_HOME set to: %JAVA_HOME%
echo.
echo Verifying Java installation...
java -version
echo.

echo ========================================
echo   Building Kampung AI Quest
echo ========================================
echo.

echo Step 1: Cleaning previous build...
echo ----------------------------------------
call gradlew.bat clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Clean failed!
    echo Trying with more details...
    call gradlew.bat clean --stacktrace
    pause
    exit /b 1
)
echo Clean successful!
echo.

echo Step 2: Building Debug APK...
echo ----------------------------------------
call gradlew.bat assembleDebug
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Build failed!
    echo.
    echo Trying with more details...
    call gradlew.bat assembleDebug --stacktrace --info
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
echo Next steps:
echo 1. Make sure your Android emulator is running
echo 2. Install the app using: gradlew installDebug
echo    Or manually: adb install app\build\outputs\apk\debug\app-debug.apk
echo.
pause