#!/bin/bash

# ============================================
# FLOOD PREDICTION SYSTEM - VERIFICATION SCRIPT
# ============================================
#
# This script verifies that all components are
# properly installed and configured
#
# Usage: bash verify.sh
#

set -e

echo "╔══════════════════════════════════════════════════════════╗"
echo "║  Flood Prediction System - Setup Verification           ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

CHECKS_PASSED=0
CHECKS_FAILED=0

# ============== HELPER FUNCTIONS ============== #

check_command() {
    local cmd=$1
    local name=$2
    if command -v $cmd &> /dev/null; then
        echo "✅ $name installed"
        ((CHECKS_PASSED++))
        return 0
    else
        echo "❌ $name NOT installed (required: $cmd)"
        ((CHECKS_FAILED++))
        return 1
    fi
}

check_file() {
    local filepath=$1
    local name=$2
    if [ -f "$filepath" ]; then
        echo "✅ $name exists"
        ((CHECKS_PASSED++))
        return 0
    else
        echo "❌ $name NOT found: $filepath"
        ((CHECKS_FAILED++))
        return 1
    fi
}

check_dir() {
    local dirpath=$1
    local name=$2
    if [ -d "$dirpath" ]; then
        echo "✅ $name exists"
        ((CHECKS_PASSED++))
        return 0
    else
        echo "❌ $name NOT found: $dirpath"
        ((CHECKS_FAILED++))
        return 1
    fi
}

# ============== SYSTEM REQUIREMENTS ============== #

echo "📋 System Requirements:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_command python3 "Python 3"
check_command pip "pip (Python package manager)"
echo ""

# ============== PROJECT STRUCTURE ============== #

echo "📁 Project Structure:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_dir "iot-device" "IoT Device directory"
check_dir "backend" "Backend directory"
check_dir "ml" "Machine Learning directory"
check_dir "database" "Database directory"
check_dir "mobile-app" "Mobile App directory"
check_dir "dashboard" "Dashboard directory"
echo ""

# ============== IOT DEVICE FILES ============== #

echo "🔌 IoT Device Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "iot-device/flood_sensor_esp32.ino" "ESP32 Arduino firmware"
check_file "iot-device/mosquitto.conf" "MQTT broker config"
check_file "iot-device/acl.txt" "MQTT access control"
check_file "iot-device/platformio.ini" "PlatformIO configuration"
echo ""

# ============== BACKEND FILES ============== #

echo "🚀 Backend Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "backend/backend.py" "FastAPI server"
check_file "backend/requirements.txt" "Python dependencies"
check_file "backend/.env" "Environment configuration"
check_file "backend/.env.example" "Environment template"
check_dir "backend/venv" "Python virtual environment"
echo ""

# ============== ML COMPONENTS ============== #

echo "🤖 Machine Learning Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "ml/train_model.py" "ML training script"
check_file "ml/requirements.txt" "ML dependencies"
if [ -f "ml/ml_model.joblib" ]; then
    echo "✅ Trained ML model exists"
    ((CHECKS_PASSED++))
else
    echo "⚠️  ML model not trained yet (run: python ml/train_model.py)"
fi
echo ""

# ============== DATABASE FILES ============== #

echo "🗄️  Database Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "database/schema.sql" "Database schema"
echo ""

# ============== DASHBOARD FILES ============== #

echo "🌐 Dashboard Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "dashboard/index.html" "Web dashboard"
echo ""

# ============== MOBILE APP FILES ============== #

echo "📱 Mobile App Components:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "mobile-app/pubspec.yaml" "Flutter configuration"
check_file "mobile-app/lib/main.dart" "Flutter entry point"
echo ""

# ============== DOCUMENTATION ============== #

echo "📚 Documentation:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "README.md" "Main README"
check_file "ISSUES_AND_SOLUTIONS.md" "Issues guide"
check_file "QUICKSTART.md" "Quick start guide"
echo ""

# ============== OPTIONAL SERVICES ============== #

echo "🔧 Optional Services (Not Required):"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if command -v psql &> /dev/null; then
    echo "✅ PostgreSQL installed"
else
    echo "⚠️  PostgreSQL not installed (required for database)"
    echo "   Install from: https://www.postgresql.org/download/"
fi

if command -v mosquitto &> /dev/null; then
    echo "✅ Mosquitto MQTT installed"
else
    echo "⚠️  Mosquitto not installed (required for MQTT broker)"
    echo "   Install from: https://mosquitto.org/download/"
fi

if command -v flutter &> /dev/null; then
    echo "✅ Flutter installed"
else
    echo "⚠️  Flutter not installed (required for mobile app)"
    echo "   Install from: https://flutter.dev/docs/get-started/install"
fi

echo ""

# ============== ENVIRONMENT CONFIGURATION ============== #

echo "⚙️  Environment Configuration:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -f "backend/.env" ]; then
    echo "✅ .env file exists"
    ((CHECKS_PASSED++))
    
    # Check if .env has been customized
    if grep -q "your_" backend/.env; then
        echo "⚠️  .env file still has default placeholder values"
        echo "   Please edit backend/.env and replace placeholder values"
        ((CHECKS_FAILED++))
    else
        echo "✅ .env appears to be configured"
        ((CHECKS_PASSED++))
    fi
else
    echo "❌ .env file not found"
    echo "   Run: cp backend/.env.example backend/.env"
    ((CHECKS_FAILED++))
fi

echo ""

# ============== SUMMARY ============== #

echo "╔══════════════════════════════════════════════════════════╗"
echo "║  VERIFICATION SUMMARY                                   ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "Checks Passed: $CHECKS_PASSED ✅"
echo "Checks Failed: $CHECKS_FAILED ❌"
echo ""

if [ $CHECKS_FAILED -eq 0 ]; then
    echo "🎉 All checks passed! System is ready."
    echo ""
    echo "Next steps:"
    echo "  1. Set up PostgreSQL database"
    echo "  2. Start MQTT broker: mosquitto -c iot-device/mosquitto.conf"
    echo "  3. Train ML model: python ml/train_model.py"
    echo "  4. Start backend: python backend/backend.py"
    echo "  5. Upload firmware to ESP32 using Arduino IDE or PlatformIO"
    exit 0
else
    echo "⚠️  Some components are missing or misconfigured."
    echo ""
    echo "To fix:"
    echo "  1. Run the setup script: bash setup.sh"
    echo "  2. Install missing dependencies"
    echo "  3. Create and configure .env file"
    echo "  4. Run this script again to verify"
    exit 1
fi
