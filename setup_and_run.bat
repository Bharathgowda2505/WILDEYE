@echo off
title Wild Eye - Complete Setup and Run
color 0B

echo ========================================
echo   Wild Eye - Complete Setup
echo ========================================
echo.
echo This script will:
echo   1. Install Python dependencies
echo   2. Install Node.js dependencies
echo   3. Setup database
echo   4. Start backend server
echo   5. Start frontend server
echo.
pause

:: Step 1: Install Python dependencies
echo.
echo ========================================
echo   Step 1: Installing Python Dependencies
echo ========================================
cd backend
if exist requirements.txt (
    echo Installing Python packages...
    python -m pip install -r requirements.txt
    if errorlevel 1 (
        echo [ERROR] Failed to install Python dependencies
        pause
        exit /b 1
    )
    echo [OK] Python dependencies installed
) else (
    echo [WARNING] requirements.txt not found
)
cd ..

:: Step 2: Install Node.js dependencies
echo.
echo ========================================
echo   Step 2: Installing Node.js Dependencies
echo ========================================
cd frontend
if exist package.json (
    echo Installing Node.js packages...
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install Node.js dependencies
        pause
        exit /b 1
    )
    echo [OK] Node.js dependencies installed
) else (
    echo [WARNING] package.json not found
)
cd ..

:: Step 3: Setup database
echo.
echo ========================================
echo   Step 3: Setting up Database
echo ========================================
if exist setup_database.bat (
    call setup_database.bat
) else (
    echo [INFO] Running database setup...
    cd backend
    python setup_database.py
    cd ..
)

:: Step 4: Start backend
echo.
echo ========================================
echo   Step 4: Starting Backend Server
echo ========================================
start "Wild Eye Backend" cmd /k "cd backend && python app.py"

:: Wait for backend to initialize
echo Waiting for backend to start...
timeout /t 5 /nobreak >nul

:: Step 5: Start frontend
echo.
echo ========================================
echo   Step 5: Starting Frontend Server
echo ========================================
start "Wild Eye Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Both servers are running in separate windows.
echo Close those windows to stop the servers.
echo.
pause

