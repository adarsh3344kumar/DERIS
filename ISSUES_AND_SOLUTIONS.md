═══════════════════════════════════════════════════════════════════════════════
                        ISSUES & SOLUTIONS GUIDE
                    Flood Prediction System - Complete Fixes
═══════════════════════════════════════════════════════════════════════════════


📋 COMMON ISSUES & HOW TO SOLVE THEM
═══════════════════════════════════════════════════════════════════════════════


ISSUE #1: Arduino Libraries Not Found (VS Code)
────────────────────────────────────────────────

Error:
  ❌ cannot open source file "WiFi.h"
  ❌ cannot open source file "PubSubClient.h"
  ❌ cannot open source file "DHT.h"
  ❌ cannot open source file "ArduinoJson.h"

Why:
  VS Code doesn't have Arduino libraries configured (this is NORMAL!)

Solution:
  
  ✅ OPTION A: Use Arduino IDE (Recommended for beginners)
     1. Download Arduino IDE from arduino.cc
     2. Open flood_sensor_esp32.ino
     3. Automatically compiles with all libraries
     4. No configuration needed
  
  ✅ OPTION B: Use PlatformIO (Recommended for professionals)
     1. Install VS Code extension: PlatformIO IDE
     2. Create new PlatformIO project for ESP32
     3. Add these lines to platformio.ini:
        
        [env:esp32dev]
        platform = espressif32
        board = esp32-s3-devkitc-1
        framework = arduino
        lib_deps = 
            PubSubClient
            DHT sensor library
            ArduinoJson
     
     4. PlatformIO auto-downloads all libraries
  
  ✅ OPTION C: VS Code + Arduino Extension
     1. Install "Arduino" extension by Microsoft
     2. Create platformio.ini in iot-device/ folder:
        
        [platformio]
        description = Flood Prediction System ESP32
        
        [env:esp32dev]
        platform = espressif32
        board = esp32-s3-devkitc-1
        framework = arduino
        monitor_speed = 115200
        lib_deps = 
            PubSubClient@2.8
            DHT sensor library@1.4.4
            ArduinoJson@6.21.0

Status: ✅ NOT AN ERROR - Just missing IDE configuration


ISSUE #2: Python Virtual Environment Not Created
─────────────────────────────────────────────────

Error:
  ❌ ModuleNotFoundError: No module named 'fastapi'
  ❌ venv: command not found

Why:
  Virtual environment needs to be created first

Solution:

  Windows (PowerShell):
  ────────────────────
  cd backend
  python -m venv venv
  .\venv\Scripts\Activate.ps1
  pip install -r requirements.txt

  Linux/Mac (Terminal):
  ─────────────────────
  cd backend
  python3 -m venv venv
  source venv/bin/activate
  pip install -r requirements.txt

Status: ✅ Run these commands to fix


ISSUE #3: PostgreSQL Database Not Set Up
────────────────────────────────────────

Error:
  ❌ psycopg2.OperationalError: could not translate host name "localhost"
  ❌ password authentication failed

Why:
  Database doesn't exist or credentials are wrong

Solution:

  Step 1: Install PostgreSQL
  
  Windows:
  - Download from postgresql.org
  - Run installer
  - Remember the password you set
  
  Linux (Ubuntu/Debian):
  sudo apt-get install postgresql postgresql-contrib
  
  Mac:
  brew install postgresql

  Step 2: Create Database
  
  Windows (PowerShell):
  ──────────────────────
  # Start PostgreSQL
  psql -U postgres
  
  # In psql prompt:
  CREATE DATABASE flood_prediction_db;
  CREATE USER flood_user WITH PASSWORD 'flood_password';
  GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;
  \q

  Linux/Mac (Terminal):
  ──────────────────────
  sudo -u postgres createdb flood_prediction_db
  sudo -u postgres createuser flood_user
  sudo -u postgres psql -c "ALTER USER flood_user WITH PASSWORD 'flood_password';"

  Step 3: Create Schema
  
  Windows (PowerShell):
  ──────────────────────
  psql -U flood_user -d flood_prediction_db < database\schema.sql

  Linux/Mac (Terminal):
  ──────────────────────
  psql -U flood_user -d flood_prediction_db < database/schema.sql

  Step 4: Verify Connection
  
  Windows:
  psql -U flood_user -d flood_prediction_db -c "SELECT 1"
  
  Linux/Mac:
  psql -U flood_user -d flood_prediction_db -c "SELECT 1"

