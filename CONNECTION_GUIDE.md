# Frontend-Backend Connection Guide

## ✅ Current Status

**Backend**: Running on `http://localhost:8000` (Process ID: 8)
**Frontend**: Running on `http://localhost:8080` (Process ID: 7)

---

## 🔌 How to Verify Connection

### Method 1: Open Test Page
1. Open browser
2. Go to: `http://localhost:8080/test_connection.html`
3. Click "Test Connection" button
4. Should show ✅ Connection Successful

### Method 2: Check Browser Console
1. Open dashboard: `http://localhost:8080`
2. Press F12 (Developer Tools)
3. Go to Console tab
4. Look for:
   - ✅ No red errors = Connected
   - ❌ CORS errors or Network errors = Not connected

### Method 3: Check Backend Logs
Look at the backend terminal window for:
```
INFO: GET /dashboard-stats - 200 OK
INFO: GET /transactions - 200 OK
INFO: GET /leakage-alerts - 200 OK
```

---

## 🚀 How to Access the System

### Option 1: Use Running Servers (Current)
```
Backend:  Already running on port 8000
Frontend: Already running on port 8080

Just open: http://localhost:8080
```

### Option 2: Restart Everything
```
1. Close both server windows
2. Double-click: RUN_PROJECT.bat
3. Wait for browser to open
```

---

## 🔧 Troubleshooting

### Problem: Dashboard shows $0 and no data

**Solution 1: Refresh the page**
```
Press Ctrl + R or F5
```

**Solution 2: Check browser console**
```
1. Press F12
2. Look for errors in Console tab
3. If you see CORS errors, restart backend
```

**Solution 3: Restart both servers**
```
1. Close both terminal windows
2. Run: RUN_PROJECT.bat
```

### Problem: "Failed to fetch" errors

**Cause**: Backend not running or wrong URL

**Solution**:
```
1. Check backend is running: http://localhost:8000
2. Check frontend URL is: http://localhost:8080
3. NOT file:///... (this won't work!)
```

### Problem: CORS errors in console

**Cause**: CORS not configured properly

**Solution**: Backend already has CORS enabled. Just restart:
```
1. Stop backend (Ctrl+C in terminal)
2. Run: python backend/app.py
```

---

## 📊 What Should Work

When properly connected, you should see:

### Dashboard Statistics
- Total Revenue: $XXX,XXX.XX (not $0)
- Leakage Detected: XX (not 0)
- High Risk Alerts: X (not 0)

### Transactions Table
- Shows 10 recent transactions
- Customer names visible
- Amounts and dates showing

### Buttons
- "Train ML Model" - Works, shows notification
- "Run Detection" - Works, shows results
- "AI Insights" - Works, shows analysis

---

## 🧪 Testing Steps

### Step 1: Test Basic Connection
```
1. Open: http://localhost:8080/test_connection.html
2. Click "Test Connection"
3. Should see: ✅ Connection Successful!
```

### Step 2: Test Dashboard
```
1. Open: http://localhost:8080
2. Check if numbers appear (not $0)
3. Check if tables have data
```

### Step 3: Test Model Training
```
1. Click "Train ML Model"
2. Should see green notification
3. Backend logs should show: "Model trained on 55 transactions"
```

### Step 4: Test Detection
```
1. Click "Run Detection"
2. Should see notification with count
3. Alerts table should populate
4. Each alert shows method number
```

### Step 5: Test AI Insights
```
1. Click "AI Insights"
2. Should see gradient panel
3. Shows breakdown by 6 methods
4. Shows recommendations
```

---

## 📝 Backend API Endpoints

All these should work from frontend:

```
GET  /                    - API status
GET  /dashboard-stats     - Dashboard statistics
GET  /customers           - List customers
GET  /transactions        - List transactions
GET  /leakage-alerts      - List alerts
POST /train-model         - Train ML model
POST /detect-leakage      - Run detection
GET  /ai-explanation      - Get AI insights
```

---

## 🔍 How to Check Connection in Browser

### Open Developer Tools (F12)

**Network Tab:**
- Should see requests to localhost:8000
- Status should be 200 (green)
- If red (failed), backend not responding

**Console Tab:**
- Should see: "🚀 Revenue Leakage Detection System"
- Should see: "System initialized successfully!"
- No red errors

---

## ✅ Connection Checklist

Before using the system, verify:

- [ ] Backend running on port 8000
- [ ] Frontend running on port 8080
- [ ] Browser open to http://localhost:8080 (NOT file:///)
- [ ] Dashboard shows numbers (not $0)
- [ ] Transactions table has data
- [ ] No errors in browser console (F12)
- [ ] Backend logs show API requests

---

## 🎯 Quick Fix Commands

### Restart Backend Only
```
Ctrl+C in backend terminal
python backend/app.py
```

### Restart Frontend Only
```
Ctrl+C in frontend terminal
python start_frontend_server.py
```

### Restart Everything
```
Close all terminals
Double-click: RUN_PROJECT.bat
```

### Test Connection
```
Open: http://localhost:8080/test_connection.html
```

---

## 📞 Still Having Issues?

### Check These:

1. **Both servers running?**
   - Backend terminal shows "Uvicorn running"
   - Frontend terminal shows "Frontend Server Started"

2. **Correct URLs?**
   - Frontend: http://localhost:8080
   - Backend: http://localhost:8000
   - NOT file:/// URLs!

3. **Firewall blocking?**
   - Allow Python through firewall
   - Allow ports 8000 and 8080

4. **Browser cache?**
   - Hard refresh: Ctrl + Shift + R
   - Or clear cache

---

## 🎉 When Everything Works

You should see:
- ✅ Dashboard loads with data
- ✅ Statistics show real numbers
- ✅ Tables populated with transactions
- ✅ Buttons work and show notifications
- ✅ AI insights generate properly
- ✅ All 6 methods appear in results

**The system is fully dynamic and connected!**

---

## 📚 Related Files

- `test_connection.html` - Connection test page
- `RUN_PROJECT.bat` - Start everything
- `VERIFY_CONNECTION.bat` - Check connection status
- `SYSTEM_IS_RUNNING.txt` - Current status info
