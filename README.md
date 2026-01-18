# 💰 Revenue Leakage Detection System

An advanced AI-powered system for detecting and analyzing revenue leakage using Machine Learning, Deep Learning, and RAG (Retrieval-Augmented Generation) technologies.

## 🚀 Features

### **6 Advanced Detection Methods**
1. **Unpaid Transactions** - Rule-based detection of unpaid invoices
2. **Excessive Discounts** - Identifies discounts above threshold (20%)
3. **ML/DL Anomaly Detection** - Machine Learning and Deep Learning models for pattern recognition
4. **Duplicate Transactions** - Detects potentially duplicate or erroneous transactions
5. **High-Risk Customers** - AI-powered customer risk assessment
6. **Aging Payments** - Time-based analysis of pending payments

### **AI Technologies**
- **Machine Learning**: Isolation Forest, Random Forest
- **Deep Learning**: Neural Networks with attention mechanism
- **RAG System**: Intelligent explanations and insights
- **Ensemble Methods**: Combining multiple models for accuracy

### **System Capabilities**
- 🔍 Real-time leakage detection
- 📊 Dynamic dashboard with live statistics
- 🤖 AI-powered explanations and recommendations
- 📁 CSV dataset upload and processing
- 🔐 Secure login system with role-based access
- 📱 Responsive web interface
- 📈 Advanced analytics and reporting

## 🛠️ Technology Stack

**Backend:**
- FastAPI (Python web framework)
- SQLite (Database)
- Scikit-learn (Machine Learning)
- TensorFlow/Keras (Deep Learning)
- Pandas/NumPy (Data processing)

**Frontend:**
- HTML5/CSS3/JavaScript
- Classic business design
- Responsive layout
- Real-time updates

**AI/ML:**
- Isolation Forest (Anomaly detection)
- Random Forest (Classification)
- Neural Networks (Deep learning)
- RAG (Retrieval-Augmented Generation)

## 📋 Prerequisites

- Python 3.8 or higher
- pip (Python package manager)
- Git (for version control)

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/revenue-leakage-detection.git
cd revenue-leakage-detection
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. Run the System
```bash
# Option 1: Use the batch file (Windows)
START_SYSTEM.bat

# Option 2: Manual start
python backend/simple_backend.py
```

### 4. Access the Application
- Open your browser and go to: `http://localhost:8000`
- Login with demo credentials:
  - **Admin**: username: `admin`, password: `admin123`
  - **Analyst**: username: `analyst`, password: `analyst123`
  - **Viewer**: username: `viewer`, password: `viewer123`

## 📁 Project Structure

```
revenue-leakage-detection/
├── backend/
│   ├── simple_backend.py      # Main FastAPI backend
│   ├── database.py            # Database utilities
│   └── ml_integration.py      # ML/AI integration
├── frontend/
│   ├── dashboard.html         # Main dashboard
│   ├── transactions.html      # Transactions page
│   ├── alerts.html           # Alerts management
│   ├── customers.html        # Customer analysis
│   ├── ai-insights.html      # AI insights page
│   ├── dataset.html          # Dataset upload
│   ├── login.html            # Login page
│   ├── style.css             # Main stylesheet
│   └── *.js                  # JavaScript files
├── ai_models/
│   ├── leakage_detector.py   # Advanced ML/DL models
│   └── rag_explainer.py      # RAG explanation system
├── dataset/
│   └── generate_sample_data.py # Sample data generator
├── requirements.txt          # Python dependencies
├── README.md                # This file
└── .gitignore               # Git ignore rules
```

## 🔧 Configuration

### Environment Setup
The system works out of the box with SQLite database. For production:

1. **Database**: Configure database connection in `backend/simple_backend.py`
2. **AI Models**: Models are trained automatically on first use
3. **Security**: Update login credentials in production

### Dataset Upload
1. Go to the Dataset page
2. Download the CSV template
3. Fill with your transaction data
4. Upload and run detection

