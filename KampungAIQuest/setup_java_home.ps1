# PowerShell script to set up JAVA_HOME for Android Development
# Run this script as Administrator for best results

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  JAVA_HOME Setup for Android Development" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Function to test Java version
function Test-JavaVersion {
    param($JavaPath)
    try {
        $output = & "$JavaPath\bin\java.exe" -version 2>&1
        $versionLine = $output | Select-String -Pattern 'version'
        if ($versionLine) {
            $version = $versionLine.ToString() -replace '.*version "([^"]+)".*', '$1'
            return $version
        }
    } catch {
        return $null
    }
}

# Check current JAVA_HOME
if ($env:JAVA_HOME) {
    Write-Host "Current JAVA_HOME: $env:JAVA_HOME" -ForegroundColor Yellow
    $currentVersion = Test-JavaVersion $env:JAVA_HOME
    if ($currentVersion) {
        Write-Host "Current Java version: $currentVersion" -ForegroundColor Green
        Write-Host ""
        $reconfigure = Read-Host "Do you want to reconfigure JAVA_HOME? (Y/N)"
        if ($reconfigure -ne 'Y' -and $reconfigure -ne 'y') {
            Write-Host "Keeping current JAVA_HOME configuration." -ForegroundColor Green
            exit 0
        }
    }
}

Write-Host "Searching for Java installations..." -ForegroundColor Cyan
Write-Host ""

# Common Java installation paths
$searchPaths = @(
    "${env:ProgramFiles}\Android\Android Studio\jbr",
    "${env:ProgramFiles}\Android\Android Studio\jre",
    "${env:ProgramFiles}\Java\jdk*",
    "${env:ProgramFiles}\Java\jre*",
    "${env:ProgramFiles}\OpenJDK\*",
    "${env:ProgramFiles}\Eclipse Adoptium\*",
    "${env:ProgramFiles}\Microsoft\jdk-*",
    "${env:ProgramFiles}\Zulu\*",
    "${env:ProgramFiles(x86)}\Java\jdk*",
    "${env:ProgramFiles(x86)}\Java\jre*"
)

$javaInstallations = @()

# Search for Java installations
foreach ($searchPath in $searchPaths) {
    $paths = Get-ChildItem -Path $searchPath -ErrorAction SilentlyContinue
    foreach ($path in $paths) {
        if (Test-Path "$path\bin\java.exe") {
            $version = Test-JavaVersion $path
            if ($version) {
                $javaInstallations += @{
                    Path = $path.FullName
                    Version = $version
                    Name = $path.Name
                }
            }
        }
    }
}

# Check if java is in PATH
$javaInPath = Get-Command java -ErrorAction SilentlyContinue
if ($javaInPath) {
    $javaExePath = $javaInPath.Source
    $javaHome = Split-Path (Split-Path $javaExePath -Parent) -Parent
    if (Test-Path "$javaHome\bin\java.exe") {
        $version = Test-JavaVersion $javaHome
        if ($version) {
            $alreadyListed = $false
            foreach ($installation in $javaInstallations) {
                if ($installation.Path -eq $javaHome) {
                    $alreadyListed = $true
                    break
                }
            }
            if (-not $alreadyListed) {
                $javaInstallations += @{
                    Path = $javaHome
                    Version = $version
                    Name = "Java in PATH"
                }
            }
        }
    }
}

