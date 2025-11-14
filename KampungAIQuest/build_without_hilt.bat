@echo off
echo ========================================
echo   Building WITHOUT Hilt (Temporary Fix)
echo ========================================
echo.
echo This will build the app without Hilt/Kapt
echo to bypass the Java module error.
echo.

:: Stop gradle daemon
call gradlew.bat --stop

:: Clean everything
echo Cleaning build folders...
rmdir /s /q .gradle 2>nul
rmdir /s /q app\build 2>nul

echo.
echo Building without Hilt...
echo.

:: Build without kapt (bypasses the module error)
call gradlew.bat assembleDebug -x kaptDebugKotlin -x kaptReleaseKotlin -x hiltJavaCompileDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo APK created at: app\build\outputs\apk\debug\app-debug.apk
    echo.

    :: Install if ADB available
    if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" (
        echo Installing on device/emulator...
        "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r app\build\outputs\apk\debug\app-debug.apk

        echo Launching app...
        "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" shell am start -n com.kampung.aiquest/.MainActivity
    )
) else (
    echo Build failed. See errors above.
)

echo.
pause