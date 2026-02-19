@echo off
title Wild Eye - Animal Detection System
color 0A

echo ========================================
echo   Wild Eye - Animal Detection System
echo ========================================
echo.

:: Check if MySQL is needed
echo Checking MySQL setup...
cd backend
python -c "import mysql.connector" 2>nul
if errorlevel 1 (
    echo.
    echo [INFO] MySQL connector not found. Installing...
    python -m pip install mysql-connector-python python-dotenv -q
)

:: Setup database
echo.
echo ========================================
echo   Step 1: Setting up Database
echo ========================================
cd ..
if exist setup_database.bat (
    call setup_database.bat
    if errorlevel 1 (
        echo.
        echo [WARNING] Database setup had issues, but continuing...
        echo [INFO] The app will work without database, but detections won't be saved.
        echo.
        timeout /t 3 /nobreak >nul
    )
) else (
    echo [INFO] Running database setup script...
    cd backend
    python setup_database.py
    cd ..
)

echo.
echo ========================================
echo   Step 2: Starting Backend Server
echo ========================================
echo.

:: Start backend in new window
start "Wild Eye Backend" cmd /k "cd backend && python app.py"

:: Wait a bit for backend to start
timeout /t 5 /nobreak >nul

echo.
echo ========================================
echo   Step 3: Starting Frontend Server
echo ========================================
echo.

:: Start frontend in new window
start "Wild Eye Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Press any key to exit this window...
echo (The backend and frontend will continue running)
pause >nul

