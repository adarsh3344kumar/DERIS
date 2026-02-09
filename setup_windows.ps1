#!/usr/bin/env powershell
# ============================================
# FLOOD PREDICTION SYSTEM - QUICK FIX SCRIPT
# Windows PowerShell Setup
# ============================================
#
# Usage: 
#   1. Open PowerShell in project folder
#   2. Run: .\setup_windows.ps1
#   3. Follow prompts
#
# This script will:
#   - Create virtual environment
#   - Install dependencies
#   - Setup database
#   - Train ML model
#   - Create .env file
#

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  FLOOD PREDICTION SYSTEM SETUP" -ForegroundColor Cyan
Write-Host "  Windows PowerShell Edition" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# ============== CHECK PREREQUISITES ============== #

Write-Host "[1] Checking prerequisites..." -ForegroundColor Yellow

$python_check = python --version 2>$null
if (-not $python_check) {
    Write-Host "❌ Python not found!" -ForegroundColor Red
    Write-Host "   Please install Python 3.8+ from python.org" -ForegroundColor Red
    exit 1
}
Write-Host "✓ Python: $python_check" -ForegroundColor Green

$git_check = git --version 2>$null
if ($git_check) {
    Write-Host "✓ Git: Found" -ForegroundColor Green
} else {
    Write-Host "⚠ Git: Not found (optional)" -ForegroundColor Yellow
}

# ============== SETUP BACKEND ============== #

Write-Host ""
Write-Host "[2] Setting up Backend..." -ForegroundColor Yellow

Set-Location backend

# Create virtual environment
Write-Host "   Creating virtual environment..." -ForegroundColor Gray
python -m venv venv
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to create virtual environment" -ForegroundColor Red
    exit 1
}

# Activate virtual environment
Write-Host "   Activating virtual environment..." -ForegroundColor Gray
& .\venv\Scripts\Activate.ps1

# Upgrade pip
Write-Host "   Upgrading pip..." -ForegroundColor Gray
python -m pip install --upgrade pip

# Install dependencies
Write-Host "   Installing dependencies..." -ForegroundColor Gray
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Backend setup complete" -ForegroundColor Green

# ============== CREATE .ENV FILE ============== #

Write-Host ""
Write-Host "[3] Creating .env file..." -ForegroundColor Yellow

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "✓ Created .env file" -ForegroundColor Green
    Write-Host ""
    Write-Host "⚠ IMPORTANT: Edit .env with your configuration" -ForegroundColor Yellow
    Write-Host "   nano .env (or use any text editor)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Required values to change:" -ForegroundColor Yellow
    Write-Host "  - DATABASE_URL (PostgreSQL connection)" -ForegroundColor Gray
    Write-Host "  - MQTT_BROKER (MQTT server address)" -ForegroundColor Gray
    Write-Host "  - MQTT credentials (username/password)" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host "✓ .env file already exists" -ForegroundColor Green
}

# ============== TRAIN ML MODEL ============== #

Write-Host ""
Write-Host "[4] Training ML Model..." -ForegroundColor Yellow

Set-Location ../ml

Write-Host "   This may take 1-2 minutes..." -ForegroundColor Gray
python train_model.py
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ ML model training failed (optional)" -ForegroundColor Yellow
    Write-Host "   You can train it later: python train_model.py" -ForegroundColor Gray
} else {
    Write-Host "✓ ML model trained successfully" -ForegroundColor Green
    
    # Copy model to backend
    Copy-Item "ml_model.joblib" "../backend/" -Force
    Write-Host "✓ Model copied to backend" -ForegroundColor Green
}

# ============== COMPLETION ============== #

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  SETUP COMPLETE!" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Configure environment variables:" -ForegroundColor Gray
Write-Host "   notepad backend\.env" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Setup PostgreSQL Database:" -ForegroundColor Gray
Write-Host "   - Install PostgreSQL from postgresql.org (if not already)" -ForegroundColor Gray
Write-Host "   - Create database: createdb flood_prediction_db" -ForegroundColor Gray
Write-Host "   - Initialize schema: psql -U flood_user -d flood_prediction_db < database\schema.sql" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Start MQTT Broker (new PowerShell):" -ForegroundColor Gray
Write-Host "   mosquitto -c iot-device\mosquitto.conf" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Start Backend Server (new PowerShell):" -ForegroundColor Gray
Write-Host "   cd backend" -ForegroundColor Gray
Write-Host "   .\venv\Scripts\Activate.ps1" -ForegroundColor Gray
Write-Host "   python backend.py" -ForegroundColor Gray
Write-Host ""
Write-Host "5. Start Web Dashboard (new PowerShell):" -ForegroundColor Gray
Write-Host "   cd dashboard" -ForegroundColor Gray
Write-Host "   python -m http.server 3000" -ForegroundColor Gray
Write-Host ""
Write-Host "6. Test the system:" -ForegroundColor Gray
Write-Host "   API Docs: http://localhost:8000/docs" -ForegroundColor Gray
Write-Host "   Dashboard: http://localhost:3000" -ForegroundColor Gray
Write-Host "   Health Check: http://localhost:8000/health" -ForegroundColor Gray
Write-Host ""
Write-Host "📖 Read ISSUES_AND_SOLUTIONS.md if you encounter any problems!" -ForegroundColor Cyan
Write-Host ""
