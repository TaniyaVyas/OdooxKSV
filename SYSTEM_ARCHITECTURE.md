# 🏗️ System Architecture Diagram

## Complete Connection Map

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         VENDORBRIDGE SYSTEM ARCHITECTURE                    │
└─────────────────────────────────────────────────────────────────────────────┘

┌────────────────────────────────────────────────────────────────────────────┐
│                            FRONTEND LAYER (HTML/CSS/JS)                     │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐         │
│  │  index.html      │  │  auth.html       │  │  dashboard.html  │         │
│  │  (Landing Page)  │  │  (Login/Signup)  │  │  (Protected KPI) │         │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘         │
│           │                     │                     │                    │
│           └─────────────────────┼─────────────────────┘                    │
│                                 │                                          │
│                    JavaScript fetch() API Calls                            │
│                                 │                                          │
└─────────────────────┬───────────────────────┬──────────────────────────────┘
                      │                       │
          HTTP Requests (JSON)    Responses (JSON)
                      │                       │
┌─────────────────────▼───────────────────────▼──────────────────────────────┐
│                        BACKEND LAYER (Flask Python)                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│                              app.py (HUB)                                  │
│                                  │                                         │
│       ┌──────────────────────────┼──────────────────────────────┐          │
│       │                          │                              │          │
│  CORS Enabled           Blueprint Registration          Error Handlers    │
│  ✅ GET/POST            ✅ 12 route modules             ✅ 404/500/403    │
│  ✅ PUT/DELETE          ✅ All prefixes                 ✅ Logging        │
│  ✅ OPTIONS             ✅ Proper routing               ✅ Responses      │
│       │                          │                              │          │
│       └──────────────┬───────────┼───────────┬──────────────────┘          │
│                      │           │           │                            │
│    ┌─────────────────▼─┐  ┌──────▼────┐  ┌──▼──────────────────┐         │
│    │   ROUTE MODULES   │  │  SERVICES │  │   ERROR HANDLERS   │         │
│    │  (API Endpoints)  │  │ (Business │  │   (Responses)      │         │
│    │                   │  │   Logic)  │  │                    │         │
│    │ ✅ auth.py        │  │           │  │ • 404 - Not Found  │         │
│    │ ✅ user.py        │  │ • analytics   │ • 500 - Server Err │         │
│    │ ✅ product.py     │  │ • recommend.. │ • 403 - Forbidden  │         │
│    │ ✅ vendor.py      │  │           │  │                    │         │
│    │ ✅ order.py       │  │           │  │ Request Logging:   │         │
│    │ ✅ dashboard.py   │  └───────────┘  │ • Method logged    │         │
│    │ ✅ quotation.py   │                 │ • Path logged      │         │
│    │ ✅ requirement.py │                 │ • Status logged    │         │
│    │ ✅ review.py      │                 └────────────────────┘         │
│    │ ✅ notification.py│                                                 │
│    │ ✅ recommendation │                                                 │
│    │ ✅ vendor_perf.py │                                                 │
│    └────────┬──────────┘                                                 │
│             │                                                            │
│         Query/Insert/Update/Delete Operations                           │
│             │                                                            │
└─────────────┼────────────────────────────────────────────────────────────┘
              │
              ▼
┌────────────────────────────────────────────────────────────────────────────┐
│                           MODELS LAYER (Data)                              │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ✅ user.py              ✅ quotation.py       ✅ review.py                │
│  ✅ vender.py            ✅ requirement.py     ✅ notification.py           │
│  ✅ product.py           ✅ recommendation.py  ✅ vendor_performance.py     │
│  ✅ order.py                                                               │
│                                                                             │
│  (Each model handles CRUD operations for its entity)                      │
│                                                                             │
└─────────────┬────────────────────────────────────────────────────────────┘
              │
              │ MySQL Connection (Host: localhost, DB: vendorxbridge)
              │
              ▼
┌────────────────────────────────────────────────────────────────────────────┐
│                        DATABASE LAYER (MySQL)                              │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Database: vendorxbridge                                                   │
│                                                                             │
│  Tables:                                                                   │
│  ✅ users               → Store user credentials & profiles                │
│  ✅ vendors             → Store vendor information                         │
│  ✅ products            → Store product catalog                            │
│  ✅ orders              → Store order records                              │
│  ✅ requirements        → Store buyer requirements                         │
│  ✅ quotations          → Store vendor quotations                          │
│  ✅ reviews             → Store product reviews                            │
│  ✅ notifications       → Store system notifications                       │
│  ✅ recommendations     → Store AI recommendations                         │
│                                                                             │
└────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 Request-Response Cycle

