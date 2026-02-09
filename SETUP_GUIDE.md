# 🌊 Flood Prediction System - Complete Setup & Troubleshooting Guide

## Quick Links
- **Having Issues?** See [ISSUES_AND_SOLUTIONS.md](ISSUES_AND_SOLUTIONS.md)
- **Quick Setup?** See [QUICKSTART.md](QUICKSTART.md)
- **API Docs?** See [README.md](README.md#api-documentation)

---

## ⚡ 5-MINUTE QUICK START (Windows)

### Step 1: Install Prerequisites
```powershell
# Install Python 3.8+ from https://python.org (add to PATH)
python --version

# Install PostgreSQL from https://postgresql.org
psql --version

# Install Mosquitto from https://mosquitto.org
mosquitto --version
```

### Step 2: Run Setup Script
```powershell
cd "d:\hackathn part 2\flood-prediction-system"
.\setup_windows.ps1
```

### Step 3: Create Database
```powershell
# Connect to PostgreSQL
psql -U postgres

# In PostgreSQL prompt, run:
CREATE DATABASE flood_prediction_db;
CREATE USER flood_user WITH PASSWORD 'flood_password';
GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;
\q

# Load database schema
psql -U flood_user -d flood_prediction_db < database\schema.sql
```

### Step 4: Train ML Model
```powershell
cd ml
python train_model.py
Copy-Item ml_model.joblib ..\backend\
```

### Step 5: Start Services
```powershell
# Terminal 1: Start MQTT Broker
mosquitto -c iot-device\mosquitto.conf

# Terminal 2: Activate venv and start backend
cd backend
.\venv\Scripts\Activate.ps1
python backend.py

# Access API: http://localhost:8000/docs
```

---

## ⚡ 5-MINUTE QUICK START (Linux/Mac)

### Step 1: Install Prerequisites
```bash
# Install Python 3.8+
python3 --version

# Install PostgreSQL
# Ubuntu: sudo apt-get install postgresql postgresql-contrib
# Mac: brew install postgresql

# Install Mosquitto
# Ubuntu: sudo apt-get install mosquitto mosquitto-clients
# Mac: brew install mosquitto
```

### Step 2: Run Setup Script
```bash
cd flood-prediction-system
bash setup.sh
```

### Step 3: Create Database
```bash
# Create database and user
sudo -u postgres createdb flood_prediction_db
sudo -u postgres createuser flood_user
sudo -u postgres psql -c "ALTER USER flood_user WITH PASSWORD 'flood_password';"

# Load schema
psql -U flood_user -d flood_prediction_db < database/schema.sql
```

### Step 4: Train ML Model
```bash
cd ml
python3 train_model.py
cp ml_model.joblib ../backend/
```

### Step 5: Start Services
```bash
# Terminal 1: Start MQTT
mosquitto -c iot-device/mosquitto.conf

# Terminal 2: Start Backend
cd backend
source venv/bin/activate
python backend.py

# Access: http://localhost:8000/docs
```

---

## 🔍 Verify Installation

### Windows
```powershell
.\verify.ps1
```

### Linux/Mac
```bash
bash verify.sh
```

---

## 🚀 Component Setup Details

### Backend Server Setup

#### 1. Create Virtual Environment
**Windows:**
```powershell
cd backend
python -m venv venv
.\venv\Scripts\Activate.ps1
```

**Linux/Mac:**
```bash
cd backend
python3 -m venv venv
source venv/bin/activate
```

#### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

#### 3. Create .env File
```bash
# Copy template
cp .env.example .env  # Linux/Mac
# or
Copy-Item .env.example .env  # Windows

# Edit with your database credentials
nano .env  # Linux/Mac
# or use Notepad on Windows
```

#### 4. Start Server
```bash
python backend.py
# Server runs on http://localhost:8000
# API Docs: http://localhost:8000/docs
```

---

### Database Setup

#### 1. Create Database and User
```sql
-- Windows: Use psql command line
-- Linux/Mac: Use terminal with createdb/createuser

-- Option A: Using SQL commands
CREATE DATABASE flood_prediction_db;
CREATE USER flood_user WITH PASSWORD 'flood_password';
GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;

-- Option B: Using command line tools (Linux/Mac)
createdb flood_prediction_db
createuser flood_user
psql -c "ALTER USER flood_user WITH PASSWORD 'flood_password';"
```

#### 2. Load Database Schema
```bash
psql -U flood_user -d flood_prediction_db < database/schema.sql
```

#### 3. Verify Connection
```bash
psql -U flood_user -d flood_prediction_db -c "SELECT version();"
```

---

### MQTT Broker Setup

#### Windows
```powershell
# Option 1: Start Mosquitto with config
mosquitto -c iot-device\mosquitto.conf

# Option 2: Install as service
# Follow: https://mosquitto.org/download/#windows
```

#### Linux
```bash
# Install and enable
sudo apt-get install mosquitto mosquitto-clients
sudo systemctl start mosquitto
sudo systemctl enable mosquitto

# Verify
sudo systemctl status mosquitto
```

#### Mac
```bash
# Install and start
brew install mosquitto
mosquitto -c iot-device/mosquitto.conf
```

---

### Machine Learning Model

#### 1. Generate Training Data
The script automatically generates synthetic sensor data:
```bash
cd ml
python train_model.py
```

#### 2. Model Output
```
ml_model.joblib          # Trained model (copy to backend/)
training_report.txt      # Performance metrics
```

#### 3. Copy to Backend
```bash
cp ml_model.joblib ../backend/
```

---

### ESP32 IoT Device

#### Option 1: Arduino IDE
1. Download Arduino IDE from arduino.cc
2. Install ESP32 board drivers
3. Open `flood_sensor_esp32.ino`
4. Install libraries: WiFi, PubSubClient, DHT, ArduinoJson
5. Select Board: ESP32 Dev Module
6. Update WiFi credentials (lines ~70-80)
7. Upload

#### Option 2: PlatformIO (Recommended)
1. Install VS Code
2. Install PlatformIO extension
3. Navigate to `iot-device/` folder
4. Update WiFi in `flood_sensor_esp32.ino`
5. Click "Build" then "Upload"
6. Monitor serial output: Click "Serial Monitor"

#### Configuration
Edit WiFi credentials in `flood_sensor_esp32.ino`:
```cpp
const char* ssid = "YOUR_WIFI_SSID";
const char* password = "YOUR_WIFI_PASSWORD";
const char* mqtt_server = "YOUR_LAPTOP_IP";  // Get with: ipconfig (Windows) or ifconfig (Linux/Mac)
```

---

### Web Dashboard

#### Start Dashboard
**Windows:**
```powershell
cd dashboard
python -m http.server 3000
```

**Linux/Mac:**
```bash
cd dashboard
python3 -m http.server 3000
```

#### Access
Open browser: http://localhost:3000

---

### Mobile App

#### Option 1: Build APK (Android)
```bash
cd mobile-app
flutter pub get
flutter build apk --release
# APK location: build/app/outputs/apk/release/app-release.apk
```

#### Option 2: Run on Device/Emulator
```bash
cd mobile-app
flutter run --release
```

#### Requirements
- Flutter SDK (flutter.dev)
- Android Studio with SDK
- Virtual device or physical Android phone

---

## 📊 Testing the System

### Test API Endpoints
```bash
# Health check
curl http://localhost:8000/health

# Get all readings
curl http://localhost:8000/sensor-readings

# Get latest reading for device
curl "http://localhost:8000/sensor-readings/sensor_001/latest"

# Get predictions
curl http://localhost:8000/flood-predictions
```

### Test MQTT Connection
```bash
# Linux/Mac
mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t "sensors/sensor_001" -m '{"temperature":25,"humidity":60,"water_level":10,"rainfall":5}'

# Windows (use PowerShell with mosquitto installed)
mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t "sensors/sensor_001" -m '{"temperature":25,"humidity":60,"water_level":10,"rainfall":5}'
```

### Monitor MQTT Messages
```bash
mosquitto_sub -h localhost -u backend_server -P backend_server_pass -t "sensors/#"
```

---

## 🐛 Common Issues

| Issue | Solution |
|-------|----------|
| `cannot open source file "WiFi.h"` | Use Arduino IDE or PlatformIO, not VS Code IntelliSense |
| `psycopg2.OperationalError` | PostgreSQL not running; start with `pg_ctl start` |
| `ConnectionRefusedError: Mosquitto` | Start MQTT broker: `mosquitto -c iot-device/mosquitto.conf` |
| `ModuleNotFoundError: fastapi` | Activate venv: `source venv/bin/activate` |
| `Port 8000 already in use` | Kill process or use: `python backend.py --port 8001` |
| `.env file not found` | Create: `cp backend/.env.example backend/.env` |

More solutions in [ISSUES_AND_SOLUTIONS.md](ISSUES_AND_SOLUTIONS.md)

---

## 📚 Project Structure

```
flood-prediction-system/
├── setup.sh                          # Linux/Mac automated setup
├── setup_windows.ps1                 # Windows automated setup
├── verify.sh                         # Linux/Mac verification
├── verify.ps1                        # Windows verification
│
├── iot-device/
│   ├── flood_sensor_esp32.ino        # ESP32 firmware
│   ├── mosquitto.conf                # MQTT config
│   └── platformio.ini                # PlatformIO config
│
├── backend/
│   ├── backend.py                    # FastAPI server
│   ├── requirements.txt              # Python dependencies
│   ├── .env                          # Configuration (create this)
│   └── .env.example                  # Config template
│
├── ml/
│   ├── train_model.py                # ML training script
│   └── requirements.txt              # ML dependencies
│
├── database/
│   ├── schema.sql                    # Database tables
│   └── init_database.sql             # Database initialization
│
├── dashboard/
│   └── index.html                    # Web interface
│
└── mobile-app/
    ├── lib/main.dart                 # Flutter entry
    └── pubspec.yaml                  # Dependencies
```

---

## 🔗 Useful Links

- **Arduino IDE**: https://www.arduino.cc/en/software
- **PlatformIO**: https://platformio.org/
- **Python**: https://www.python.org/
- **PostgreSQL**: https://www.postgresql.org/
- **Mosquitto**: https://mosquitto.org/
- **Flutter**: https://flutter.dev/
- **FastAPI Docs**: https://fastapi.tiangolo.com/
- **Scikit-learn**: https://scikit-learn.org/

---

## 📞 Support

For more help, see:
- [ISSUES_AND_SOLUTIONS.md](ISSUES_AND_SOLUTIONS.md) - Detailed troubleshooting
- [QUICKSTART.md](QUICKSTART.md) - Quick reference
- [README.md](README.md) - Full documentation
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) - System design

---

**Last Updated:** February 2026  
**Version:** 1.0.0