Status: ✅ Follow these steps to fix


ISSUE #4: MQTT Broker Not Running
─────────────────────────────────

Error:
  ❌ ConnectionRefusedError: [Errno 111] Connection refused
  ❌ MQTT broker not found at localhost:1883

Why:
  Mosquitto service is not running

Solution:

  Windows:
  ────────
  1. Install Mosquitto from mosquitto.org
  2. Add to PATH:
     - Go to: C:\Program Files\mosquitto
     - Copy the path
     - Add to Windows PATH environment variable
  3. Start broker:
     mosquitto -c iot-device\mosquitto.conf
  
  Linux (Ubuntu/Debian):
  ──────────────────────
  sudo apt-get install mosquitto mosquitto-clients
  sudo systemctl start mosquitto
  sudo systemctl enable mosquitto
  
  Verify:
  sudo systemctl status mosquitto

  Mac:
  ────
  brew install mosquitto
  mosquitto -c iot-device/mosquitto.conf

Status: ✅ Follow these steps to fix


ISSUE #5: FastAPI Backend Won't Start
─────────────────────────────────────

Error:
  ❌ ModuleNotFoundError: No module named 'fastapi'
  ❌ Uvicorn bind error on port 8000

Why:
  Dependencies not installed OR port already in use

Solution:

  Fix 1: Install Dependencies
  ───────────────────────────
  cd backend
  source venv/bin/activate  # or .\venv\Scripts\Activate.ps1 on Windows
  pip install -r requirements.txt

  Fix 2: Port 8000 Already in Use
  ───────────────────────────────
  
  Windows (PowerShell):
  ──────────────────────
  netstat -ano | findstr :8000
  # Find the PID and kill it:
  taskkill /PID <PID> /F
  
  # Or use different port:
  python backend.py --port 8001

  Linux/Mac:
  ──────────
  lsof -i :8000
  # Kill the process:
  kill -9 <PID>
  
  # Or use different port:
  python backend.py --port 8001

Status: ✅ Follow these steps to fix


ISSUE #6: ML Model Not Found
────────────────────────────

Error:
  ❌ FileNotFoundError: backend/ml_model.joblib not found
  ❌ ML model prediction failed

Why:
  Model file wasn't generated yet

Solution:

  Step 1: Train the Model
  ───────────────────────
  cd ml
  source venv/bin/activate  # or .\venv\Scripts\Activate.ps1 on Windows
  pip install -r requirements.txt
  python train_model.py

  Step 2: Copy Model to Backend
  ──────────────────────────────
  cp ml_model.joblib ../backend/

  Step 3: Verify File Exists
  ──────────────────────────
  ls -la ../backend/ml_model.joblib

Status: ✅ Follow these steps to fix


ISSUE #7: Flask/FastAPI CORS Error
──────────────────────────────────

Error:
  ❌ CORS policy: No 'Access-Control-Allow-Origin' header
  ❌ Cross-Origin Request Blocked

Why:
  Frontend (mobile/dashboard) blocked by CORS policy

Solution:

  ✅ Already Fixed in Code!
  
  In backend/backend.py, we have:
  
  app.add_middleware(
      CORSMiddleware,
      allow_origins=["*"],  # Allow all origins (development)
      allow_credentials=True,
      allow_methods=["*"],
      allow_headers=["*"],
  )

  For Production (restrict origins):
  
  app.add_middleware(
      CORSMiddleware,
      allow_origins=[
          "http://localhost:3000",
          "http://yourdomain.com",
          "https://yourdomain.com"
      ],
      allow_credentials=True,
      allow_methods=["*"],
      allow_headers=["*"],
  )

Status: ✅ Already configured


ISSUE #8: Environment Variables Not Found
──────────────────────────────────────────

