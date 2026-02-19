@echo off
title Test Upload and Display
color 0E

echo ========================================
echo   Testing Upload and Display Flow
echo ========================================
echo.

echo Step 1: Checking database...
cd backend
python -c print("Checking database...")
try:
    import mysql.connector
    conn = mysql.connector.connect(
        host="localhost",
        user="root",
        password=os.getenv("MYSQL_PASSWORD"),
        database="wild_eye_db"
    )
    conn.close()
    print("OK")
except Exception as e:
    print("❌ MySQL connection failed:", e)
    exit(1)
cd ..

echo.
echo Step 2: Testing API endpoint...
curl -s http://localhost:5000/api/detections | python -m json.tool 2>nul
if errorlevel 1 (
    echo [WARNING] Could not test API - make sure backend is running
)

echo.
echo ========================================
echo   Test Complete
echo ========================================
echo.
echo Instructions:
echo 1. Make sure backend is running (start_backend.bat)
echo 2. Make sure frontend is running (start_frontend.bat)
echo 3. Upload an image with animals
echo 4. Check backend console for save messages
echo 5. Check browser console (F12) for fetch messages
echo 6. Check Detections tab - should show uploaded detections
echo.
pause

