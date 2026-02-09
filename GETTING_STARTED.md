╔════════════════════════════════════════════════════════════════════════════════╗
║                                                                                ║
║             🌊 GETTING STARTED - COMPLETE SETUP GUIDE 🌊                       ║
║                                                                                ║
║              Flood Prediction System - Step-by-Step Instructions               ║
║                                                                                ║
╚════════════════════════════════════════════════════════════════════════════════╝


👋 WELCOME! YOU'RE 5 STEPS AWAY FROM A RUNNING SYSTEM
═══════════════════════════════════════════════════════════════════════════════

This guide will take you from 0 to running in **30 minutes**.

Prerequisites (must have):
  ✓ Python 3.8+ (from python.org)
  ✓ PostgreSQL 12+ (from postgresql.org) OR use local SQLite
  ✓ This project folder open

Optional (for full experience):
  ✓ Arduino IDE (for ESP32 coding)
  ✓ Flutter SDK (for mobile app)
  ✓ Mosquitto (for MQTT)


═══════════════════════════════════════════════════════════════════════════════
STEP 1: PREPARE YOUR SYSTEM (5 minutes)
═══════════════════════════════════════════════════════════════════════════════

Choose your OS below and follow the instructions:

💻 WINDOWS USERS
────────────────

A. Install Python (if not already installed)
   1. Go to python.org
   2. Download Python 3.10 or higher
   3. Run installer
   4. ✓ Check "Add Python to PATH"
   5. Click "Install Now"
   6. Verify: Open Command Prompt, type: python --version

B. Install PostgreSQL (for database)
   Option 1: Full Installation
   1. Go to postgresql.org
   2. Download PostgreSQL 14+
   3. Run installer
   4. Set admin password (remember this!)
   5. Default port: 5432
   
   Option 2: Skip PostgreSQL (use SQLite instead)
   - We can configure SQLite for testing
   - Later sections explain this

C. Open PowerShell in Project Folder
   1. Navigate to: d:\hackathn part 2\flood-prediction-system
   2. Right-click folder → "Open with PowerShell"

D. Run Windows Setup Script
   PowerShell:
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   .\setup_windows.ps1
   
   This will:
   ✓ Create Python virtual environment
   ✓ Install all dependencies
   ✓ Create .env configuration file
   ✓ Train ML model
   
   Follow the prompts!


🐧 LINUX USERS (Ubuntu/Debian)
──────────────────────────────

A. Install Dependencies
   ```bash
   sudo apt-get update
   sudo apt-get install -y python3 python3-pip python3-venv
   sudo apt-get install -y postgresql postgresql-contrib
   sudo apt-get install -y mosquitto mosquitto-clients
   ```

B. Verify Installations
   ```bash
   python3 --version
   psql --version
   mosquitto --version
   ```

C. Run Setup Script
   ```bash
   chmod +x setup.sh
   bash setup.sh
   ```

D. Start Services
   ```bash
   # In separate terminals:
   sudo systemctl start postgresql
   sudo systemctl start mosquitto
   ```


🍎 MAC USERS
────────────

A. Install Homebrew (if not already)
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

B. Install Dependencies
   ```bash
   brew install python3 postgresql mosquitto
   brew services start postgresql
   brew services start mosquitto
   ```

C. Run Setup Script
   ```bash
   chmod +x setup.sh
   bash setup.sh
   ```

D. Verify
   ```bash
   python3 --version
   psql --version
   mosquitto --version
   ```


═══════════════════════════════════════════════════════════════════════════════
STEP 2: CONFIGURE DATABASE (5 minutes)
═══════════════════════════════════════════════════════════════════════════════

💡 NOTE: Skip this if using SQLite (see alternatives at end)

WINDOWS (PowerShell)
────────────────────

1. Open PowerShell as Administrator

2. Connect to PostgreSQL:
   psql -U postgres
   
