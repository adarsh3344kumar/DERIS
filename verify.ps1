#!/usr/bin/env powershell
# ============================================
# FLOOD PREDICTION SYSTEM - WINDOWS VERIFICATION
# ============================================
#
# Usage: 
#   1. Open PowerShell in project folder
#   2. Run: .\verify.ps1
#
# This script checks all components are installed
#

# Set UTF-8 output encoding
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Flood Prediction System - Setup Verification            ║" -ForegroundColor Cyan
Write-Host "║  Windows PowerShell Edition                              ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$CHECKS_PASSED = 0
$CHECKS_FAILED = 0

# ============== HELPER FUNCTIONS ============== #

function Check-Command {
    param([string]$cmd, [string]$name)
    
    $exist = $null -ne (Get-Command $cmd -ErrorAction SilentlyContinue)
    
    if ($exist) {
        Write-Host "✅ $name installed" -ForegroundColor Green
        $global:CHECKS_PASSED++
        return $true
    } else {
        Write-Host "❌ $name NOT installed (required: $cmd)" -ForegroundColor Red
        $global:CHECKS_FAILED++
        return $false
    }
}

function Check-Path {
    param([string]$path, [string]$name)
    
    if (Test-Path $path) {
        if (Test-Path $path -PathType Leaf) {
            Write-Host "✅ $name exists" -ForegroundColor Green
        } else {
            Write-Host "✅ $name exists (directory)" -ForegroundColor Green
        }
        $global:CHECKS_PASSED++
        return $true
    } else {
        Write-Host "❌ $name NOT found: $path" -ForegroundColor Red
        $global:CHECKS_FAILED++
        return $false
    }
}

# ============== SYSTEM REQUIREMENTS ============== #

Write-Host "📋 System Requirements:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Command "python" "Python"
Check-Command "pip" "pip (Python package manager)"
Write-Host ""

# ============== PROJECT STRUCTURE ============== #

Write-Host "📁 Project Structure:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "iot-device" "IoT Device directory"
Check-Path "backend" "Backend directory"
Check-Path "ml" "Machine Learning directory"
Check-Path "database" "Database directory"
Check-Path "mobile-app" "Mobile App directory"
Check-Path "dashboard" "Dashboard directory"
Write-Host ""

# ============== IOT DEVICE FILES ============== #

Write-Host "🔌 IoT Device Components:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "iot-device\flood_sensor_esp32.ino" "ESP32 Arduino firmware"
Check-Path "iot-device\mosquitto.conf" "MQTT broker config"
Check-Path "iot-device\acl.txt" "MQTT access control"
Check-Path "iot-device\platformio.ini" "PlatformIO configuration"
Write-Host ""

# ============== BACKEND FILES ============== #

Write-Host "🚀 Backend Components:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "backend\backend.py" "FastAPI server"
Check-Path "backend\requirements.txt" "Python dependencies"
Check-Path "backend\.env" "Environment configuration"
Check-Path "backend\.env.example" "Environment template"
Check-Path "backend\venv" "Python virtual environment"
Write-Host ""

# ============== ML COMPONENTS ============== #

Write-Host "🤖 Machine Learning Components:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "ml\train_model.py" "ML training script"
Check-Path "ml\requirements.txt" "ML dependencies"
if (Test-Path "ml\ml_model.joblib") {
    Write-Host "✅ Trained ML model exists" -ForegroundColor Green
    $CHECKS_PASSED++
} else {
    Write-Host "⚠️  ML model not trained yet (run: python ml\train_model.py)" -ForegroundColor Yellow
}
Write-Host ""

# ============== DATABASE FILES ============== #

Write-Host "🗄️  Database Components:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "database\schema.sql" "Database schema"
Write-Host ""

# ============== DOCUMENTATION ============== #

Write-Host "📚 Documentation:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Check-Path "README.md" "Main README"
Check-Path "ISSUES_AND_SOLUTIONS.md" "Issues guide"
Check-Path "QUICKSTART.md" "Quick start guide"
Write-Host ""

# ============== OPTIONAL SERVICES ============== #

Write-Host "🔧 Optional Services (Not Required):" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

if ($null -ne (Get-Command "psql" -ErrorAction SilentlyContinue)) {
    Write-Host "✅ PostgreSQL installed" -ForegroundColor Green
} else {
    Write-Host "⚠️  PostgreSQL not installed (required for database)" -ForegroundColor Yellow
    Write-Host "   Install from: https://www.postgresql.org/download/" -ForegroundColor Gray
}

if ($null -ne (Get-Command "mosquitto" -ErrorAction SilentlyContinue)) {
    Write-Host "✅ Mosquitto MQTT installed" -ForegroundColor Green
} else {
    Write-Host "⚠️  Mosquitto not installed (required for MQTT broker)" -ForegroundColor Yellow
    Write-Host "   Install from: https://mosquitto.org/download/" -ForegroundColor Gray
}

if ($null -ne (Get-Command "flutter" -ErrorAction SilentlyContinue)) {
    Write-Host "✅ Flutter installed" -ForegroundColor Green
} else {
    Write-Host "⚠️  Flutter not installed (required for mobile app)" -ForegroundColor Yellow
    Write-Host "   Install from: https://flutter.dev/docs/get-started/install" -ForegroundColor Gray
}

Write-Host ""

# ============== ENVIRONMENT CONFIGURATION ============== #

Write-Host "⚙️  Environment Configuration:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

if (Test-Path "backend\.env") {
    Write-Host "✅ .env file exists" -ForegroundColor Green
    $CHECKS_PASSED++
    
    # Check if .env has been customized
    $env_content = Get-Content "backend\.env" -Raw
    if ($env_content -match "your_") {
        Write-Host "⚠️  .env file still has default placeholder values" -ForegroundColor Yellow
        Write-Host "   Please edit backend\.env and replace placeholder values" -ForegroundColor Gray
        $CHECKS_FAILED++
    } else {
        Write-Host "✅ .env appears to be configured" -ForegroundColor Green
        $CHECKS_PASSED++
    }
} else {
    Write-Host "❌ .env file not found" -ForegroundColor Red
    Write-Host "   Run: Copy-Item backend\.env.example backend\.env" -ForegroundColor Gray
    $CHECKS_FAILED++
}

Write-Host ""

# ============== SUMMARY ============== #

Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  VERIFICATION SUMMARY                                    ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "Checks Passed: $CHECKS_PASSED ✅"
Write-Host "Checks Failed: $CHECKS_FAILED ❌"
Write-Host ""

if ($CHECKS_FAILED -eq 0) {
    Write-Host "🎉 All checks passed! System is ready." -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "  1. Set up PostgreSQL database" -ForegroundColor Gray
    Write-Host "  2. Start MQTT broker: mosquitto -c iot-device\mosquitto.conf" -ForegroundColor Gray
    Write-Host "  3. Train ML model: python ml\train_model.py" -ForegroundColor Gray
    Write-Host "  4. Start backend: python backend\backend.py" -ForegroundColor Gray
    Write-Host "  5. Upload firmware to ESP32 using Arduino IDE or PlatformIO" -ForegroundColor Gray
} else {
    Write-Host "⚠️  Some components are missing or misconfigured." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To fix:" -ForegroundColor Yellow
    Write-Host "  1. Run the setup script: .\setup_windows.ps1" -ForegroundColor Gray
    Write-Host "  2. Install missing dependencies" -ForegroundColor Gray
    Write-Host "  3. Create and configure .env file" -ForegroundColor Gray
    Write-Host "  4. Run this script again to verify" -ForegroundColor Gray
}

Write-Host ""
