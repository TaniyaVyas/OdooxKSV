# 🚀 Quick Start - Backend & Frontend Connection

## 1️⃣ **Start the Server**

```bash
cd C:\Users\taniy\OneDrive\Desktop\odoo
python app.py
```

You'll see:
```
🚀 Starting VendorBridge API Server
✅ All route blueprints registered
✅ CORS enabled for frontend communication
✅ Error handlers configured
```

Server running on: **http://localhost:5000**

---

## 2️⃣ **Test Connection (Choose One)**

### Option A: Browser
- Visit: http://localhost:5000/health
- Should see: `{"status": "healthy", "project": "VendorBridge"}`

### Option B: Command Line
```bash
curl http://localhost:5000/health
```

---

## 3️⃣ **What's Connected**

```
✅ app.py                    ← Main hub
    ├── routes/auth.py       ← Login/Signup
    ├── routes/product.py    ← Products
    ├── routes/order.py      ← Orders
    ├── routes/user.py       ← Users
    ├── routes/vender.py     ← Vendors
    ├── routes/dashboard.py  ← Dashboard metrics
    └── [8 more route files] ← Other features
    
✅ Database (MySQL)          ← vendorxbridge
    ├── users table
    ├── products table
    ├── orders table
    └── [8 more tables]
    
✅ Frontend (HTML/JS)        ← Templates folder
    ├── index.html           ← Landing page
    ├── auth.html            ← Login/Signup
    └── dashboard.html       ← Dashboard
```

---

## 4️⃣ **Main API Endpoints**

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/` | GET | API info |
| `/health` | GET | Health check |
| `/auth/login` | POST | User login |
| `/auth/signup` | POST | User registration |
| `/dashboard` | GET | Dashboard metrics |
| `/users` | GET | All users |
| `/products` | GET | All products |
| `/vendors` | GET | All vendors |
| `/orders` | GET | All orders |

---

## 5️⃣ **Test Login Flow**

```bash
# 1. Login
curl -X POST http://localhost:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@vendorbridge.com","password":"admin123"}'

# Response will include:
# {
#   "success": true,
#   "token": "eyJhbGciOiJIUzI1NiIs...",
#   "user": { "id": 1, "email": "...", "name": "...", "role": "..." }
# }

# 2. Use token for protected endpoint
curl http://localhost:5000/dashboard \
  -H "Authorization: Bearer <your-token-here>"
```

---

## 6️⃣ **File Structure (What's Connected)**

```
odoo/
├── app.py ⭐                    ← Flask app (HUB)
├── app_enhanced.py              ← Enhanced version (extra features)
├── config.py                    ← Configuration
│
├── routes/ ⭐                   ← API Endpoints (12 files)
│   ├── auth.py                 ← /auth/* endpoints
│   ├── product.py              ← /products endpoints
│   ├── user.py                 ← /users endpoints
│   ├── order.py                ← /orders endpoints
│   ├── vender.py               ← /vendors endpoints
│   ├── dashboard.py            ← /dashboard endpoint
│   └── [6 more route files]
│
├── models/ ⭐                   ← Data Layer (11 files)
│   ├── user.py                 ← User operations
│   ├── product.py              ← Product operations
│   ├── vender.py               ← Vendor operations
│   └── [8 more model files]
│
├── services/                    ← Business Logic (2 files)
│   ├── analytics.py
│   └── recommendation.py
│
├── utils/ ⭐                    ← Helper Functions
│   ├── db.py                   ← Database connection
│   └── helpers.py              ← Utilities
│
├── templates/ ⭐               ← Frontend (HTML/CSS/JS)
│   ├── index.html              ← Landing page
│   ├── auth.html               ← Login/Signup
│   └── dashboard.html          ← Dashboard
│
├── databse/                     ← Database schemas
└── [Documentation files]
```

⭐ = Actively connected

---

## 7️⃣ **Verify Each Connection**

### ✅ Check app.py is working
```bash
curl http://localhost:5000/health
```

### ✅ Check routes are registered
```bash
curl http://localhost:5000/
# Should show all available endpoints
```

### ✅ Check auth route works
```bash
curl -X POST http://localhost:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123"}'
```

### ✅ Check dashboard route works
```bash
curl http://localhost:5000/dashboard
```

### ✅ Check CORS is enabled
```bash
# CORS headers should be in response
curl -I http://localhost:5000/health
```

---

## 8️⃣ **Common Issues & Fixes**

| Issue | Fix |
|-------|-----|
| `Port 5000 already in use` | `netstat -ano \| find ":5000"` then kill process |
| `ModuleNotFoundError` | Run: `pip install -r requirements.txt` |
| `MySQL connection error` | Check MySQL is running, credentials in `utils/db.py` |
| `CORS error in browser` | CORS is enabled - check browser console |
| `404 on endpoint` | Check endpoint exists and spelling is correct |
| `Token expired` | Login again (24-hour expiry) |

---

## 9️⃣ **How Frontend Calls Backend**

### JavaScript Example (from templates)
```javascript
// Frontend code in auth.html
fetch('http://localhost:5000/auth/login', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    email: 'user@example.com',
    password: 'password123'
  })
})
.then(response => response.json())
.then(data => {
  // Store token in localStorage
  localStorage.setItem('authToken', data.token);
  // Redirect to dashboard
  window.location.href = 'dashboard.html';
})
```

---

## 🔟 **Summary of Connection**

| Component | Status | Notes |
|-----------|--------|-------|
| **app.py** | ✅ Connected | Main Flask app hub |
| **Routes** | ✅ Connected | 12 route modules registered |
| **Models** | ✅ Connected | Data operations ready |
| **Database** | ✅ Connected | MySQL vendorxbridge |
| **Frontend** | ✅ Connected | 3 HTML templates |
| **CORS** | ✅ Enabled | Cross-origin communication |
| **Auth** | ✅ Working | JWT token system |
| **Error Handling** | ✅ Configured | 404, 500, 403 handlers |

---

## 📊 Data Flow Example

```
User enters email & password in auth.html
         ↓
JavaScript sends POST to /auth/login
         ↓
Flask receives request in app.py
         ↓
Routes to auth.py handler
         ↓
Auth module queries MySQL users table
         ↓
Validates credentials
         ↓
Generates JWT token
         ↓
Returns token to frontend
         ↓
Frontend stores in localStorage
         ↓
Frontend redirects to dashboard.html
         ↓
Dashboard fetches /dashboard endpoint
         ↓
Backend queries MySQL for metrics
         ↓
Returns counts to frontend
         ↓
Frontend displays in KPI cards
```

---

## 🎯 Next Steps

1. **✅ Start Server**: `python app.py`
2. **✅ Check Health**: `curl http://localhost:5000/health`
3. **✅ Test Login**: Use credentials from INTEGRATION_GUIDE.md
4. **✅ Test Dashboard**: Verify metrics load
5. **✅ Check Logs**: Watch the terminal for request logs

---

**Everything is connected and ready! Start the server and begin using the app.** 🚀

---

**For detailed information, see**: `BACKEND_FRONTEND_CONNECTION.md`  
**For API reference, see**: `INTEGRATION_GUIDE.md`  
**For quick setup, you're reading it!** 📖