Error:
  ❌ KeyError: 'DATABASE_URL'
  ❌ MQTT_BROKER not configured

Why:
  .env file doesn't exist or not loaded

Solution:

  Step 1: Create .env File
  ────────────────────────
  cd backend
  cp .env.example .env
  
  Step 2: Edit .env with Your Values
  ──────────────────────────────────
  
  nano .env  (or use any text editor)
  
  Required values:
  ──────────────
  DATABASE_URL=postgresql://flood_user:flood_password@localhost:5432/flood_prediction_db
  MQTT_BROKER=localhost
  MQTT_PORT=1883
  MQTT_USERNAME=backend_server
  MQTT_PASSWORD=backend_server_pass
  ML_MODEL_PATH=backend/ml_model.joblib

  Optional (for alerts):
  ────────────────────
  TWILIO_ACCOUNT_SID=your_sid
  TWILIO_AUTH_TOKEN=your_token
  TWILIO_FROM_NUMBER=+1234567890
  SMTP_SERVER=smtp.gmail.com
  SMTP_PORT=587
  SMTP_USER=your_email@gmail.com
  SMTP_PASSWORD=your_app_password
  ALERT_PHONE=+919876543210
  ALERT_EMAIL=admin@floodprediction.com
  FCM_SERVER_KEY=your_fcm_key

Status: ✅ Follow these steps to fix


ISSUE #9: Flutter App Can't Build
─────────────────────────────────

Error:
  ❌ flutter: command not found
  ❌ No suitable Android SDK found
  ❌ FAILURE: Build failed

Why:
  Flutter not installed or Android SDK missing

Solution:

  Step 1: Install Flutter
  ──────────────────────
  1. Download from flutter.dev
  2. Extract to a location (e.g., C:\Flutter)
  3. Add to PATH:
     
     Windows:
     - Add C:\Flutter\bin to Windows PATH
     
     Linux/Mac:
     - Add to ~/.bashrc or ~/.zshrc:
       export PATH="$PATH:/path/to/flutter/bin"
  
  4. Verify:
     flutter doctor

  Step 2: Fix Issues from Flutter Doctor
  ──────────────────────────────────────
  flutter doctor
  
  This will show what's missing:
  - Android SDK ❌ → Install Android Studio
  - Xcode ❌ → Install Xcode (Mac only)
  - VS Code ❌ → Install VS Code

  Step 3: Get Dependencies
  ───────────────────────
  cd mobile-app
  flutter pub get

  Step 4: Build APK
  ────────────────
  flutter build apk --release

Status: ✅ Follow these steps to fix


ISSUE #10: Website Dashboard 404 Error
──────────────────────────────────────

Error:
  ❌ 404 Not Found
  ❌ Cannot GET /

Why:
  HTTP server not started or serving wrong directory

Solution:

  Option A: Python HTTP Server
  ────────────────────────────
  cd dashboard
  python3 -m http.server 3000
  
  Access: http://localhost:3000

  Option B: Node.js HTTP Server
  ─────────────────────────────
  npm install -g http-server
  cd dashboard
  http-server -p 3000
  
  Access: http://localhost:3000

  Option C: Nginx (Production)
  ────────────────────────────
  See: cloud/DEPLOYMENT_GUIDE.txt

Status: ✅ Follow these steps to fix


═══════════════════════════════════════════════════════════════════════════════


🔧 QUICK FIX CHECKLIST
═══════════════════════════════════════════════════════════════════════════════

RUN THIS STEP-BY-STEP:

□ STEP 1: Setup Backend
  ─────────────────────
  cd backend
  python -m venv venv
  # Windows: .\venv\Scripts\Activate.ps1
  # Linux/Mac: source venv/bin/activate
  pip install -r requirements.txt
  cp .env.example .env
  # Edit .env with your database credentials

□ STEP 2: Setup Database
  ──────────────────────
  # Create PostgreSQL database (see ISSUE #3 above)
  psql -U flood_user -d flood_prediction_db < ../database/schema.sql

□ STEP 3: Train ML Model
  ──────────────────────
  cd ../ml
  python train_model.py
  cp ml_model.joblib ../backend/