**Required CSV columns:**
- `customer_name` (string)
- `amount` (decimal)
- `payment_status` (paid/pending/unpaid)
- `discount` (percentage, optional)
- `transaction_date` (ISO format, optional)

## 🤖 AI Model Training

The system automatically trains ML/DL models:

```python
# Manual training via API
POST /train-model

# Automatic training during detection
POST /detect-leakage
```

**Models trained:**
- Isolation Forest (unsupervised anomaly detection)
- Random Forest (supervised classification)
- Deep Neural Network (pattern recognition)

## 📊 API Endpoints

### Core Endpoints
- `GET /` - System status
- `GET /dashboard-stats` - Dashboard statistics
- `POST /detect-leakage` - Run detection
- `POST /train-model` - Train AI models
- `GET /ai-explanation` - Get AI insights

### Data Endpoints
- `GET /transactions` - Get transactions
- `GET /leakage-alerts` - Get alerts
- `POST /upload-dataset` - Upload CSV data
- `GET /dataset-template` - Download template

### Authentication
- `POST /login` - User authentication
- `GET /user-info` - User information

## 🔍 Detection Methods Details

### Method 1: Unpaid Transactions
- **Logic**: Identifies transactions with `payment_status = 'unpaid'`
- **Risk Score**: 0.85
- **Impact**: Direct revenue loss

### Method 2: Excessive Discounts
- **Logic**: Detects discounts > 20%
- **Risk Score**: 0.75
- **Impact**: Margin erosion

### Method 3: ML/DL Anomaly Detection
- **Models**: Isolation Forest + Random Forest + Neural Network
- **Features**: Amount, discount, customer patterns, time-based features
- **Risk Score**: Variable based on model confidence

### Method 4: Duplicate Detection
- **Logic**: Same customer, amount, and timeframe
- **Risk Score**: 0.85
- **Impact**: Potential refunds/disputes

### Method 5: High-Risk Customers
- **Logic**: Multiple unpaid transactions or high discounts
- **Risk Score**: 0.75
- **Impact**: Concentrated risk exposure

### Method 6: Aging Payments
- **Logic**: Pending payments > 7 days
- **Risk Score**: Increases with age (0.5 + days/30)
- **Impact**: Cash flow and bad debt risk

## 📈 Performance Metrics

The system provides detailed performance analytics:
- **Detection Rate**: Percentage of transactions flagged
- **Amount at Risk**: Total dollar value of flagged transactions
- **Method Effectiveness**: Performance of each detection method
- **Risk Distribution**: Breakdown by risk levels

## 🔐 Security Features

- **Authentication**: Role-based login system
- **Authorization**: Different access levels (Admin/Analyst/Viewer)
- **Data Validation**: Input sanitization and validation
- **SQL Injection Protection**: Parameterized queries
- **Session Management**: Secure session handling

## 🚀 Deployment

### Local Development
```bash
python backend/simple_backend.py
```

### Production Deployment
1. **Environment Variables**: Set production configurations
2. **Database**: Use PostgreSQL or MySQL for production
3. **Security**: Update authentication and use HTTPS
4. **Scaling**: Use Gunicorn/Uvicorn with multiple workers

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- Create an issue on GitHub
- Check the documentation files in the project
- Review the `HOW_TO_RUN.txt` for troubleshooting

## 🎯 Future Enhancements

- [ ] Real-time streaming detection
- [ ] Advanced visualization dashboards
- [ ] Integration with ERP systems
- [ ] Mobile application
- [ ] Advanced ML model optimization
- [ ] Multi-tenant support
- [ ] API rate limiting
- [ ] Advanced reporting features

## 📊 System Requirements

**Minimum:**
- Python 3.8+
- 4GB RAM
- 2GB disk space

**Recommended:**
- Python 3.9+
- 8GB RAM
- 5GB disk space
- GPU for faster ML training (optional)

---

**Built with ❤️ using advanced AI technologies for intelligent revenue leakage detection.**
