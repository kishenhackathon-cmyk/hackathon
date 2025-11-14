# PowerShell script to download Gradle wrapper

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Downloading Gradle Wrapper" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Create directories
$wrapperDir = "gradle\wrapper"
if (!(Test-Path $wrapperDir)) {
    Write-Host "Creating $wrapperDir directory..."
    New-Item -ItemType Directory -Force -Path $wrapperDir | Out-Null
}

# Gradle wrapper JAR URL (Gradle 8.2)
$wrapperUrl = "https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar"
$wrapperJar = "$wrapperDir\gradle-wrapper.jar"

# Alternative URLs to try
$alternativeUrls = @(
    "https://raw.githubusercontent.com/gradle/gradle/v8.2.0/gradle/wrapper/gradle-wrapper.jar",
    "https://github.com/gradle/gradle/blob/v8.2.0/gradle/wrapper/gradle-wrapper.jar?raw=true",
    "https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.2/gradle-wrapper-8.2.jar"
)

Write-Host "Downloading gradle-wrapper.jar..." -ForegroundColor Yellow

# Try to download
$downloaded = $false

try {
    # Try primary URL
    Write-Host "Trying primary URL..."
    Invoke-WebRequest -Uri $wrapperUrl -OutFile $wrapperJar -UseBasicParsing
    $downloaded = $true
    Write-Host "Downloaded successfully!" -ForegroundColor Green
} catch {
    Write-Host "Primary URL failed, trying alternatives..." -ForegroundColor Yellow

    # Try alternative URLs
    foreach ($url in $alternativeUrls) {
        try {
            Write-Host "Trying: $url"
            Invoke-WebRequest -Uri $url -OutFile $wrapperJar -UseBasicParsing
            $downloaded = $true
            Write-Host "Downloaded successfully!" -ForegroundColor Green
            break
        } catch {
            Write-Host "Failed: $_" -ForegroundColor Red
        }
    }
}

if (!$downloaded) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  Failed to Download Automatically" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Manual download instructions:" -ForegroundColor Yellow
    Write-Host "1. Open browser and go to:" -ForegroundColor White
    Write-Host "   https://services.gradle.org/distributions/gradle-8.2-bin.zip" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "2. Download and extract the ZIP file" -ForegroundColor White
    Write-Host ""
    Write-Host "3. Copy the gradle-wrapper.jar from:" -ForegroundColor White
    Write-Host "   gradle-8.2\lib\gradle-wrapper-8.2.jar" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "4. To this location:" -ForegroundColor White
    Write-Host "   $PWD\gradle\wrapper\gradle-wrapper.jar" -ForegroundColor Cyan
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Verify file exists and has content
if ((Test-Path $wrapperJar) -and ((Get-Item $wrapperJar).Length -gt 0)) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  Gradle Wrapper Ready!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "File created: $wrapperJar" -ForegroundColor White
    Write-Host "Size: $((Get-Item $wrapperJar).Length / 1KB) KB" -ForegroundColor Gray
    Write-Host ""
    Write-Host "You can now build the project:" -ForegroundColor Yellow
    Write-Host "  .\gradlew.bat clean assembleDebug" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host "Error: File not created properly" -ForegroundColor Red
}

Read-Host "Press Enter to exit"