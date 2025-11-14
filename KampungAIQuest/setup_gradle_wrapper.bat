@echo off
echo ========================================
echo   Setting up Gradle Wrapper
echo ========================================
echo.
echo The gradle-wrapper.jar is missing.
echo This script will download and set it up.
echo.

:: Create gradle/wrapper directory
if not exist gradle\wrapper (
    echo Creating gradle\wrapper directory...
    mkdir gradle\wrapper
)

:: Check if we have curl or PowerShell
where curl >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo Downloading gradle-wrapper.jar using curl...
    curl -L https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar -o gradle\wrapper\gradle-wrapper.jar
) else (
    echo Downloading gradle-wrapper.jar using PowerShell...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'"
)

if not exist gradle\wrapper\gradle-wrapper.jar (
    echo.
    echo ERROR: Failed to download gradle-wrapper.jar
    echo.
    echo Manual download instructions:
    echo 1. Go to: https://services.gradle.org/distributions/gradle-8.2-bin.zip
    echo 2. Download and extract the zip file
    echo 3. Copy gradle-8.2\lib\gradle-wrapper-8.2.jar to:
    echo    %CD%\gradle\wrapper\gradle-wrapper.jar
    echo.
    pause
    exit /b 1
)

echo.
echo gradle-wrapper.jar downloaded successfully!
echo.

:: Verify the wrapper works
echo Testing Gradle wrapper...
call gradlew.bat --version

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   Gradle Wrapper Setup Complete!
    echo ========================================
    echo.
    echo You can now build the project:
    echo   gradlew.bat clean assembleDebug
    echo.
) else (
    echo.
    echo Gradle wrapper test failed.
    echo Trying alternative setup...
    echo.

    :: Alternative: Use direct gradle command if available
    where gradle >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo Using system Gradle to create wrapper...
        gradle wrapper --gradle-version 8.2

        echo.
        echo Wrapper created. Try building now:
        echo   gradlew.bat clean assembleDebug
        echo.
    ) else (
        echo.
        echo Please install Gradle manually:
        echo 1. Download: https://gradle.org/releases/
        echo 2. Extract and add to PATH
        echo 3. Run: gradle wrapper --gradle-version 8.2
        echo.
    )
)

pause