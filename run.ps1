Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Revenue Leakage Detection System" -ForegroundColor Cyan
Write-Host " 6-Method Implementation" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[Step 1/4] Setting up database..." -ForegroundColor Yellow
if (Test-Path "revenue_leakage.db") {
    Write-Host "Database exists. Skipping creation." -ForegroundColor Green
} else {
    Write-Host "Creating database..." -ForegroundColor Yellow
    python backend/database.py
    Write-Host ""
    Write-Host "Generating sample data with all 6 leakage types..." -ForegroundColor Yellow
    python dataset/generate_sample_data.py
}
Write-Host ""

Write-Host "[Step 2/4] Starting backend server..." -ForegroundColor Yellow
Write-Host "Backend URL: http://localhost:8000" -ForegroundColor Green
Start-Process python -ArgumentList "backend/app.py" -WindowStyle Normal
Start-Sleep -Seconds 3
Write-Host "Backend started!" -ForegroundColor Green
Write-Host ""

Write-Host "[Step 3/4] Opening dashboard..." -ForegroundColor Yellow
Start-Sleep -Seconds 2
Start-Process "frontend/index.html"
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " SYSTEM READY!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NEXT STEPS:" -ForegroundColor Yellow
Write-Host "1. Click 'Train ML Model' button" -ForegroundColor White
Write-Host "2. Click 'Run Detection' button" -ForegroundColor White
Write-Host "3. Click 'AI Insights' to see all 6 methods!" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
