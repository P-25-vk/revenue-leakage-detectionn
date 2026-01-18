@echo off
cls
echo ========================================
echo  Revenue Leakage Detection System
echo  Complete Startup
echo ========================================
echo.

REM Check if database exists
if not exist revenue_leakage.db (
    echo [1/4] Creating database...
    python backend/database.py
    echo.
    echo [2/4] Generating sample data...
    python dataset/generate_sample_data.py
    echo.
) else (
    echo [1/4] Database exists - skipping creation
    echo [2/4] Sample data exists - skipping generation
    echo.
)

echo [3/4] Starting Backend Server...
echo Backend URL: http://localhost:8000
start "Backend Server" python backend/app.py
timeout /t 3 /nobreak >nul
echo Backend started!
echo.

echo [4/4] Starting Frontend Server...
echo Frontend URL: http://localhost:8080
start "Frontend Server" python start_frontend_server.py
timeout /t 2 /nobreak >nul
echo.

echo ========================================
echo  SYSTEM READY!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:8080
echo.
echo Browser will open automatically...
echo.
echo NEXT STEPS:
echo 1. Click "Train ML Model"
echo 2. Click "Run Detection"
echo 3. Click "AI Insights"
echo.
echo To stop: Close both server windows
echo ========================================
echo.
pause
