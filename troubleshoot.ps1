#!/usr/bin/env powershell
# ============================================
# FLOOD PREDICTION SYSTEM - TROUBLESHOOTING
# ============================================
#
# This script automatically fixes common issues
#
# Usage: .\troubleshoot.ps1
#

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Flood Prediction System - Troubleshooting & Auto-Fix     ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# ============== MENU ============== #

do {
    Write-Host "What issue are you experiencing?" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Backend server won't start (ModuleNotFoundError)" -ForegroundColor Gray
    Write-Host "2. .env file not found" -ForegroundColor Gray
    Write-Host "3. Database connection error" -ForegroundColor Gray
    Write-Host "4. MQTT broker not running" -ForegroundColor Gray
    Write-Host "5. Port 8000 already in use" -ForegroundColor Gray
    Write-Host "6. Virtual environment not activated" -ForegroundColor Gray
    Write-Host "7. ML model file not found" -ForegroundColor Gray
    Write-Host "8. All of the above - Run complete setup" -ForegroundColor Gray
    Write-Host "9. Exit" -ForegroundColor Gray
    Write-Host ""
    
    $choice = Read-Host "Enter choice (1-9)"
    
    switch ($choice) {
        "1" {
            Write-Host ""
            Write-Host "🔧 Fixing: Backend server won't start" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Navigate to backend directory" -ForegroundColor Gray
            Set-Location backend
            Write-Host ""
            Write-Host "Step 2: Create virtual environment" -ForegroundColor Gray
            python -m venv venv
            Write-Host ""
            Write-Host "Step 3: Activate virtual environment" -ForegroundColor Gray
            & .\venv\Scripts\Activate.ps1
            Write-Host ""
            Write-Host "Step 4: Install dependencies" -ForegroundColor Gray
            pip install --upgrade pip
            pip install -r requirements.txt
            Write-Host ""
            Write-Host "✅ Backend dependencies installed!" -ForegroundColor Green
            Write-Host "Try running: python backend.py" -ForegroundColor Yellow
            Set-Location ..
            Read-Host "Press Enter to continue"
        }
        
        "2" {
            Write-Host ""
            Write-Host "🔧 Fixing: .env file not found" -ForegroundColor Yellow
            Write-Host ""
            if (Test-Path "backend\.env") {
                Write-Host "✅ .env file already exists" -ForegroundColor Green
            } else {
                Write-Host "Creating .env file from template..." -ForegroundColor Gray
                Copy-Item "backend\.env.example" "backend\.env"
                Write-Host "✅ .env file created" -ForegroundColor Green
                Write-Host ""
                Write-Host "⚠️  Important: Edit backend\.env and update:" -ForegroundColor Yellow
                Write-Host "  - DATABASE_URL" -ForegroundColor Gray
                Write-Host "  - MQTT_BROKER and MQTT credentials" -ForegroundColor Gray
                Write-Host "  - Alert settings (optional)" -ForegroundColor Gray
            }
            Write-Host ""
            Write-Host "Default values in .env:" -ForegroundColor Yellow
            Write-Host "  DATABASE_URL = postgresql://flood_user:flood_password@localhost:5432/flood_prediction_db" -ForegroundColor Gray
            Write-Host "  MQTT_BROKER = localhost" -ForegroundColor Gray
            Write-Host "  MQTT_PORT = 1883" -ForegroundColor Gray
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
        "3" {
            Write-Host ""
            Write-Host "🔧 Fixing: Database connection error" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Check if PostgreSQL is installed" -ForegroundColor Gray
            $psql = Get-Command psql -ErrorAction SilentlyContinue
            if ($psql) {
                Write-Host "✅ PostgreSQL found" -ForegroundColor Green
            } else {
                Write-Host "❌ PostgreSQL not found!" -ForegroundColor Red
                Write-Host "   Download from: https://www.postgresql.org/download/" -ForegroundColor Yellow
                Write-Host ""
                Read-Host "Press Enter after installing PostgreSQL"
            }
            Write-Host ""
            Write-Host "Step 2: Create database and user" -ForegroundColor Gray
            Write-Host "Run these commands in PostgreSQL:" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "  psql -U postgres" -ForegroundColor Cyan
            Write-Host "  CREATE DATABASE flood_prediction_db;" -ForegroundColor Cyan
            Write-Host "  CREATE USER flood_user WITH PASSWORD 'flood_password';" -ForegroundColor Cyan
            Write-Host "  GRANT ALL PRIVILEGES ON DATABASE flood_prediction_db TO flood_user;" -ForegroundColor Cyan
            Write-Host "  \q" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "Step 3: Load database schema" -ForegroundColor Gray
            Write-Host "  psql -U flood_user -d flood_prediction_db < database\schema.sql" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "Step 4: Verify connection" -ForegroundColor Gray
            Write-Host "  psql -U flood_user -d flood_prediction_db -c 'SELECT 1'" -ForegroundColor Cyan
            Write-Host ""
            Read-Host "Press Enter after completing these steps"
        }
        
        "4" {
            Write-Host ""
            Write-Host "🔧 Fixing: MQTT broker not running" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Check if Mosquitto is installed" -ForegroundColor Gray
            $mosquitto = Get-Command mosquitto -ErrorAction SilentlyContinue
            if ($mosquitto) {
                Write-Host "✅ Mosquitto found" -ForegroundColor Green
                Write-Host ""
                Write-Host "Step 2: Start Mosquitto broker" -ForegroundColor Gray
                Write-Host "Run in a new terminal:" -ForegroundColor Yellow
                Write-Host ""
                Write-Host "  mosquitto -c iot-device\mosquitto.conf" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "The broker should show: 'Listening on port 1883'" -ForegroundColor Gray
            } else {
                Write-Host "❌ Mosquitto not found!" -ForegroundColor Red
                Write-Host "   Download from: https://mosquitto.org/download/" -ForegroundColor Yellow
                Write-Host ""
                Write-Host "After installation, run:" -ForegroundColor Gray
                Write-Host "  mosquitto -c iot-device\mosquitto.conf" -ForegroundColor Cyan
            }
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
        "5" {
            Write-Host ""
            Write-Host "🔧 Fixing: Port 8000 already in use" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Find process using port 8000" -ForegroundColor Gray
            $port_usage = netstat -ano | Select-String ":8000"
            if ($port_usage) {
                Write-Host "Found process(es) using port 8000:" -ForegroundColor Yellow
                Write-Host $port_usage -ForegroundColor Cyan
                Write-Host ""
                $pid = Read-Host "Enter the PID to kill (or press Enter to skip)"
                if ($pid -ne "") {
                    Write-Host "Killing process $pid..." -ForegroundColor Gray
                    taskkill /PID $pid /F
                    Write-Host "✅ Process killed" -ForegroundColor Green
                }
            } else {
                Write-Host "No process found using port 8000" -ForegroundColor Green
            }
            Write-Host ""
            Write-Host "Alternative: Use different port" -ForegroundColor Yellow
            Write-Host "  python backend.py --port 8001" -ForegroundColor Cyan
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
        "6" {
            Write-Host ""
            Write-Host "🔧 Fixing: Virtual environment not activated" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Navigate to backend" -ForegroundColor Gray
            Write-Host "  cd backend" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "Step 2: Create virtual environment (if needed)" -ForegroundColor Gray
            Write-Host "  python -m venv venv" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "Step 3: Activate virtual environment" -ForegroundColor Gray
            Write-Host "  .\venv\Scripts\Activate.ps1" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "You should see (venv) at start of your terminal line" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "If activation fails, try:" -ForegroundColor Yellow
            Write-Host "  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor Cyan
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
        "7" {
            Write-Host ""
            Write-Host "🔧 Fixing: ML model file not found" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Step 1: Check if model exists" -ForegroundColor Gray
            if (Test-Path "backend\ml_model.joblib") {
                Write-Host "✅ ML model found in backend/" -ForegroundColor Green
            } else {
                Write-Host "⚠️  ML model not found - need to train" -ForegroundColor Yellow
                Write-Host ""
                Write-Host "Step 2: Navigate to ml directory" -ForegroundColor Gray
                Write-Host "  cd ml" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "Step 3: Install ML dependencies" -ForegroundColor Gray
                Write-Host "  pip install -r requirements.txt" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "Step 4: Train the model (takes 1-2 minutes)" -ForegroundColor Gray
                Write-Host "  python train_model.py" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "Step 5: Copy model to backend" -ForegroundColor Gray
                Write-Host "  Copy-Item ml_model.joblib ..\backend\" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "The model should appear at: backend\ml_model.joblib" -ForegroundColor Yellow
            }
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
        "8" {
            Write-Host ""
            Write-Host "🔧 Running complete setup..." -ForegroundColor Yellow
            Write-Host ""
            
            # Run complete setup
            & .\setup_windows.ps1
            
            Write-Host ""
            Read-Host "Press Enter to return to menu"
        }
        
        "9" {
            Write-Host ""
            Write-Host "Goodbye! 👋" -ForegroundColor Green
            exit
        }
        
        default {
            Write-Host "Invalid choice. Please enter 1-9." -ForegroundColor Red
        }
    }
    
    Write-Host ""
} while ($true)
