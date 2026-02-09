#!/bin/bash

# ============================================
# FLOOD PREDICTION SYSTEM - SETUP SCRIPT
# One-command setup for local development
# ============================================

echo "==========================================="
echo "  FLOOD PREDICTION SYSTEM SETUP"
echo "==========================================="

# Check prerequisites
echo -e "\n[1] Checking prerequisites..."

if ! command -v python3 &> /dev/null; then
    echo "✗ Python 3 not found. Please install Python 3.8+"
    exit 1
fi

if ! command -v psql &> /dev/null; then
    echo "✗ PostgreSQL not found. Please install PostgreSQL"
    exit 1
fi

if ! command -v mosquitto &> /dev/null; then
    echo "✗ Mosquitto not found. Installing..."
    if [ "$(uname)" == "Darwin" ]; then
        brew install mosquitto
    else
        sudo apt-get install -y mosquitto mosquitto-clients
    fi
fi

echo "✓ All prerequisites found"

# Setup backend
echo -e "\n[2] Setting up backend..."

cd backend

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
if [ ! -f .env ]; then
    cp .env.example .env
    echo "⚠  Created .env file. Please edit with your configuration"
fi

echo "✓ Backend setup complete"

# Setup database
echo -e "\n[3] Setting up database..."

# Create database
createdb flood_prediction_db 2>/dev/null || true

# Run schema
psql flood_prediction_db < ../database/schema.sql

echo "✓ Database created and configured"

# Train ML model
echo -e "\n[4] Training ML model..."

cd ../ml
python train_model.py
cp ml_model.joblib ../backend/

echo "✓ ML model trained and saved"

# Setup mobile app
echo -e "\n[5] Setting up Flutter mobile app..."

cd ../mobile-app

if command -v flutter &> /dev/null; then
    flutter pub get
    echo "✓ Flutter dependencies installed"
else
    echo "⚠  Flutter not found. Please install from https://flutter.dev"
    echo "   Then run: flutter pub get"
fi

# Completion
cd ../../

echo -e "\n==========================================="
echo "  SETUP COMPLETE!"
echo "==========================================="

echo -e "\nNext steps:"
echo "1. Configure environment variables:"
echo "   nano backend/.env"
echo ""
echo "2. Start MQTT broker:"
echo "   mosquitto -c iot-device/mosquitto.conf"
echo ""
echo "3. Start backend server (in new terminal):"
echo "   cd backend && source venv/bin/activate && python backend.py"
echo ""
echo "4. Start web dashboard (in new terminal):"
echo "   cd dashboard && python3 -m http.server 3000"
echo ""
echo "5. Build and deploy mobile app:"
echo "   cd mobile-app && flutter build apk --release"
echo ""
echo "6. For full deployment guide, see: cloud/DEPLOYMENT_GUIDE.txt"
echo ""
echo "API Documentation: http://localhost:8000/docs"
echo "Web Dashboard: http://localhost:3000"
echo ""
