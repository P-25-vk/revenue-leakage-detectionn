@echo off
echo ========================================
echo Regenerating Database with 6 Methods
echo ========================================
echo.

echo Step 1: Deleting old database...
if exist revenue_leakage.db del revenue_leakage.db
echo Done.
echo.

echo Step 2: Creating new database...
python backend/database.py
echo.

echo Step 3: Generating sample data with all 6 leakage types...
python dataset/generate_sample_data.py
echo.

echo ========================================
echo Database regenerated successfully!
echo ========================================
echo.
echo Now you can:
echo 1. Restart backend (if running)
echo 2. Open dashboard
echo 3. Train model
echo 4. Run detection to see all 6 methods!
echo.
pause
