@echo off
title Wild Eye - Quick Start
color 0E

echo ========================================
echo   Wild Eye - Quick Start
echo ========================================
echo.

:: Check if database is set up
echo Checking database...
cd backend
python -c "from models.database import get_db_connection; from flask import Flask; app = Flask(__name__); app.config['MYSQL_HOST'] = 'localhost'; app.config['MYSQL_USER'] = 'root'; app.config['MYSQL_PASSWORD'] = 'root'; app.config['MYSQL_DB'] = 'wild_eye_db'; app.config['MYSQL_CURSORCLASS'] = 'DictCursor'; app.app_context().push(); conn = get_db_connection(); print('OK' if conn else 'NO')" 2>nul
if errorlevel 1 (
    echo [INFO] Database not set up. Running setup...
    cd ..
    call setup_database.bat
    cd backend
)

:: Start backend
echo.
echo Starting Backend Server...
start "Wild Eye Backend" cmd /k "cd /d %~dp0backend && python app.py"

:: Wait a moment
timeout /t 3 /nobreak >nul

:: Start frontend
echo Starting Frontend Server...
cd ..
cd frontend
start "Wild Eye Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"

echo.
echo ========================================
echo   Servers Started!
echo ========================================
echo.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Press any key to exit...
pause >nul

