@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   JAVA_HOME Setup for Android Development
echo ========================================
echo.

:: Check if JAVA_HOME is already set
if defined JAVA_HOME (
    echo Current JAVA_HOME: %JAVA_HOME%
    echo.
    java -version 2>&1
    echo.
    echo JAVA_HOME is already configured.
    echo.
    choice /C YN /M "Do you want to reconfigure JAVA_HOME"
    if !ERRORLEVEL! == 2 goto :check_version
)

echo Searching for Java installations...
echo.

:: Common Java installation paths
set "JAVA_PATHS[0]=C:\Program Files\Java"
set "JAVA_PATHS[1]=C:\Program Files (x86)\Java"
set "JAVA_PATHS[2]=C:\Program Files\Android\Android Studio\jbr"
set "JAVA_PATHS[3]=C:\Program Files\Android\Android Studio\jre"
set "JAVA_PATHS[4]=C:\Program Files\Microsoft\jdk-17"
set "JAVA_PATHS[5]=C:\Program Files\Eclipse Adoptium"
set "JAVA_PATHS[6]=C:\Program Files\OpenJDK"
set "JAVA_PATHS[7]=C:\Program Files\Zulu"
set "JAVA_PATHS[8]=%LOCALAPPDATA%\JetBrains\Toolbox\apps\AndroidStudio\ch-0\*\jbr"

:: Search for Java installations
set FOUND_JAVA=
set JAVA_COUNT=0

echo Found Java installations:
echo.

:: Check Android Studio's bundled JDK first (preferred for Android development)
for %%p in ("C:\Program Files\Android\Android Studio\jbr" "C:\Program Files\Android\Android Studio\jre") do (
    if exist "%%~p\bin\java.exe" (
        set /a JAVA_COUNT+=1
        set "JAVA_OPTION[!JAVA_COUNT!]=%%~p"
        echo [!JAVA_COUNT!] Android Studio JDK: %%~p
        for /f "tokens=3" %%v in ('""%%~p\bin\java.exe" -version 2>&1 | findstr /i version"') do (
            echo     Version: %%v
        )
    )
)

:: Search in Program Files for other Java installations
for %%d in ("%ProgramFiles%\Java\jdk*" "%ProgramFiles%\Java\jre*") do (
    if exist "%%~d\bin\java.exe" (
        set /a JAVA_COUNT+=1
        set "JAVA_OPTION[!JAVA_COUNT!]=%%~d"
        echo [!JAVA_COUNT!] %%~d
        for /f "tokens=3" %%v in ('""%%~d\bin\java.exe" -version 2>&1 | findstr /i version"') do (
            echo     Version: %%v
        )
    )
)

:: Check for OpenJDK installations
for %%d in ("%ProgramFiles%\OpenJDK\*" "%ProgramFiles%\Eclipse Adoptium\*" "%ProgramFiles%\Zulu\*") do (
    if exist "%%~d\bin\java.exe" (
        set /a JAVA_COUNT+=1
        set "JAVA_OPTION[!JAVA_COUNT!]=%%~d"
        echo [!JAVA_COUNT!] %%~d
        for /f "tokens=3" %%v in ('""%%~d\bin\java.exe" -version 2>&1 | findstr /i version"') do (
            echo     Version: %%v
        )
    )
)

:: Check if java is in PATH but JAVA_HOME not set
where java >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    for /f "tokens=*" %%i in ('where java') do (
        set "JAVA_EXE_PATH=%%i"
        :: Get parent directory (remove \bin\java.exe)
        for %%j in ("!JAVA_EXE_PATH:\bin\java.exe=!") do (
            set "PATH_JAVA=%%~j"
            set FOUND_IN_PATH=0
            :: Check if this path is already in our list
            for /L %%k in (1,1,!JAVA_COUNT!) do (
                if "!JAVA_OPTION[%%k]!"=="!PATH_JAVA!" set FOUND_IN_PATH=1
            )
            if !FOUND_IN_PATH!==0 (
                if exist "!PATH_JAVA!\bin\java.exe" (
                    set /a JAVA_COUNT+=1
                    set "JAVA_OPTION[!JAVA_COUNT!]=!PATH_JAVA!"
                    echo [!JAVA_COUNT!] Found in PATH: !PATH_JAVA!
                    for /f "tokens=3" %%v in ('""!PATH_JAVA!\bin\java.exe" -version 2>&1 | findstr /i version"') do (
                        echo     Version: %%v
                    )
                )
            )
        )
        :: Only check first java found in PATH
        goto :done_searching
    )
)

