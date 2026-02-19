@echo off
title Wild Eye - Run with Database
color 0A

echo ========================================
echo   Wild Eye - Setting up and Running
echo ========================================
echo.

:: Setup SQLite database
echo Step 1: Setting up SQLite database...
cd backend
python setup_database_simple.py
if errorlevel 1 (
    echo [ERROR] Database setup failed
    pause
    exit /b 1
)
cd ..

echo.
echo Step 2: Starting Backend Server...
start "Wild Eye Backend" cmd /k "cd backend && python app.py"

timeout /t 3 /nobreak >nul

echo.
echo Step 3: Starting Frontend Server...
start "Wild Eye Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Database: SQLite (wild_eye.db)
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Statistics and Detection History are now working!
echo.
pause

