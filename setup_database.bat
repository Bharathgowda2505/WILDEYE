@echo off
echo ========================================
echo Wild Eye Database Setup
echo ========================================
echo.

cd backend

echo Checking Python installation...
python --version
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    pause
    exit /b 1
)

echo.
echo Installing required packages...
python -m pip install mysql-connector-python python-dotenv -q

echo.
echo Running database setup...
python setup_database.py

echo.
echo ========================================
echo Database setup complete!
echo ========================================
pause

