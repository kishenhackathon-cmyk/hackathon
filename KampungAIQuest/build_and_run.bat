@echo off
echo ========================================
echo   Kampung AI Quest - Build & Install
echo ========================================
echo.

echo [1] Cleaning previous builds...
call gradlew.bat clean

echo.
echo [2] Building the app...
call gradlew.bat assembleDebug

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Build failed! Check the error messages above.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo [3] Build successful! APK created at:
echo app\build\outputs\apk\debug\app-debug.apk
echo.

REM Check if ADB is available
set ADB_PATH=%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe

if not exist "%ADB_PATH%" (
    echo ERROR: ADB not found at %ADB_PATH%
    echo Please ensure Android SDK is installed.
    pause
    exit /b 1
)

echo [4] Checking for connected devices...
"%ADB_PATH%" devices

echo.
echo [5] Installing app on device/emulator...
"%ADB_PATH%" install -r app\build\outputs\apk\debug\app-debug.apk

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Installation failed!
    echo Make sure:
    echo   1. Emulator is running or device is connected
    echo   2. USB debugging is enabled
    echo   3. Run 'adb devices' to check connection
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo [6] Launching the app...
"%ADB_PATH%" shell am start -n com.kampung.aiquest/.MainActivity

echo.
echo ========================================
echo   App successfully installed and launched!
echo ========================================
echo.
pause