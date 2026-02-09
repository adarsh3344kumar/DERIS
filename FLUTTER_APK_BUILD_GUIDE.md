╔════════════════════════════════════════════════════════════════════════════════╗
║                                                                                ║
║           📱 FLUTTER APK BUILD GUIDE - COMPLETE INSTRUCTIONS 📱               ║
║                                                                                ║
║              Build Android APK for Flood Prediction Mobile App                ║
║                                                                                ║
╚════════════════════════════════════════════════════════════════════════════════╝


⚠️ COMMON ISSUE: "flutter: The term 'flutter' is not recognized"
═══════════════════════════════════════════════════════════════════════════════

This means Flutter is NOT installed or NOT in your system PATH.

Solution: Follow the installation steps below ⬇️


═══════════════════════════════════════════════════════════════════════════════
STEP 1: INSTALL FLUTTER (Windows)
═══════════════════════════════════════════════════════════════════════════════

1. Download Flutter SDK
   ─────────────────────
   Go to: https://flutter.dev/docs/get-started/install/windows
   
   Click: "Download Flutter SDK for Windows"
   
   This downloads a ZIP file (about 600MB)

2. Extract Flutter
   ────────────────
   Unzip the downloaded file to: C:\src\flutter
   
   (Or any location without spaces in the path)

3. Add Flutter to PATH
   ────────────────────
   
   A. Open Environment Variables:
      - Press: Windows Key + X
      - Click: System
      - Click: Advanced system settings
      - Click: Environment Variables
   
   B. Under "User variables", click "New":
      Variable name:  PATH
      Variable value: C:\src\flutter\bin
      
   C. Click OK on all dialogs

4. Close and Reopen PowerShell
   ────────────────────────────
   Close all PowerShell windows and open a new one.

5. Verify Installation
   ────────────────────
   In PowerShell, run:
   flutter --version
   
   Expected output:
   Flutter X.Y.Z • channel stable • https://github.com/flutter/flutter.git
   Framework • Dart X.Y.Z
   Engine • dart-defines • ...


═══════════════════════════════════════════════════════════════════════════════
STEP 2: INSTALL ANDROID SDK (Required for APK)
═══════════════════════════════════════════════════════════════════════════════

Flutter needs the Android SDK to build APKs.

Option 1: Android Studio (Complete)
───────────────────────────────────

1. Download Android Studio from: https://developer.android.com/studio

2. Run installer and follow prompts

3. During installation, select:
   ✓ Android SDK
   ✓ Android SDK Platform
   ✓ Android Virtual Device

4. After installation, Android Studio will download SDK files (takes 5-10 mins)

5. Verify in PowerShell:
   flutter doctor
   
   Should show:
   ✓ Android SDK installed
   ✓ Android Studio installed


Option 2: Command Line Tools Only (Minimal)
────────────────────────────────────────────

1. Go to: https://developer.android.com/studio
   Scroll down to "Command line tools only"

2. Download and extract to: C:\Android\cmdline-tools

3. Set environment variable:
   Variable name:  ANDROID_HOME
   Variable value: C:\Android

4. Accept licenses:
   PowerShell:
   & $env:ANDROID_HOME/cmdline-tools/bin/sdkmanager --licenses
   
   Type "y" for each prompt

5. Verify:
   flutter doctor


═══════════════════════════════════════════════════════════════════════════════
STEP 3: INSTALL JAVA (Required)
═══════════════════════════════════════════════════════════════════════════════

Flutter needs Java to build APKs.

1. Download Java:
   Go to: https://www.oracle.com/java/technologies/downloads/
   
   Download: JDK 17 (Latest LTS) - Windows x64 Installer

2. Run installer:
   Accept defaults
   Install to: C:\Program Files\Java\jdk-17.x.x

3. Set environment variable:
   Variable name:  JAVA_HOME
   Variable value: C:\Program Files\Java\jdk-17.x.x

4. Add Java to PATH:
   Variable name:  PATH
   Variable value: C:\Program Files\Java\jdk-17.x.x\bin
   (Add this in addition to Flutter path)

5. Verify:
   PowerShell:
   java -version
   
   Expected: java version "17.x.x"


═══════════════════════════════════════════════════════════════════════════════
STEP 4: RUN FLUTTER DOCTOR
═══════════════════════════════════════════════════════════════════════════════

In PowerShell:

flutter doctor

This checks all requirements. Output should look like:

✓ Flutter (Channel stable, X.Y.Z, on Windows)
✓ Android toolchain (Android SDK version X.Y)
✓ Android Studio (version X.Y)
✓ Android licenses (accepting)
✓ Java (version 17.x)
✓ VS Code (if installed)

If you see ✗ symbols, run:
flutter doctor --android-licenses
And accept all licenses by typing "y"


═══════════════════════════════════════════════════════════════════════════════
STEP 5: BUILD THE APK
═══════════════════════════════════════════════════════════════════════════════

Now you're ready to build!

1. Navigate to mobile app:
   PowerShell:
   cd "D:\hackathn part 2\flood-prediction-system\mobile-app"

2. Get dependencies:
   flutter pub get

3. Build APK (Release):
   flutter build apk --release

4. Wait for build (5-15 minutes first time)

   Expected output at end:
   ✓ Built build/app/outputs/apk/release/app-release.apk (XX.X MiB)

5. Find your APK:
   build/app/outputs/apk/release/app-release.apk