```
┌────────────────────────────────────────────────────────────────────────────┐
│                    COMPLETE REQUEST-RESPONSE CYCLE                         │
└────────────────────────────────────────────────────────────────────────────┘

Step 1: USER ACTION (Frontend)
┌──────────────────────┐
│ User clicks button   │
│ or submits form      │
└──────────┬───────────┘
           │
           ▼
Step 2: JAVASCRIPT EXECUTES (Frontend)
┌──────────────────────────────────────┐
│ fetch('/api/endpoint', {             │
│   method: 'POST',                    │
│   headers: { 'Authorization': '...'} │
│   body: JSON.stringify(data)         │
│ })                                   │
└──────────┬───────────────────────────┘
           │
           ▼
Step 3: HTTP REQUEST SENT (Network)
┌──────────────────────────────────────┐
│ POST /auth/login                     │
│ Content-Type: application/json       │
│ Authorization: Bearer <token>        │
│ Body: {"email": "...", "password"..}│
└──────────┬───────────────────────────┘
           │
           ▼
Step 4: FLASK RECEIVES (Backend)
┌──────────────────────────────────────┐
│ app.py @before_request hooks         │
│ Request logged                       │
│ CORS validated                       │
└──────────┬───────────────────────────┘
           │
           ▼
Step 5: ROUTE HANDLER EXECUTES (Backend)
┌──────────────────────────────────────┐
│ routes/auth.py @auth_bp.route()      │
│ Validate request data                │
│ Check authorization                  │
│ Call model layer                     │
└──────────┬───────────────────────────┘
           │
           ▼
Step 6: MODEL QUERIES DATABASE (Backend)
┌──────────────────────────────────────┐
│ models/user.py User.authenticate()   │
│ Query: SELECT * FROM users WHERE ... │
│ Validate credentials                 │
│ Business logic processing            │
└──────────┬───────────────────────────┘
           │
           ▼
Step 7: DATABASE RETURNS DATA (MySQL)
┌──────────────────────────────────────┐
│ users table query results            │
│ Data fetched or inserted             │
│ Transaction committed                │
└──────────┬───────────────────────────┘
           │
           ▼
Step 8: MODEL RETURNS TO ROUTE (Backend)
┌──────────────────────────────────────┐
│ Process results                      │
│ Prepare response data                │
│ Generate JWT token                   │
└──────────┬───────────────────────────┘
           │
           ▼
Step 9: ROUTE RETURNS RESPONSE (Backend)
┌──────────────────────────────────────┐
│ return jsonify({                     │
│   "success": true,                   │
│   "token": "eyJ...",                 │
│   "user": {...}                      │
│ }), 200                              │
└──────────┬───────────────────────────┘
           │
           ▼
Step 10: FLASK LOGS & SENDS (Backend)
┌──────────────────────────────────────┐
│ app.py @after_request hooks          │
│ Response logged                      │
│ Status code 200                      │
│ CORS headers added                   │
└──────────┬───────────────────────────┘
           │
           ▼
Step 11: HTTP RESPONSE SENT (Network)
┌──────────────────────────────────────┐
│ HTTP/1.1 200 OK                      │
│ Content-Type: application/json       │
│ Access-Control-Allow-Origin: *       │
│ Body: {"success": true, "token"...}  │
└──────────┬───────────────────────────┘
           │
           ▼
Step 12: JAVASCRIPT HANDLES (Frontend)
┌──────────────────────────────────────┐
│ .then(response => response.json())   │
│ .then(data => {                      │
│   localStorage.setItem('authToken')  │
│   localStorage.setItem('userData')   │
│   window.location.href = '...'       │
│ })                                   │
└──────────┬───────────────────────────┘
           │
           ▼
Step 13: PAGE UPDATES (Frontend)
┌──────────────────────────────────────┐
│ User redirected to dashboard         │
│ New page loads with data             │
│ UI renders with results              │
└──────────────────────────────────────┘
```

---

## 📍 Connection Points Matrix