:done_searching
echo.
if !JAVA_COUNT! EQU 0 (
    echo ERROR: No Java installation found!
    echo.
    echo Please install Java 17 or higher:
    echo.
    echo Option 1: Download from Oracle
    echo https://www.oracle.com/java/technologies/downloads/#jdk17-windows
    echo.
    echo Option 2: Download OpenJDK
    echo https://adoptium.net/temurin/releases/
    echo.
    echo Option 3: Install via Android Studio
    echo Android Studio includes a bundled JDK
    echo.
    pause
    exit /b 1
)

:: Let user select Java installation
echo.
if !JAVA_COUNT! GTR 1 (
    echo Enter the number of the Java installation to use [1-%JAVA_COUNT%]:
    set /p JAVA_CHOICE=
) else (
    set JAVA_CHOICE=1
    echo Using the only Java installation found...
)

:: Validate choice
if !JAVA_CHOICE! LSS 1 (
    echo Invalid choice. Using option 1.
    set JAVA_CHOICE=1
)
if !JAVA_CHOICE! GTR !JAVA_COUNT! (
    echo Invalid choice. Using option 1.
    set JAVA_CHOICE=1
)

set "SELECTED_JAVA=!JAVA_OPTION[%JAVA_CHOICE%]!"

echo.
echo Selected: !SELECTED_JAVA!
echo.

:check_version
:: Verify Java version (need Java 11 or higher for Android)
echo Checking Java version...
"!SELECTED_JAVA!\bin\java.exe" -version 2>&1 | findstr /i version
echo.

:: Extract major version
for /f "tokens=3" %%v in ('""!SELECTED_JAVA!\bin\java.exe" -version 2>&1 | findstr /i version"') do (
    set "VERSION=%%v"
)

:: Remove quotes and get major version
set VERSION=!VERSION:"=!
for /f "delims=. tokens=1" %%a in ("!VERSION!") do set MAJOR=%%a

:: For versions like 1.8.0, the major version is 8
if "!MAJOR!"=="1" (
    for /f "delims=. tokens=2" %%a in ("!VERSION!") do set MAJOR=%%a
)

if !MAJOR! LSS 11 (
    echo WARNING: Java version !MAJOR! detected.
    echo Android development requires Java 11 or higher.
    echo Java 17 is recommended for best compatibility.
    echo.
    choice /C YN /M "Continue anyway"
    if !ERRORLEVEL! == 2 (
        echo Setup cancelled.
        pause
        exit /b 1
    )
)

:: Set JAVA_HOME
echo Setting JAVA_HOME to: !SELECTED_JAVA!
echo.

:: Set for current session
set "JAVA_HOME=!SELECTED_JAVA!"

:: Set permanently (user level)
echo Setting JAVA_HOME as user environment variable...
setx JAVA_HOME "!SELECTED_JAVA!" >nul 2>&1

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to set JAVA_HOME permanently.
    echo You may need to run this script as Administrator.
    echo.
    echo Alternatively, set it manually:
    echo   1. Open System Properties
    echo   2. Click Environment Variables
    echo   3. Add new User Variable:
    echo      Name: JAVA_HOME
    echo      Value: !SELECTED_JAVA!
    echo.
    pause
    exit /b 1
)

:: Check if JAVA_HOME\bin is in PATH
echo Checking PATH configuration...
echo !PATH! | findstr /C:"%%JAVA_HOME%%\bin" >nul
if %ERRORLEVEL% NEQ 0 (
    echo Adding JAVA_HOME\bin to PATH...

    :: Get current user PATH
    for /f "tokens=2*" %%a in ('reg query "HKCU\Environment" /v PATH 2^>nul') do set "USER_PATH=%%b"

    :: Add JAVA_HOME\bin if not present
    if defined USER_PATH (
        setx PATH "!USER_PATH!;%%JAVA_HOME%%\bin" >nul 2>&1
    ) else (
        setx PATH "%%JAVA_HOME%%\bin" >nul 2>&1
    )

    echo PATH updated successfully.
) else (
    echo PATH already contains JAVA_HOME\bin
)

echo.
echo ========================================
echo   JAVA_HOME Setup Complete!
echo ========================================
echo.
echo JAVA_HOME is now set to:
echo !SELECTED_JAVA!
echo.
echo Java version:
"!SELECTED_JAVA!\bin\java.exe" -version 2>&1 | findstr /i version
echo.
echo IMPORTANT: You need to restart your command prompt
echo or Android Studio for the changes to take effect.
echo.
echo To verify setup in a new command prompt:
echo   echo %%JAVA_HOME%%
echo   java -version
echo.

:: Create verification script
echo @echo off > verify_java.bat
echo echo JAVA_HOME: %%JAVA_HOME%% >> verify_java.bat
echo echo. >> verify_java.bat
echo java -version >> verify_java.bat
echo echo. >> verify_java.bat
echo javac -version >> verify_java.bat
echo pause >> verify_java.bat

echo Created verify_java.bat to check Java configuration.
echo.
pause