SUCCESS! 🎉


═══════════════════════════════════════════════════════════════════════════════
BUILD VARIANTS - DIFFERENT BUILD OPTIONS
═══════════════════════════════════════════════════════════════════════════════

Debug Build (for testing, faster)
──────────────────────────────────
flutter build apk --debug
Output: build/app/outputs/apk/debug/app-debug.apk
Size: Larger (XX MB)
Speed: Faster build (1-2 minutes)
Use: Testing on physical device

Release Build (for distribution, optimized)
────────────────────────────────────────────
flutter build apk --release
Output: build/app/outputs/apk/release/app-release.apk
Size: Smaller (XX MB)
Speed: Slower build (5-15 minutes)
Use: Google Play Store or distribution

Split APKs (by CPU architecture)
─────────────────────────────────
flutter build apk --release --split-per-abi

Creates:
- app-armeabi-v7a-release.apk (smaller, older devices)
- app-arm64-v8a-release.apk (larger, modern devices)

Use: Optimize for app store size


═══════════════════════════════════════════════════════════════════════════════
INSTALL APK ON DEVICE
═══════════════════════════════════════════════════════════════════════════════

After successful build:

Option 1: Using Flutter (Easiest)
─────────────────────────────────
Connect Android device to USB, then:
flutter install

Option 2: Manual Install
────────────────────────
1. Copy APK file to device via:
   - Email
   - USB transfer
   - Cloud storage (Google Drive, Dropbox)

2. On device:
   - Open file manager
   - Navigate to APK file
   - Tap to install
   - Allow "Install from unknown sources" if needed

Option 3: Using adb
───────────────────
adb install build/app/outputs/apk/release/app-release.apk


═══════════════════════════════════════════════════════════════════════════════
TROUBLESHOOTING
═══════════════════════════════════════════════════════════════════════════════

Problem: "flutter command not found"
───────────────────────────────────
Solution:
  1. Verify Flutter is installed: C:\src\flutter\bin should exist
  2. Add to PATH (see Step 1.3 above)
  3. Restart PowerShell
  4. Run: flutter --version

Problem: "Android SDK not found"
────────────────────────────────
Solution:
  1. Install Android Studio (Option 1 in Step 2)
  2. Run: flutter doctor
  3. Run: flutter doctor --android-licenses
  4. Type "y" to accept all

Problem: "JAVA_HOME not set"
─────────────────────────────
Solution:
  1. Install Java (Step 3)
  2. Set JAVA_HOME environment variable
  3. Restart PowerShell
  4. Verify: java -version

Problem: "Gradle build failed"
─────────────────────────────
Solution 1: Clean build
  flutter clean
  flutter pub get
  flutter build apk --release

Solution 2: Update dependencies
  flutter pub upgrade

Solution 3: Check Java version
  java -version (should be 11+)

Problem: "Build times out or crashes"
────────────────────────────────────
Solution:
  1. Increase RAM available to Gradle:
     Set environment variable:
     GRADLE_OPTS=-Xmx4096m
  
  2. Or use debug build (faster):
     flutter build apk --debug

Problem: "CPU support error (ABIs)"
──────────────────────────────────
Solution: Build with split APKs
  flutter build apk --release --split-per-abi

Problem: "App crashes when installing"
─────────────────────────────────────
Solution:
  1. Check minimum SDK version in pubspec.yaml
  2. Device must be Android 21+ for this app
  3. Try: flutter clean && flutter pub get && flutter build apk


═══════════════════════════════════════════════════════════════════════════════
ADVANCED: SIGNING FOR GOOGLE PLAY
═══════════════════════════════════════════════════════════════════════════════

To upload to Google Play Store, you need a signed APK.

1. Create keystore:
   keytool -genkey -v -keystore C:\key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

2. Create key.properties:
   Create: android/key.properties
   Content:
   storePassword=your_password
   keyPassword=your_password
   keyAlias=key
   storeFile=C:/key.jks

3. Update android/app/build.gradle:
   Add in signingConfigs section (already may be there)

4. Build signed APK:
   flutter build apk --release

See: https://flutter.dev/docs/deployment/android


═══════════════════════════════════════════════════════════════════════════════
NEXT STEPS
═══════════════════════════════════════════════════════════════════════════════

After APK is built:

1. Test on device:
   flutter install

2. Verify app works:
   - Check API connectivity
   - Test dashboard view
   - Verify sensor data display

3. For distribution:
   - Use release APK (app-release.apk)
   - Can distribute via:
     → Google Play Store
     → Direct APK sharing
     → Samsung Galaxy Store
     → Amazon Appstore

4. Monitor app:
   flutter logs
   (Shows app debug output)


═══════════════════════════════════════════════════════════════════════════════
QUICK REFERENCE
═══════════════════════════════════════════════════════════════════════════════

Install Flutter:
  1. Download from flutter.dev
  2. Extract to C:\src\flutter
  3. Add to PATH: C:\src\flutter\bin
  4. Restart PowerShell

Verify setup:
  flutter doctor

Build APK:
  cd mobile-app
  flutter pub get
  flutter build apk --release

Find APK:
  build/app/outputs/apk/release/app-release.apk

Install on device:
  flutter install

Troubleshoot:
  flutter doctor
  flutter clean
  flutter pub get

═══════════════════════════════════════════════════════════════════════════════
