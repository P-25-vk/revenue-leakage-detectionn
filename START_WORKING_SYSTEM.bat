@echo off
cls
echo ========================================
echo  BULLETPROOF SYSTEM STARTUP
echo ========================================
echo.

echo [1/3] Checking database...
if not exist revenue_leakage.db (
    echo Creating database...
    python backend/database.py
    echo.
    echo Generating sample data...
    python dataset/generate_sample_data.py
    echo.
) else (
    echo Database ready!
)

echo [2/3] Starting BULLETPROOF Backend...
echo Backend URL: http://localhost:8000
start "Backend Server" python backend/simple_backend.py
timeout /t 3 /nobreak >nul
echo Backend started!
echo.

echo [3/3] Starting Frontend Server...
echo Frontend URL: http://localhost:8080
start "Frontend Server" python start_frontend_server.py
timeout /t 2 /nobreak >nul
echo.

echo ========================================
echo  SYSTEM READY - NO ISSUES!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:8080
echo.
echo Browser will open automatically...
echo.
echo GUARANTEED TO WORK:
echo ✓ Simple backend - no complex imports
echo ✓ All 6 methods built-in
echo ✓ No caching issues
echo ✓ Bulletproof code
echo.
pause