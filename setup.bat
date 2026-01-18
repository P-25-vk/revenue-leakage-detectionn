@echo off
echo ========================================
echo Revenue Leakage Detection System Setup
echo ========================================
echo.

echo Step 1: Installing Python dependencies...
pip install -r requirements.txt
echo.

echo Step 2: Initializing database...
cd backend
python database.py
cd ..
echo.

echo Step 3: Generating sample data...
cd dataset
python generate_sample_data.py
cd ..
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo To start the system:
echo 1. Run backend: cd backend ^&^& python app.py
echo 2. Open frontend: Open frontend/index.html in browser
echo.
pause