3. In the psql prompt (you'll see: postgres=#), run:
   
   CREATE DATABASE flood_prediction_db;
   CREATE USER flood_user WITH PASSWORD 'flood_password';
   GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;
   \q

4. Create tables:
   psql -U flood_user -d flood_prediction_db < database\schema.sql

5. Verify:
   psql -U flood_user -d flood_prediction_db -c "SELECT * FROM information_schema.tables WHERE table_schema='public';"


LINUX/MAC (Terminal)
─────────────────────

1. Create database:
   sudo -u postgres createdb flood_prediction_db

2. Create user:
   sudo -u postgres createuser flood_user
   sudo -u postgres psql -c "ALTER USER flood_user WITH PASSWORD 'flood_password';"

3. Grant permissions:
   sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;"

4. Create tables:
   psql -U flood_user -d flood_prediction_db < database/schema.sql

5. Verify:
   psql -U flood_user -d flood_prediction_db -c "\dt"


═══════════════════════════════════════════════════════════════════════════════
STEP 3: CONFIGURE ENVIRONMENT (3 minutes)
═══════════════════════════════════════════════════════════════════════════════

All configuration is in: backend/.env

A. Copy Template
   Windows:
   copy backend\.env.example backend\.env
   
   Linux/Mac:
   cp backend/.env.example backend/.env

B. Edit Configuration
   Windows:
   notepad backend\.env
   
   Linux/Mac:
   nano backend/.env

C. Required Settings (minimum)
   
   DATABASE_URL=postgresql://flood_user:flood_password@localhost:5432/flood_prediction_db
   MQTT_BROKER=localhost
   MQTT_PORT=1883
   MQTT_USERNAME=backend_server
   MQTT_PASSWORD=backend_server_pass

D. Optional Settings (for alerts)
   
   # Leave these empty for now, enable later:
   TWILIO_ACCOUNT_SID=
   TWILIO_AUTH_TOKEN=
   TWILIO_FROM_NUMBER=
   SMTP_SERVER=
   SMTP_USER=
   SMTP_PASSWORD=
   ALERT_PHONE=
   ALERT_EMAIL=
   FCM_SERVER_KEY=

E. Save and Close
   Windows: Ctrl+S in notepad
   Linux/Mac: Ctrl+X, Y, Enter in nano


═══════════════════════════════════════════════════════════════════════════════
STEP 4: START THE SERVICES (5 minutes)
═══════════════════════════════════════════════════════════════════════════════

You'll need to open 3 separate terminal windows for this.

TERMINAL 1: Start MQTT Broker
─────────────────────────────

Windows (PowerShell):
mosquitto -c iot-device\mosquitto.conf

Linux/Mac (Terminal):
mosquitto -c iot-device/mosquitto.conf

Expected output:
  1700000000: mosquitto version 2.0.14 starting
  1700000000: Using default config /path/to/mosquitto.conf
  1700000000: Opening ipv4 listen socket on port 1883.

✓ MQTT is ready!


TERMINAL 2: Start Backend API Server
────────────────────────────────────

Windows (PowerShell):
cd backend
.\venv\Scripts\Activate.ps1
python backend.py

Linux/Mac (Terminal):
cd backend
source venv/bin/activate
python backend.py

Expected output:
  INFO:     Uvicorn running on http://0.0.0.0:8000
  INFO:     MQTT client started
  ✓ Backend is ready!

Access: http://localhost:8000/docs


TERMINAL 3: Start Web Dashboard
──────────────────────────────

Windows (PowerShell):
cd dashboard
python -m http.server 3000

Linux/Mac (Terminal):
cd dashboard
python3 -m http.server 3000

Expected output:
  Serving HTTP on 0.0.0.0 port 3000

Access: http://localhost:3000


═══════════════════════════════════════════════════════════════════════════════
STEP 5: TEST & VERIFY (2 minutes)
═══════════════════════════════════════════════════════════════════════════════

Open your web browser and test:

1. API Health Check
   ───────────────
   Go to: http://localhost:8000/health
   
   Expected response:
   {
     "status": "healthy",
     "timestamp": "2026-02-03T10:30:45Z",
     "version": "1.0.0"
   }

2. API Documentation
   ─────────────────
   Go to: http://localhost:8000/docs
   
   You should see:
   - Swagger UI with all endpoints
   - Try out buttons for each endpoint
   - Request/response examples

3. Web Dashboard
   ──────────────
   Go to: http://localhost:3000
   
   You should see:
   - Risk indicator (currently GREEN)
   - Sensor readings (all show --)
   - Statistics (all show 0)
   - Alert history (empty)

✅ IF YOU SEE ALL THREE, SYSTEM IS RUNNING!


═══════════════════════════════════════════════════════════════════════════════
NEXT STEPS: UPLOAD DATA & TEST SYSTEM
═══════════════════════════════════════════════════════════════════════════════

Now that services are running, you can:

A. Test API Endpoints

   Using curl (Windows PowerShell / Linux / Mac):
   
   # Get sensor data
   curl http://localhost:8000/sensor/latest
   
   # Get flood risk
   curl http://localhost:8000/risk
   
   # Get system stats
   curl http://localhost:8000/stats

B. Publish Test Data via MQTT

   Windows (new PowerShell):
   mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t sensor/data -m "{\"device_id\": \"TEST_001\", \"temperature\": 28.5, \"humidity\": 65, \"water_level\": 15.2, \"rainfall\": 2.8, \"timestamp\": \"2026-02-03T10:30:45Z\"}"

   Linux/Mac (new Terminal):
   mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t sensor/data -m '{"device_id": "TEST_001", "temperature": 28.5, "humidity": 65, "water_level": 15.2, "rainfall": 2.8, "timestamp": "2026-02-03T10:30:45Z"}'

   Then check:
   - http://localhost:8000/sensor/latest should show data
   - http://localhost:3000 should update the dashboard

C. Test High-Risk Alert

   Send high water level data:
   
   Windows:
   mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t sensor/data -m "{\"device_id\": \"TEST_001\", \"temperature\": 30, \"humidity\": 85, \"water_level\": 28, \"rainfall\": 15, \"timestamp\": \"2026-02-03T10:30:45Z\"}"

   Linux/Mac:
   mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t sensor/data -m '{"device_id": "TEST_001", "temperature": 30, "humidity": 85, "water_level": 28, "rainfall": 15, "timestamp": "2026-02-03T10:30:45Z"}'

   Watch the dashboard - it should show RED risk indicator!


═══════════════════════════════════════════════════════════════════════════════
TROUBLESHOOTING
═══════════════════════════════════════════════════════════════════════════════

Problem: "Python not found"
Solution: Make sure Python is in PATH
  Windows: python --version
  Linux/Mac: python3 --version

Problem: "Permission denied" error
Solution: 
  Windows: Run PowerShell as Administrator
  Linux: Use sudo for system commands

Problem: Port 8000 already in use
Solution:
  Windows: netstat -ano | findstr :8000
           taskkill /PID <PID> /F
  Linux/Mac: lsof -i :8000
             kill -9 <PID>

Problem: Database connection error
Solution: Check PostgreSQL is running
  Windows: Check Services (services.msc)
  Linux: sudo systemctl status postgresql
  Mac: brew services list | grep postgresql

Problem: MQTT connection refused
Solution: Start Mosquitto
  mosquitto -c iot-device/mosquitto.conf

Problem: Virtual environment not activated
Solution:
  Windows: .\venv\Scripts\Activate.ps1
  Linux/Mac: source venv/bin/activate

For more issues, see: ISSUES_AND_SOLUTIONS.md


═══════════════════════════════════════════════════════════════════════════════
NEXT: UPLOAD ESP32 FIRMWARE
═══════════════════════════════════════════════════════════════════════════════

When ready to test with real hardware:

1. Install Arduino IDE from arduino.cc

2. Install ESP32 board support:
   Arduino → Preferences → Additional Boards Manager URLs
   Add: https://raw.githubusercontent.com/espressif/arduino-esp32/gh-pages/package_esp32_index.json

3. Install required libraries:
   Sketch → Include Library → Manage Libraries
   Search and install:
   - DHT sensor library
   - PubSubClient
   - ArduinoJson

4. Open iot-device/flood_sensor_esp32.ino

5. Update WiFi credentials:
   const char* WIFI_SSID = "YOUR_SSID";
   const char* WIFI_PASSWORD = "YOUR_PASSWORD";

6. Select board:
   Tools → Board → ESP32 Dev Module

7. Select port:
   Tools → Port → COM3 (or your port)

8. Upload:
   Sketch → Upload

See: README.md for more details


═══════════════════════════════════════════════════════════════════════════════
NEXT: BUILD ANDROID APK
═══════════════════════════════════════════════════════════════════════════════

When ready for mobile app:

1. Install Flutter from flutter.dev

2. Run flutter doctor to check requirements

3. Build APK:
   cd mobile-app
   flutter build apk --release

4. Find APK at:
   build/app/outputs/apk/release/app-release.apk

5. Install on device:
   flutter install

See: README.md → Mobile App Build Guide


═══════════════════════════════════════════════════════════════════════════════
ALTERNATIVES: IF YOU DON'T HAVE POSTGRESQL
═══════════════════════════════════════════════════════════════════════════════

Option 1: Use SQLite (Easiest)
──────────────────────────────

Modify backend/.env:
   # Original PostgreSQL:
   # DATABASE_URL=postgresql://flood_user:flood_password@localhost:5432/flood_prediction_db
   
   # Change to SQLite:
   DATABASE_URL=sqlite:///flood_prediction.db

Modify backend/backend.py (around line 50):

   # Original:
   engine = create_engine(DATABASE_URL, pool_pre_ping=True)
   
   # Change to:
   engine = create_engine(DATABASE_URL, connect_args={"check_same_thread": False})

Then run:
   python backend.py

SQLite will create a local database file automatically!


Option 2: Use Online Database
──────────────────────────────

Services like:
- Railway.app (free tier)
- Render.com (free PostgreSQL)
- Supabase (free PostgreSQL)

Sign up, get connection string, add to .env:
   DATABASE_URL=postgresql://user:password@host:port/dbname

Then run:
   python backend.py


═══════════════════════════════════════════════════════════════════════════════
YOU'RE READY! 🎉
═══════════════════════════════════════════════════════════════════════════════

Summary of what you've done:
  ✓ Installed Python and dependencies
  ✓ Created PostgreSQL database
  ✓ Configured environment variables
  ✓ Started MQTT broker
  ✓ Started FastAPI backend
  ✓ Started web dashboard
  ✓ Tested all systems

What's next:
  → Test with sample data via MQTT
  → Upload firmware to ESP32
  → Build Android APK
  → Deploy to cloud

For more information:
  - README.md - Complete guide
  - ISSUES_AND_SOLUTIONS.md - Fix problems
  - docs/ARCHITECTURE.md - Understand design

Good luck! 🚀

═══════════════════════════════════════════════════════════════════════════════
