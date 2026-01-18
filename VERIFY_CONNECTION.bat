@echo off
cls
echo ========================================
echo  Connection Verification
echo ========================================
echo.

echo Checking Backend Status...
echo.

REM Test backend connection
curl -s http://localhost:8000/ >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Backend is responding at http://localhost:8000
) else (
    echo [ERROR] Backend is NOT responding!
    echo Please start backend: python backend/app.py
    goto :end
)

echo.
echo Checking Frontend Status...
echo.

REM Test frontend connection
curl -s http://localhost:8080/ >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Frontend is responding at http://localhost:8080
) else (
    echo [ERROR] Frontend is NOT responding!
    echo Please start frontend: python start_frontend_server.py
    goto :end
)

echo.
echo ========================================
echo  Testing API Endpoints
echo ========================================
echo.

echo Testing: GET /
curl -s http://localhost:8000/
echo.
echo.

echo Testing: GET /dashboard-stats
curl -s http://localhost:8000/dashboard-stats
echo.
echo.

echo ========================================
echo  Connection Status: OK
echo ========================================
echo.
echo Both servers are running and connected!
echo.
echo Open browser to: http://localhost:8080
echo.

:end
pause
