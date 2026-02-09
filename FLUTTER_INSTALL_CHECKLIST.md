╔════════════════════════════════════════════════════════════════════════════════╗
║                                                                                ║
║          QUICK FLUTTER INSTALLATION CHECKLIST - Step by Step                  ║
║                                                                                ║
╚════════════════════════════════════════════════════════════════════════════════╝


IMPORTANT: The setup script is waiting for you to install the prerequisites!

If you see the prompt:
  "Press Enter when Flutter is installed:"

That means you need to install Flutter FIRST. Follow this checklist below.

═══════════════════════════════════════════════════════════════════════════════
STEP 1: Download Flutter
═══════════════════════════════════════════════════════════════════════════════

☐ Go to: https://flutter.dev/docs/get-started/install/windows
☐ Scroll to: "Windows"
☐ Click: "Download Flutter SDK for Windows"
☐ Wait for download to complete (600 MB file)
☐ File saves as: flutter_windows_X.X.X-stable.zip (or similar)

═══════════════════════════════════════════════════════════════════════════════
STEP 2: Extract Flutter
═══════════════════════════════════════════════════════════════════════════════

☐ Open File Explorer
☐ Navigate to: C:\ (or create a new drive folder)
☐ Create new folder: src
☐ Inside src, create: flutter folder
   Result: C:\src\flutter

☐ Right-click the downloaded ZIP file
☐ Select: Extract All...
☐ Extract to: C:\src\flutter
☐ Wait for extraction to complete (takes 1-2 minutes)

✓ Result: C:\src\flutter\bin\flutter.bat should exist

═══════════════════════════════════════════════════════════════════════════════
STEP 3: Add Flutter to Windows PATH
═══════════════════════════════════════════════════════════════════════════════

☐ Press Windows Key + X
☐ Click: System
☐ Click: Advanced system settings
☐ Click: Environment Variables
☐ Under "User variables for [YourUsername]"
☐ Click: New...
☐ Variable name: PATH
☐ Variable value: C:\src\flutter\bin
☐ Click: OK, OK, OK

═══════════════════════════════════════════════════════════════════════════════
STEP 4: Close PowerShell and Open a NEW One
═══════════════════════════════════════════════════════════════════════════════

IMPORTANT: Environment changes don't apply to already-open PowerShell!

☐ Close the current PowerShell window completely
☐ Open a new PowerShell window
☐ Verify Flutter is installed:
   flutter --version
   
   Expected output:
   Flutter X.Y.Z • channel stable

═══════════════════════════════════════════════════════════════════════════════
STEP 5: Install Java JDK 17
═══════════════════════════════════════════════════════════════════════════════

☐ Go to: https://www.oracle.com/java/technologies/downloads/
☐ Under "Java SE 17"
☐ Click: "Windows x64 Installer"
☐ Wait for download to complete
☐ Run the installer (.exe file)
☐ Accept the license agreement
☐ Choose installation location: C:\Program Files\Java\jdk-17.x.x
☐ Click through installation

☐ Verify Java is installed:
   java -version
   
   Expected output:
   java version "17.x.x"

═══════════════════════════════════════════════════════════════════════════════
STEP 6: Install Android Studio
═══════════════════════════════════════════════════════════════════════════════

☐ Go to: https://developer.android.com/studio
☐ Click: Download Android Studio
☐ Accept license and wait for download
☐ Run installer
☐ Accept default settings
☐ Complete installation
   
   This will take 10-15 minutes on first run as it downloads Android SDKs

═══════════════════════════════════════════════════════════════════════════════
STEP 7: Complete Flutter Setup
═══════════════════════════════════════════════════════════════════════════════

After all installations above are complete:

☐ Open PowerShell (NEW window if first time)
☐ Navigate to project:
   cd "D:\hackathn part 2\flood-prediction-system"

☐ Run setup script again:
   .\setup_flutter_windows.ps1

☐ The script will now detect Java, Android SDK, etc.
☐ It will guide you through accepting Android licenses
☐ At the end, it will show: "All systems ready for APK building!"

═══════════════════════════════════════════════════════════════════════════════
TROUBLESHOOTING
═══════════════════════════════════════════════════════════════════════════════

Problem: "flutter command not found" even after installation
─────────────────────────────────────────────────────────────
Solution:
1. Make sure C:\src\flutter\bin is in Environment Variables PATH
2. Close PowerShell completely and open a NEW one
3. Verify: flutter --version

Problem: "JAVA_HOME not set" error
──────────────────────────────────
Solution:
1. Install Java JDK 17 (see Step 5)
2. Add JAVA_HOME environment variable:
   Variable name: JAVA_HOME
   Variable value: C:\Program Files\Java\jdk-17.x.x
3. Restart PowerShell
4. Verify: java -version

Problem: Android SDK not detected
──────────────────────────────────
Solution:
1. Install Android Studio (see Step 6)
2. It will auto-configure Android SDK path
3. Run: flutter doctor --android-licenses
4. Type 'y' for each prompt

═══════════════════════════════════════════════════════════════════════════════
ESTIMATED TIME
═══════════════════════════════════════════════════════════════════════════════

Task                          Time
─────────────────────────────────────
1. Download Flutter           5-10 min
2. Extract Flutter            2 min
3. Update PATH                2 min
4. Download Java              5 min
5. Install Java               5 min
6. Download Android Studio    10-20 min
7. Install Android Studio     10-15 min
   (This downloads SDKs)
8. Complete Flutter setup     3-5 min

TOTAL: 45-70 minutes first time

═══════════════════════════════════════════════════════════════════════════════
NEXT STEPS AFTER FLUTTER IS READY
═══════════════════════════════════════════════════════════════════════════════

Once setup_flutter_windows.ps1 completes successfully:

1. Build the APK:
   cd mobile-app
   flutter pub get
   flutter build apk --release

2. Wait for build (5-15 minutes)

3. APK will be at:
   build/app/outputs/apk/release/app-release.apk

4. Install on device:
   flutter install
   
   Or manually copy APK to device via USB/email/cloud storage

═══════════════════════════════════════════════════════════════════════════════