# Display found installations
if ($javaInstallations.Count -eq 0) {
    Write-Host "ERROR: No Java installation found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Java 17 or higher:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: Download from Oracle" -ForegroundColor Cyan
    Write-Host "https://www.oracle.com/java/technologies/downloads/#jdk17-windows"
    Write-Host ""
    Write-Host "Option 2: Download OpenJDK from Adoptium" -ForegroundColor Cyan
    Write-Host "https://adoptium.net/temurin/releases/"
    Write-Host ""
    Write-Host "Option 3: Install via Android Studio" -ForegroundColor Cyan
    Write-Host "Android Studio includes a bundled JDK"
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Found Java installations:" -ForegroundColor Green
Write-Host ""

for ($i = 0; $i -lt $javaInstallations.Count; $i++) {
    $num = $i + 1
    Write-Host "[$num] $($javaInstallations[$i].Path)" -ForegroundColor Cyan
    Write-Host "    Version: $($javaInstallations[$i].Version)" -ForegroundColor Gray

    # Check if it's Android Studio JDK (preferred)
    if ($javaInstallations[$i].Path -like "*Android Studio*") {
        Write-Host "    (Recommended for Android Development)" -ForegroundColor Green
    }
}

Write-Host ""

# Select Java installation
if ($javaInstallations.Count -eq 1) {
    $selection = 1
    Write-Host "Using the only Java installation found..." -ForegroundColor Yellow
} else {
    do {
        $selection = Read-Host "Enter the number of the Java installation to use [1-$($javaInstallations.Count)]"
        $selection = [int]$selection
    } while ($selection -lt 1 -or $selection -gt $javaInstallations.Count)
}

$selectedJava = $javaInstallations[$selection - 1].Path
$selectedVersion = $javaInstallations[$selection - 1].Version

Write-Host ""
Write-Host "Selected: $selectedJava" -ForegroundColor Green
Write-Host "Version: $selectedVersion" -ForegroundColor Green
Write-Host ""

# Check version compatibility
$majorVersion = [int]($selectedVersion -split '\.')[0]
if ($selectedVersion -match '^1\.(\d+)') {
    $majorVersion = [int]$Matches[1]
}

if ($majorVersion -lt 11) {
    Write-Host "WARNING: Java version $majorVersion detected." -ForegroundColor Yellow
    Write-Host "Android development requires Java 11 or higher." -ForegroundColor Yellow
    Write-Host "Java 17 is recommended for best compatibility." -ForegroundColor Yellow
    Write-Host ""
    $continue = Read-Host "Continue anyway? (Y/N)"
    if ($continue -ne 'Y' -and $continue -ne 'y') {
        Write-Host "Setup cancelled." -ForegroundColor Red
        exit 1
    }
}

# Set JAVA_HOME
Write-Host "Setting JAVA_HOME to: $selectedJava" -ForegroundColor Cyan
Write-Host ""

try {
    # Set for current session
    $env:JAVA_HOME = $selectedJava

    # Set permanently (user level)
    [System.Environment]::SetEnvironmentVariable("JAVA_HOME", $selectedJava, [System.EnvironmentVariableTarget]::User)
    Write-Host "JAVA_HOME set successfully (User level)" -ForegroundColor Green

    # Check if we can set system-wide (requires admin)
    $isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

    if ($isAdmin) {
        $setSystemWide = Read-Host "Set JAVA_HOME system-wide? (Y/N)"
        if ($setSystemWide -eq 'Y' -or $setSystemWide -eq 'y') {
            [System.Environment]::SetEnvironmentVariable("JAVA_HOME", $selectedJava, [System.EnvironmentVariableTarget]::Machine)
            Write-Host "JAVA_HOME set successfully (System level)" -ForegroundColor Green
        }
    }

    # Update PATH if needed
    Write-Host ""
    Write-Host "Checking PATH configuration..." -ForegroundColor Cyan

    $userPath = [System.Environment]::GetEnvironmentVariable("PATH", [System.EnvironmentVariableTarget]::User)
    $javaHomeBin = "%JAVA_HOME%\bin"

    if ($userPath -notlike "*$javaHomeBin*") {
        Write-Host "Adding %JAVA_HOME%\bin to PATH..." -ForegroundColor Yellow

        if ($userPath) {
            $newPath = "$userPath;$javaHomeBin"
        } else {
            $newPath = $javaHomeBin
        }

        [System.Environment]::SetEnvironmentVariable("PATH", $newPath, [System.EnvironmentVariableTarget]::User)
        Write-Host "PATH updated successfully" -ForegroundColor Green
    } else {
        Write-Host "PATH already contains %JAVA_HOME%\bin" -ForegroundColor Green
    }

} catch {
    Write-Host "ERROR: Failed to set environment variables" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "You may need to set JAVA_HOME manually:" -ForegroundColor Yellow
    Write-Host "1. Open System Properties" -ForegroundColor Gray
    Write-Host "2. Click Environment Variables" -ForegroundColor Gray
    Write-Host "3. Add new User Variable:" -ForegroundColor Gray
    Write-Host "   Name: JAVA_HOME" -ForegroundColor Gray
    Write-Host "   Value: $selectedJava" -ForegroundColor Gray
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  JAVA_HOME Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "JAVA_HOME is now set to:" -ForegroundColor Cyan
Write-Host "$selectedJava" -ForegroundColor White
Write-Host ""
Write-Host "Java version:" -ForegroundColor Cyan
& "$selectedJava\bin\java.exe" -version
Write-Host ""
Write-Host "IMPORTANT:" -ForegroundColor Yellow
Write-Host "- Restart your command prompt or PowerShell for changes to take effect" -ForegroundColor White
Write-Host "- Restart Android Studio if it's currently running" -ForegroundColor White
Write-Host ""
Write-Host "To verify setup in a new terminal:" -ForegroundColor Cyan
Write-Host '  echo $env:JAVA_HOME' -ForegroundColor Gray
Write-Host '  java -version' -ForegroundColor Gray
Write-Host ""

# Create verification script
$verifyScript = @"
Write-Host "JAVA_HOME: `$env:JAVA_HOME" -ForegroundColor Cyan
Write-Host ""
java -version
Write-Host ""
javac -version
Write-Host ""
Read-Host "Press Enter to exit"
"@

$verifyScript | Out-File -FilePath "verify_java.ps1" -Encoding UTF8
Write-Host "Created verify_java.ps1 to check Java configuration." -ForegroundColor Green

Write-Host ""
Read-Host "Press Enter to exit"