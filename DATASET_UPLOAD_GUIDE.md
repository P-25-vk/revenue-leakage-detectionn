# 📁 Dataset Upload Feature - Complete Guide

## 🎯 NEW FEATURE: Upload Your Own Dataset!

You can now upload your own CSV files and run revenue leakage detection on your actual business data!

---

## 🚀 How to Use Dataset Upload

### Step 1: Access Dataset Page
- Open your browser to: `http://localhost:8080/dataset.html`
- Or click "Dataset" in the navigation menu

### Step 2: Prepare Your CSV File
Your CSV file must contain these **required columns**:
- `customer_name` - Customer name (text)
- `amount` - Transaction amount (decimal, e.g., 1500.00)
- `payment_status` - Must be: paid, pending, or unpaid

**Optional columns** (will use defaults if missing):
- `discount` - Discount percentage (default: 0)
- `transaction_date` - ISO date format (default: current time)

### Step 3: Download Template (Recommended)
1. Click "Download Template" button
2. This gives you a properly formatted CSV file
3. Replace the sample data with your real data
4. Save the file

### Step 4: Upload Your Data
1. **Drag & Drop**: Drag your CSV file into the upload area
2. **Or Browse**: Click "Browse Files" to select your CSV
3. Wait for upload and processing to complete
4. Check for any error messages

### Step 5: Run Analysis
1. Click "Run Full Analysis" 
2. System will train ML model on your data
3. All 6 detection methods will analyze your transactions
4. Results will be available in dashboard

---

## 📊 Sample CSV Format

```csv
customer_name,amount,payment_status,discount,transaction_date
John Smith,1500.00,paid,5.0,2024-01-15T10:30:00
Jane Doe,2300.50,pending,15.0,2024-01-16T14:20:00
Bob Johnson,850.00,unpaid,0.0,2024-01-17T09:15:00
Alice Brown,4200.00,paid,25.0,2024-01-18T16:45:00
Charlie Wilson,1200.00,pending,10.0,2024-01-19T11:30:00
```

---

## ✅ What Happens After Upload

### 1. Data Processing
- CSV is validated for required columns
- Customers are automatically created
- Transactions are imported into database
- Data quality checks are performed

### 2. ML Model Training
- Isolation Forest model trains on your data
- Learns normal transaction patterns
- Prepares for anomaly detection

### 3. 6-Method Detection
- **Method 1**: Finds unpaid transactions
- **Method 2**: Detects excessive discounts (>20%)
- **Method 3**: ML identifies abnormal amounts
- **Method 4**: Locates duplicate transactions
- **Method 5**: Identifies high-risk customers
- **Method 6**: Finds aging pending payments

### 4. Results Available
- Dashboard shows real-time KPIs
- Alerts page lists all detected leakages
- Customers page shows risk analysis
- AI Insights provides explanations

---

## 🔧 Technical Requirements

### File Format
- **Type**: CSV (Comma Separated Values)
- **Encoding**: UTF-8
- **Size**: No specific limit (reasonable file sizes recommended)

### Column Requirements
| Column | Type | Required | Example | Notes |
|--------|------|----------|---------|-------|
| customer_name | Text | ✅ Yes | "John Smith" | Customer identifier |
| amount | Decimal | ✅ Yes | 1500.00 | Transaction amount |
| payment_status | Text | ✅ Yes | "paid" | Must be: paid/pending/unpaid |
| discount | Decimal | ❌ No | 5.0 | Percentage (0-100) |
| transaction_date | DateTime | ❌ No | "2024-01-15T10:30:00" | ISO format |

---

## 🚨 Common Issues & Solutions

### Upload Errors

**"Missing required columns"**
- Check your CSV has: customer_name, amount, payment_status
- Column names must match exactly (case-sensitive)

**"Invalid payment status"**
- Only use: paid, pending, unpaid (lowercase)
- Check for typos or extra spaces

**"File format not supported"**
- Only CSV files are accepted
- Make sure file extension is .csv

### Data Quality Issues

**"No transactions found"**
- Check CSV file has data rows (not just headers)
- Ensure amount column has valid numbers

**"Detection finds no leakages"**
- Your data might be very clean (good!)
- Try the sample template to test the system
- Check if payment_status values are varied

---

## 💡 Best Practices

### Data Preparation
1. **Clean your data** before upload
2. **Remove duplicates** if not testing for them
3. **Standardize customer names** (avoid "John Smith" vs "J. Smith")
4. **Use consistent date formats**

### Testing Approach
1. **Start small** - Upload 50-100 transactions first
2. **Test with template** - Verify system works
3. **Upload real data** - Use your actual business data
4. **Review results** - Check if detection makes sense

### Analysis Workflow
1. **Upload data** → **Run analysis** → **Review dashboard**
2. **Check alerts** → **Analyze customers** → **Get AI insights**
3. **Export results** → **Take action** → **Upload new data**

---

## 🎯 Use Cases

### Business Scenarios
- **Monthly revenue audits**
- **Customer payment analysis**
- **Discount policy compliance**
- **Fraud detection**
- **Process improvement**

### Data Sources
- **Accounting systems** (QuickBooks, SAP, etc.)
- **CRM exports** (Salesforce, HubSpot, etc.)
- **E-commerce platforms** (Shopify, WooCommerce, etc.)
- **Custom databases**
- **Excel/Google Sheets**

---

## 🔗 Quick Links

- **Dataset Upload**: http://localhost:8080/dataset.html
- **Dashboard**: http://localhost:8080/dashboard.html
- **Test System**: http://localhost:8080/test_system.html

---

## 🎉 Success!

Your Revenue Leakage Detection System now supports:
- ✅ **Custom dataset upload**
- ✅ **Real-time data processing**
- ✅ **Automatic ML training**
- ✅ **6-method detection**
- ✅ **Professional results**

**Upload your data and discover hidden revenue leakages!** 🚀