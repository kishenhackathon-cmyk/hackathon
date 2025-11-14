@echo off
echo ========================================
echo   Starting Android Emulator
echo ========================================
echo.

set EMULATOR_PATH=%LOCALAPPDATA%\Android\Sdk\emulator\emulator.exe

if not exist "%EMULATOR_PATH%" (
    echo ERROR: Emulator not found at %EMULATOR_PATH%
    echo Please ensure Android SDK is installed.
    pause
    exit /b 1
)

echo Available emulators:
echo.
"%EMULATOR_PATH%" -list-avds

echo.
echo Enter the name of the emulator to start (from list above):
echo Or press Enter to start the first available emulator
set /p AVD_NAME=

if "%AVD_NAME%"=="" (
    echo Starting first available emulator...
    for /f "tokens=*" %%i in ('"%EMULATOR_PATH%" -list-avds') do (
        set AVD_NAME=%%i
        goto :start_emulator
    )
)

:start_emulator
echo.
echo Starting emulator: %AVD_NAME%
echo This may take a few minutes on first launch...
echo.
start "Android Emulator" "%EMULATOR_PATH%" -avd %AVD_NAME%

echo Emulator starting in background.
echo Wait for it to fully boot, then run build_and_run.bat
echo.
pause