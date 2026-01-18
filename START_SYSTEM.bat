@echo off
cls
echo ========================================
echo  Revenue Leakage Detection System
echo  6-Method Implementation
echo ========================================
echo.

echo [Step 1/4] Checking database...
if not exist revenue_leakage.db (
    echo Database not found. Creating new database...
    python backend/database.py
    echo.
    echo [Step 2/4] Generating sample data with all 6 leakage types...
    python dataset/generate_sample_data.py
) else (
    echo Database found. Skipping data generation.
    echo To regenerate data, run: regenerate_data.bat
)
echo.

echo [Step 3/4] Starting backend server...
echo Backend will run on: http://localhost:8000
echo.
start "Revenue Leakage Backend" python backend/app.py
timeout /t 3 /nobreak >nul
echo Backend started!
echo.

echo [Step 4/4] Opening dashboard...
timeout /t 2 /nobreak >nul
start "" "%CD%\frontend\index.html"
echo.

echo ========================================
echo  SYSTEM READY!
echo ========================================
echo.
echo Backend: http://localhost:8000
echo Frontend: Opened in browser
echo.
echo NEXT STEPS:
echo 1. Click "Train ML Model" button
echo 2. Click "Run Detection" button
echo 3. Click "AI Insights" to see all 6 methods!
echo.
echo To stop backend: Close the backend window
echo.
echo ========================================
echo.
pause
