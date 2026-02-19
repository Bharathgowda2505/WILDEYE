@echo off
echo ========================================
echo Wild Eye Database Test
echo ========================================
echo.

cd backend

echo Testing database connection and functionality...
python test_database.py

echo.
pause

