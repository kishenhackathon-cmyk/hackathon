# 🔧 JAVA_HOME Setup Guide

## 🚀 Quick Setup (Automated)

### Option 1: Batch Script (Recommended)
```bash
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest
setup_java_home.bat
```

### Option 2: PowerShell Script
```powershell
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest

# If you get execution policy error, run:
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process

# Then run the script:
.\setup_java_home.ps1
```

## 🔍 Check Current Java Setup

### Quick Check Commands
```bash
# Check if JAVA_HOME is set
echo %JAVA_HOME%

# Check Java version
java -version

# Check javac (compiler) version
javac -version

# Find where Java is installed
where java
```

## 📝 Manual Setup (If Scripts Don't Work)

### Step 1: Find Java Installation

Common locations to check:
- `C:\Program Files\Android\Android Studio\jbr` ← **Best for Android development**
- `C:\Program Files\Android\Android Studio\jre`
- `C:\Program Files\Java\jdk-17`
- `C:\Program Files\Java\jdk-11`
- `C:\Program Files\OpenJDK\`
- `C:\Program Files\Eclipse Adoptium\`

### Step 2: Set JAVA_HOME Environment Variable

#### Windows 11/10:
1. **Open System Properties**
   - Press `Win + X`, select "System"
   - Click "Advanced system settings"
   - Click "Environment Variables"

2. **Add JAVA_HOME**
   - Under "User variables", click "New"
   - Variable name: `JAVA_HOME`
   - Variable value: `C:\Program Files\Android\Android Studio\jbr` (or your Java path)
   - Click "OK"

3. **Update PATH**
   - Find "Path" in User variables
   - Click "Edit"
   - Click "New"
   - Add: `%JAVA_HOME%\bin`
   - Click "OK"

4. **Apply Changes**
   - Click "OK" on all dialogs
   - **Restart Command Prompt/PowerShell**

### Step 3: Verify Setup
```bash
# Open NEW command prompt
echo %JAVA_HOME%
# Should show: C:\Program Files\Android\Android Studio\jbr

java -version
# Should show: openjdk version "17.0.x"
```

## 🎯 Android Studio Java Setup

### Using Android Studio's Bundled JDK (Easiest)

Android Studio comes with its own JDK. To use it:

1. **Find Android Studio JDK**
   ```
   C:\Program Files\Android\Android Studio\jbr
   ```

2. **Set in Android Studio**
   - File → Project Structure → SDK Location
   - JDK location: Use embedded JDK (recommended)

3. **Set System-Wide**
   ```bash
   setx JAVA_HOME "C:\Program Files\Android\Android Studio\jbr"
   ```

## 📥 Install Java (If Not Found)

### Option 1: Oracle JDK 17 (Official)
- Download: https://www.oracle.com/java/technologies/downloads/#jdk17-windows
- Run installer
- Default path: `C:\Program Files\Java\jdk-17`

### Option 2: OpenJDK 17 (Free)
- Download: https://adoptium.net/temurin/releases/
- Choose: Windows x64 MSI
- Version: 17 LTS
- Run installer

### Option 3: Via Chocolatey
```powershell
# Install Chocolatey first if needed
choco install openjdk17
```

### Option 4: Via Scoop
```powershell
# Install Scoop first if needed
scoop install openjdk17
```

## ✅ Troubleshooting

### Issue: "java is not recognized"
```bash
# Add Java to PATH manually
set PATH=%PATH%;C:\Program Files\Android\Android Studio\jbr\bin

# Then try again
java -version
```

### Issue: "JAVA_HOME is not defined"
```bash
# Set temporarily (current session only)
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr

# Set permanently
setx JAVA_HOME "C:\Program Files\Android\Android Studio\jbr"
```

### Issue: Gradle says "Java 11 required"
Your Java is too old. Need Java 11+:
```bash
# Check version
java -version

# If version < 11, install newer Java
```

### Issue: "Could not find tools.jar"
You have JRE, not JDK. Install JDK instead:
- JRE = Runtime only
- JDK = Development Kit (includes compiler)

## 🔄 Switch Between Java Versions

### Quick Switch Script
Create `switch_java.bat`:
```batch
@echo off
echo Select Java Version:
echo 1. Java 17 (Android Studio)
echo 2. Java 11
echo 3. Java 8

set /p choice=Enter choice:

if %choice%==1 set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
if %choice%==2 set JAVA_HOME=C:\Program Files\Java\jdk-11
if %choice%==3 set JAVA_HOME=C:\Program Files\Java\jdk1.8.0

echo JAVA_HOME set to: %JAVA_HOME%
java -version
```

## 🎯 For Kampung AI Quest Project

### Required Java Version
- **Minimum**: Java 11
- **Recommended**: Java 17 (best compatibility)
- **Maximum**: Java 19 (newer may cause issues)

### Verify Project Compatibility
```bash
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest

# Check Gradle's Java
gradlew.bat --version

# Should show:
# Gradle 8.2
# Kotlin: 1.9.0
# Groovy: 3.0.17
# JVM: 17.0.x
```

## 📊 Quick Reference

| Command | Purpose |
|---------|---------|
| `echo %JAVA_HOME%` | Show JAVA_HOME path |
| `java -version` | Check Java runtime version |
| `javac -version` | Check Java compiler version |
| `where java` | Find Java location |
| `setx JAVA_HOME "path"` | Set JAVA_HOME permanently |
| `set JAVA_HOME=path` | Set JAVA_HOME temporarily |
| `gradlew.bat --version` | Check Gradle's Java |

## ✨ Verification Script

After setup, run this to verify:
```bash
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest
verify_java.bat
```

Should output:
```
JAVA_HOME: C:\Program Files\Android\Android Studio\jbr
openjdk version "17.0.x"
javac 17.0.x
```

---
**Setup complete! Your JAVA_HOME is now configured for Android development.** 🎉