```
┌──────────────────┬─────────────────────────┬──────────────────────────┐
│ Frontend File    │ Backend Route           │ Database Table           │
├──────────────────┼─────────────────────────┼──────────────────────────┤
│ index.html       │ / (GET)                 │ -                        │
│ auth.html        │ /auth/login (POST)      │ users                    │
│ auth.html        │ /auth/signup (POST)     │ users                    │
│ auth.html        │ /auth/verify (POST)     │ users                    │
│ dashboard.html   │ /dashboard (GET)        │ vendors, products,       │
│                  │                         │ requirements, quotations,│
│                  │                         │ orders, reviews,         │
│                  │                         │ notifications            │
│ (All pages)      │ /users (GET)            │ users                    │
│ (All pages)      │ /products (GET)         │ products                 │
│ (All pages)      │ /vendors (GET)          │ vendors                  │
│ (All pages)      │ /orders (GET)           │ orders                   │
│ (All pages)      │ /requirements (GET)     │ requirements             │
│ (All pages)      │ /quotations (GET)       │ quotations               │
│ (All pages)      │ /reviews (GET)          │ reviews                  │
│ (All pages)      │ /notifications (GET)    │ notifications            │
│ (All pages)      │ /recommendations (GET)  │ recommendations          │
│ (All pages)      │ /vendor-performance     │ vendor_performance       │
└──────────────────┴─────────────────────────┴──────────────────────────┘
```

---

## 🔐 Authentication & Authorization Flow

