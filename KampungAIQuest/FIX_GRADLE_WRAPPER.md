# ✅ Fix: Gradle Wrapper Missing

## The Error
```
Error: Could not find or load main class org.gradle.wrapper.GradleWrapperMain
Caused by: java.lang.ClassNotFoundException
```

This means the `gradle-wrapper.jar` file is missing from the project.

## 🚀 Quick Fix Solutions

### Solution 1: Automated Setup (Recommended)
```bash
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest
setup_gradle_wrapper.bat
```
This will download and install the gradle wrapper automatically.

### Solution 2: PowerShell Download
```powershell
cd C:\Users\Hacker7\Documents\POC\KampungAIQuest
powershell -ExecutionPolicy Bypass -File download_gradle_wrapper.ps1
```

### Solution 3: Manual Download

1. **Download the JAR directly:**
   - [Click here to download gradle-wrapper.jar](https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar)
   - Or copy this URL: `https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar`

2. **Place the file here:**
   ```
   KampungAIQuest\
   └── gradle\
       └── wrapper\
           └── gradle-wrapper.jar   <-- Put file here
   ```

3. **Verify it works:**
   ```bash
   gradlew.bat --version
   ```

### Solution 4: Use Android Studio

1. **Open Android Studio**
2. **File → Open** → Select `KampungAIQuest` folder
3. Android Studio will detect missing wrapper
4. Click **"Generate Gradle wrapper"** when prompted
5. Or: **File → Settings → Build → Gradle** → Check "Use default Gradle wrapper"

### Solution 5: Build Without Wrapper
If the wrapper won't work, build directly:
```bash
build_direct.bat
```
This uses system Gradle instead of the wrapper.

## 📦 Alternative: Full Gradle Installation

If nothing works, install Gradle manually:

1. **Download Gradle 8.2:**
   - https://gradle.org/releases/
   - Choose: gradle-8.2-bin.zip

2. **Extract to:** `C:\gradle-8.2`

3. **Add to PATH:**
   ```bash
   setx PATH "%PATH%;C:\gradle-8.2\bin"
   ```

4. **Build directly:**
   ```bash
   gradle clean assembleDebug
   ```

## 🎯 One-Line PowerShell Fix

Run this in PowerShell (as admin):
```powershell
New-Item -ItemType Directory -Force -Path gradle\wrapper; Invoke-WebRequest -Uri "https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar" -OutFile "gradle\wrapper\gradle-wrapper.jar"
```

## ✅ After Fixing

Once the gradle-wrapper.jar is in place:
```bash
# Test wrapper
gradlew.bat --version

# Build the app
gradlew.bat clean assembleDebug
# OR use simplified build
build_simplified.bat
```

## 📝 Files Created to Help

- `setup_gradle_wrapper.bat` - Automated fix
- `download_gradle_wrapper.ps1` - PowerShell downloader
- `build_direct.bat` - Build without wrapper
- `build_simplified.bat` - Build with Hilt disabled

## Still Having Issues?

The gradle-wrapper.jar is just 60KB. If download fails:
1. Ask someone to share their gradle-wrapper.jar
2. Download Gradle full distribution and extract the JAR
3. Use Android Studio which handles this automatically

---
**Just run `setup_gradle_wrapper.bat` and the problem will be fixed!** 🎉