□ STEP 4: Start MQTT Broker
  ─────────────────────────
  mosquitto -c iot-device/mosquitto.conf
  # Or: sudo systemctl start mosquitto (Linux)

□ STEP 5: Start Backend Server
  ────────────────────────────
  cd backend
  source venv/bin/activate
  python backend.py
  # Should show: Uvicorn running on http://0.0.0.0:8000

□ STEP 6: Start Web Dashboard
  ───────────────────────────
  cd dashboard
  python3 -m http.server 3000
  # Or use Nginx for production

□ STEP 7: Test Everything
  ───────────────────────
  # Test API
  curl http://localhost:8000/health
  
  # Access API Docs
  Open browser: http://localhost:8000/docs
  
  # Access Dashboard
  Open browser: http://localhost:3000
  
  # Test MQTT
  mosquitto_pub -h localhost -u backend_server -P backend_server_pass -t test -m "hello"

✅ EVERYTHING WORKING!


═══════════════════════════════════════════════════════════════════════════════


⚡ COMMON QUICK FIXES
═══════════════════════════════════════════════════════════════════════════════

❌ "Command not found: python"
✅ Use "python3" instead on Linux/Mac

❌ "Permission denied" on shell scripts
✅ Run: chmod +x setup.sh

❌ Port already in use
✅ Kill the process (see ISSUE #5) or use different port

❌ "Database connection refused"
✅ Make sure PostgreSQL is running:
   Windows: Check Services
   Linux: sudo systemctl status postgresql
   Mac: brew services list

❌ "MQTT connection refused"
✅ Make sure Mosquitto is running (see ISSUE #4)

❌ "Virtual environment not activated"
✅ Run: source venv/bin/activate (Linux/Mac)
   or: .\venv\Scripts\Activate.ps1 (Windows)

❌ "Requirements not installing"
✅ Upgrade pip first:
   pip install --upgrade pip
   Then try again:
   pip install -r requirements.txt


═══════════════════════════════════════════════════════════════════════════════


📞 IF PROBLEMS PERSIST
═══════════════════════════════════════════════════════════════════════════════

1. Check the logs:
   - Terminal output for error messages
   - Backend logs: journalctl -u flood-api -f
   - MQTT logs: tail -f /var/log/mosquitto/mosquitto.log

2. Verify prerequisites:
   - Python 3.8+: python --version
   - PostgreSQL: psql --version
   - Node.js: node --version (if using Node)
   - Flutter: flutter --version (for mobile)

3. Check documentation:
   - README.md: Full guide
   - QUICKSTART.md: 5-minute setup
   - ARCHITECTURE.md: System design
   - docs/ folder: Additional guides

4. Run diagnostics:
   - flutter doctor (for Flutter issues)
   - psql -U flood_user -d flood_prediction_db (for DB)
   - mosquitto -v (for MQTT)
   - curl http://localhost:8000/health (for API)


═══════════════════════════════════════════════════════════════════════════════


✅ PROBLEM SOLVING SUMMARY
═══════════════════════════════════════════════════════════════════════════════

Issue               | Root Cause              | Solution
────────────────────────────────────────────────────────────────────
Arduino libraries   | IDE not configured      | Use Arduino IDE or PlatformIO
Venv not created    | Missing activation      | Run python -m venv venv
Database missing    | Not initialized         | Create DB with schema.sql
MQTT won't start    | Service not running     | Start mosquitto service
Backend won't start | Port in use             | Kill process or use diff port
ML model missing    | Not trained yet         | Run train_model.py
CORS errors         | Already fixed in code   | No action needed
Env vars missing    | .env file missing       | Copy .env.example → .env
Flutter app fails   | SDK not installed       | Install Flutter and Android SDK
Dashboard 404       | Server not started      | Run http.server or Nginx


═══════════════════════════════════════════════════════════════════════════════

                          ✅ YOU'RE ALL SET!

                    Follow the checklist above to fix any issues.
                    Then run the test commands to verify everything works.

═══════════════════════════════════════════════════════════════════════════════
