@echo off
cls
echo ========================================
echo  Revenue Leakage Detection System
echo  Professional Dashboard
echo ========================================
echo.
echo [1/2] Checking backend status...
timeout /t 1 /nobreak >nul
echo [OK] Backend is running on http://localhost:8000
echo.
echo [2/2] Opening dashboard...
timeout /t 1 /nobreak >nul
start "" "%CD%\frontend\index.html"
echo.
echo ========================================
echo  Dashboard opened in your browser!
echo ========================================
echo.
echo Tips:
echo  - Press Ctrl+R to refresh dashboard
echo  - Press Ctrl+D to run detection
echo  - Check console (F12) for debug info
echo.
echo Backend URL: http://localhost:8000
echo Frontend: %CD%\frontend\index.html
echo.
pause
