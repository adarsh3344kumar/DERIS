# FLUTTER SETUP AUTOMATION SCRIPT (Windows)
# Automatically installs Flutter, Android SDK, Java for APK building

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Flutter & Android SDK Setup" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "NOTE: Run as Administrator for best results" -ForegroundColor Yellow
    Write-Host "Right-click PowerShell and select 'Run as administrator'" -ForegroundColor Gray
    Write-Host ""
}

# ============== CHECK PREREQUISITES ============== #

Write-Host "[1] Checking Prerequisites..." -ForegroundColor Yellow
Write-Host ""

$prerequisitesMet = $true

# Check Flutter
if (Get-Command flutter -ErrorAction SilentlyContinue) {
    $flutterVersion = flutter --version
    Write-Host "OK: Flutter is installed" -ForegroundColor Green
    Write-Host "    $flutterVersion" -ForegroundColor Gray
}
else {
    Write-Host "MISSING: Flutter is NOT installed" -ForegroundColor Red
    $prerequisitesMet = $false
}

# Check Java
if (Get-Command java -ErrorAction SilentlyContinue) {
    $javaVersion = java -version 2>&1 | Select-Object -First 1
    Write-Host "OK: Java is installed" -ForegroundColor Green
    Write-Host "    $javaVersion" -ForegroundColor Gray
}
else {
    Write-Host "MISSING: Java is NOT installed" -ForegroundColor Red
    $prerequisitesMet = $false
}

# Check Android SDK
$androidHome = $env:ANDROID_HOME
if ($androidHome) {
    Write-Host "OK: Android SDK is configured" -ForegroundColor Green
    Write-Host "    ANDROID_HOME: $androidHome" -ForegroundColor Gray
}
else {
    Write-Host "MISSING: Android SDK is NOT configured" -ForegroundColor Red
    $prerequisitesMet = $false
}

Write-Host ""

# If all prerequisites are met, skip to flutter doctor
if ($prerequisitesMet) {
    Write-Host "All prerequisites found!" -ForegroundColor Green
    Write-Host ""
    Write-Host "[2] Running Flutter Doctor..." -ForegroundColor Yellow
    Write-Host ""
    flutter doctor
    Write-Host ""
    Write-Host "System is ready for APK building!" -ForegroundColor Green
    exit 0
}

# ============== INSTALL FLUTTER ============== #

Write-Host "[2] Flutter Installation" -ForegroundColor Yellow
Write-Host ""

$flutterPath = "C:\src\flutter"

if (Test-Path $flutterPath) {
    Write-Host "OK: Flutter directory exists at $flutterPath" -ForegroundColor Green
}
else {
    Write-Host "MISSING: Flutter not found at $flutterPath" -ForegroundColor Red
    Write-Host ""
    Write-Host "Manual Flutter Installation Required:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Go to: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Gray
    Write-Host "2. Download Flutter SDK for Windows" -ForegroundColor Gray
    Write-Host "3. Extract to: C:\src\flutter" -ForegroundColor Gray
    Write-Host "4. Run this script again" -ForegroundColor Gray
    Write-Host ""
    Read-Host "Press Enter when Flutter is installed"
}

# ============== INSTALL JAVA ============== #

Write-Host ""
Write-Host "[3] Java Installation" -ForegroundColor Yellow
Write-Host ""

if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Write-Host "REQUIRED: Java installation needed" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Download and install Java JDK 17:" -ForegroundColor Gray
    Write-Host "1. Go to: https://www.oracle.com/java/technologies/downloads/" -ForegroundColor Gray
    Write-Host "2. Download: JDK 17 (Windows x64 Installer)" -ForegroundColor Gray
    Write-Host "3. Run installer (accept defaults)" -ForegroundColor Gray
    Write-Host "4. Run this script again" -ForegroundColor Gray
    Write-Host ""
    Read-Host "Press Enter when Java is installed"
}
else {
    Write-Host "OK: Java is already installed" -ForegroundColor Green
}

# ============== CONFIGURE ANDROID SDK ============== #

Write-Host ""
Write-Host "[4] Android SDK Configuration" -ForegroundColor Yellow
Write-Host ""

if ($env:ANDROID_HOME) {
    Write-Host "OK: ANDROID_HOME is set to: $env:ANDROID_HOME" -ForegroundColor Green
}
else {
    Write-Host "REQUIRED: Android SDK configuration needed" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Choose option:" -ForegroundColor Gray
    Write-Host "1. Install Android Studio (recommended)" -ForegroundColor Gray
    Write-Host "2. Use existing Android SDK" -ForegroundColor Gray
    Write-Host ""
    Write-Host "If option 1: Download from https://developer.android.com/studio" -ForegroundColor Gray
    Write-Host "If option 2: Set ANDROID_HOME environment variable" -ForegroundColor Gray
    Write-Host ""
    Read-Host "Press Enter when Android SDK is installed/configured"
}

# ============== ADD TO PATH ============== #

Write-Host ""
Write-Host "[5] Adding Flutter to PATH..." -ForegroundColor Yellow
Write-Host ""

$currentPath = $env:PATH
if ($currentPath -like "*flutter*") {
    Write-Host "OK: Flutter is already in PATH" -ForegroundColor Green
}
else {
    Write-Host "Adding Flutter to PATH..." -ForegroundColor Yellow
    
    # Add to current session
    $env:PATH = "$flutterPath\bin;$env:PATH"
    Write-Host "OK: Flutter added to PATH (current session)" -ForegroundColor Green
    
    # Try to add to permanent PATH (requires admin)
    if ($isAdmin) {
        try {
            $existingPath = [Environment]::GetEnvironmentVariable("PATH", "User")
            if ($existingPath -notlike "*flutter*") {
                [Environment]::SetEnvironmentVariable("PATH", "$flutterPath\bin;$existingPath", "User")
                Write-Host "OK: Flutter added to permanent PATH (User)" -ForegroundColor Green
            }
        }
        catch {
            Write-Host "NOTE: Could not add to permanent PATH - restart PowerShell as admin" -ForegroundColor Yellow
        }
    }
}


# ============== ACCEPT ANDROID LICENSES ============== #

Write-Host ""
Write-Host "[6] Accepting Android Licenses..." -ForegroundColor Yellow
Write-Host ""

Write-Host "Running flutter doctor --android-licenses..." -ForegroundColor Gray
Write-Host "Type 'y' and press Enter when prompted" -ForegroundColor Gray
Write-Host ""

& flutter doctor --android-licenses

# ============== FINAL DOCTOR CHECK ============== #

Write-Host ""
Write-Host "[7] Final System Check..." -ForegroundColor Yellow
Write-Host ""

flutter doctor

Write-Host ""
Write-Host "================================" -ForegroundColor Green
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green
Write-Host ""

# Check if everything is ready
$doctorOutput = flutter doctor
if ($doctorOutput -like "*No issues found*") {
    Write-Host "All systems ready for APK building!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Navigate to mobile-app folder:" -ForegroundColor Gray
    Write-Host "   cd mobile-app" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Get dependencies:" -ForegroundColor Gray
    Write-Host "   flutter pub get" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. Build APK:" -ForegroundColor Gray
    Write-Host "   flutter build apk --release" -ForegroundColor Gray
    Write-Host ""
    Write-Host "4. Find your APK at:" -ForegroundColor Gray
    Write-Host "   build/app/outputs/apk/release/app-release.apk" -ForegroundColor Gray
}
else {
    Write-Host "Some issues found - review flutter doctor output above" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "See FLUTTER_APK_BUILD_GUIDE.md for troubleshooting" -ForegroundColor Gray
}

Write-Host ""