```
┌────────────────────────────────────────────────────────────────────────────┐
│                    JWT AUTHENTICATION FLOW                                 │
└────────────────────────────────────────────────────────────────────────────┘

┌─ Frontend ──────────────────────────────────────────────────────────────────┐
│                                                                             │
│  ┌─ User Action ──────────────────────────────────────────────────────┐   │
│  │ 1. User fills login form                                           │   │
│  │ 2. Click "Login" button                                            │   │
│  │ 3. Form validation runs                                            │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
│                   │                                                      │
│  ┌─ Data Sending ─▼──────────────────────────────────────────────────┐   │
│  │ POST /auth/login                                                   │   │
│  │ { email: "user@example.com", password: "pass123" }                │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
└─────────────────┼────────────────────────────────────────────────────────┘
                  │
                  ▼
┌─ Backend ───────────────────────────────────────────────────────────────────┐
│                                                                             │
│  ┌─ Route Handler ─────────────────────────────────────────────────┐      │
│  │ @auth_bp.route("/auth/login", methods=["POST"])                 │      │
│  │ def login():                                                     │      │
│  │   data = request.get_json()                                      │      │
│  └────────────────┬─────────────────────────────────────────────────┘     │
│                   │                                                        │
│  ┌─ Validation ───▼──────────────────────────────────────────────────┐    │
│  │ 1. Check email not empty                                          │    │
│  │ 2. Check password not empty                                       │    │
│  │ 3. Query database for user                                        │    │
│  └────────────────┬─────────────────────────────────────────────────┘    │
│                   │                                                        │
│  ┌─ Database ─────▼──────────────────────────────────────────────────┐    │
│  │ SELECT * FROM users WHERE email = "user@example.com"              │    │
│  │ Result: User found with id=1, email, hashed_password             │    │
│  └────────────────┬─────────────────────────────────────────────────┘    │
│                   │                                                        │
│  ┌─ Verification─▼──────────────────────────────────────────────────┐    │
│  │ 1. Compare password with stored password                          │    │
│  │ 2. If mismatch: return 401 "Invalid credentials"                 │    │
│  │ 3. If match: continue to token generation                        │    │
│  └────────────────┬─────────────────────────────────────────────────┘    │
│                   │                                                        │
│  ┌─ JWT Generation ──────────────────────────────────────────────────┐   │
│  │ token = jwt.encode({                                              │   │
│  │   "user_id": 1,                                                   │   │
│  │   "email": "user@example.com",                                    │   │
│  │   "role": "buyer",                                                │   │
│  │   "exp": datetime.utcnow() + timedelta(hours=24)                 │   │
│  │ }, SECRET_KEY, algorithm="HS256")                                │   │
│  │                                                                   │   │
│  │ Token format: header.payload.signature                           │   │
│  │ Valid for: 24 hours                                              │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
│                   │                                                        │
│  ┌─ Response ─────▼──────────────────────────────────────────────────┐   │
│  │ return jsonify({                                                  │   │
│  │   "success": true,                                                │   │
│  │   "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",           │   │
│  │   "user": { "id": 1, "email": "...", "name": "...",             │   │
│  │   "role": "buyer" }                                               │   │
│  │ }), 200                                                            │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
└─────────────────┼────────────────────────────────────────────────────────┘
                  │
                  ▼
┌─ Frontend ──────────────────────────────────────────────────────────────────┐
│                                                                             │
│  ┌─ Token Storage ─────────────────────────────────────────────────┐      │
│  │ localStorage.setItem("authToken", response.token)               │      │
│  │ localStorage.setItem("userData", JSON.stringify(response.user)) │      │
│  │ localStorage.setItem("loggedIn", "true")                        │      │
│  └────────────────┬─────────────────────────────────────────────────┘     │
│                   │                                                        │
│  ┌─ Navigation ───▼──────────────────────────────────────────────────┐    │
│  │ window.location.href = "dashboard.html"                           │    │
│  └────────────────┬─────────────────────────────────────────────────┘    │
│                   │                                                        │
│  ┌─ Protected Access ────▼─────────────────────────────────────────────┐  │
│  │ dashboard.html loads                                              │  │
│  │ 1. Check localStorage.loggedIn                                    │  │
│  │ 2. If not present: redirect to auth.html                          │  │
│  │ 3. If present: fetch /dashboard with Authorization header         │  │
│  │                                                                    │  │
│  │ fetch('/dashboard', {                                             │  │
│  │   headers: {                                                       │  │
│  │     'Authorization': 'Bearer ' + localStorage.authToken           │  │
│  │   }                                                                │  │
│  │ })                                                                 │  │
│  └────────────────┬─────────────────────────────────────────────────┘  │
└─────────────────┼────────────────────────────────────────────────────────┘
                  │
                  ▼
┌─ Backend ───────────────────────────────────────────────────────────────────┐
│                                                                             │
│  ┌─ Token Verification ──────────────────────────────────────────────┐    │
│  │ 1. Extract token from Authorization header                        │    │
│  │ 2. jwt.decode(token, SECRET_KEY, algorithms=["HS256"])            │    │
│  │ 3. Check expiry date                                              │    │
│  │ 4. If invalid: return 401 "Invalid token"                         │    │
│  │ 5. If valid: extract user_id from payload                         │    │
│  └────────────────┬─────────────────────────────────────────────────┘    │
│                   │                                                        │
│  ┌─ Protected Route Execution ──▼────────────────────────────────────┐   │
│  │ @dashboard_bp.route("/dashboard")                                │   │
│  │ def dashboard():                                                  │   │
│  │   # Token already verified above                                  │   │
│  │   # User is authenticated                                         │   │
│  │   # Proceed with dashboard logic                                  │   │
│  │   return jsonify({...}), 200                                      │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
│                   │                                                        │
│  ┌─ Response ─────▼──────────────────────────────────────────────────┐   │
│  │ {                                                                 │   │
│  │   "vendors": 512,                                                 │   │
│  │   "products": 3412,                                               │   │
│  │   "requirements": 142,                                            │   │
│  │   "quotations": 1204,                                             │   │
│  │   "orders": 842,                                                  │   │
│  │   "reviews": 318,                                                 │   │
│  │   "notifications": 14                                             │   │
│  │ }                                                                 │   │
│  └────────────────┬─────────────────────────────────────────────────┘   │
└─────────────────┼────────────────────────────────────────────────────────┘
                  │
                  ▼
┌─ Frontend ──────────────────────────────────────────────────────────────────┐
│                                                                             │
│  Dashboard displays KPI metrics:                                           │
│  - 512 Vendors                                                             │
│  - 3,412 Products                                                          │
│  - 142 Requirements                                                        │
│  - 1,204 Quotations                                                        │
│  - 842 Orders                                                              │
│  - 318 Reviews                                                             │
│  - 14 Notifications                                                        │
│                                                                             │
└────────────────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Quick Reference

**Everything Connected:**
- ✅ 12 route modules
- ✅ 11 data models
- ✅ 1 Flask hub (app.py)
- ✅ 3 Frontend templates
- ✅ 9 MySQL tables
- ✅ CORS enabled
- ✅ JWT authentication
- ✅ Error handling

**Status:** Ready to run! 🚀
