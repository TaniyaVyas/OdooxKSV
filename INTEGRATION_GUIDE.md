# Frontend-to-Backend Integration Guide

## 🎯 Overview
Complete user flow integration connecting the landing page → authentication → dashboard with backend API endpoints.

## 🔄 User Flow

```
Index Page (index.html)
    ↓ [Click Login/Get Started]
    ↓
Auth Page (auth.html)
    ├─ Login: POST /auth/login
    └─ Signup: POST /auth/signup
    ↓
Dashboard (dashboard.html)
    ├─ Fetch: GET /dashboard
    └─ [Click Logout]
    ↓
Back to Index Page
```

## 🚀 Getting Started

### Prerequisites
- Python 3.8+
- Flask with CORS
- MySQL database
- PyJWT library

### Installation
```bash
pip install flask flask-cors mysql-connector-python pyjwt
```

### Database Setup
Ensure your MySQL database has these tables:
- `users` (id, name, company, email, phone, password, role, created_at)
- `vendors`, `products`, `requirements`, `quotations`, `orders`, `reviews`, `notifications`

### Running the Application
```bash
cd c:\Users\taniy\OneDrive\Desktop\odoo
python app.py
```
The app will run on `http://localhost:5000`

## 📡 API Endpoints

### Authentication Routes

#### POST `/auth/login`
**Login user with credentials**
```json
Request:
{
    "email": "user@company.com",
    "password": "password123"
}

Response (Success - 200):
{
    "success": true,
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "user": {
        "id": 1,
        "email": "user@company.com",
        "name": "John Doe",
        "role": "buyer"
    }
}

Response (Error - 401):
{
    "error": "Invalid credentials"
}
```

#### POST `/auth/signup`
**Register new user**
```json
Request:
{
    "name": "John Doe",
    "company": "Acme Corp",
    "email": "john@acme.com",
    "phone": "+91 98765 43210",
    "password": "password123",
    "confirm_password": "password123",
    "role": "buyer"
}

Response (Success - 201):
{
    "success": true,
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "user": {
        "id": 2,
        "email": "john@acme.com",
        "name": "John Doe",
        "role": "buyer"
    }
}

Response (Error - 409):
{
    "error": "Email already registered"
}
```

#### POST `/auth/verify`
**Verify JWT token**
```json
Request Header:
Authorization: Bearer <token>

Response (Success - 200):
{
    "success": true,
    "user": {
        "id": 1,
        "email": "user@company.com",
        "name": "John Doe",
        "role": "buyer"
    }
}
```

### Dashboard Route

#### GET `/dashboard`
**Fetch dashboard metrics**
```json
Response (200):
{
    "vendors": 512,
    "products": 3412,
    "requirements": 142,
    "quotations": 1204,
    "orders": 842,
    "reviews": 318,
    "notifications": 14
}
```

## 🔐 Authentication Flow

1. **User submits login/signup form on auth.html**
   - Form data validated on client-side

2. **POST request to backend API**
   - Credentials sent as JSON
   - Backend validates against MySQL database

3. **Token Generation (on success)**
   - JWT token created with 24-hour expiry
   - Contains: user_id, email, role, exp time

4. **Token Storage**
   - `localStorage.authToken` - JWT token
   - `localStorage.userData` - User profile JSON
   - `localStorage.loggedIn` - "true"

5. **Dashboard Access**
   - Page checks `localStorage.loggedIn`
   - If missing → redirects to auth.html
   - If present → loads dashboard data

6. **Logout**
   - Clears all localStorage items
   - Redirects to index.html

## 🎨 Frontend Files

### `templates/index.html`
Landing page with navigation to auth
- Login button → `href="auth.html"`
- Register button → `href="auth.html?mode=signup"`
- Get Started buttons → `href="auth.html"`

### `templates/auth.html`
Authentication page with API integration
- Login form → calls `POST /auth/login`
- Signup form → calls `POST /auth/signup`
- URL parameter support: `?mode=signup` auto-switches to signup form
- JWT token handling and localStorage storage

### `templates/dashboard.html`
Protected dashboard page
- Auth check: validates `localStorage.loggedIn`
- Data loading: calls `GET /dashboard`
- Displays KPI metrics
- Logout button: clears storage and returns to index

## 🔧 Backend Files

### `routes/auth.py`
Authentication endpoints
- `login()` - validates credentials, returns JWT
- `signup()` - creates user, returns JWT
- `verify_token()` - validates JWT token

### `app.py`
Flask application setup
- CORS enabled for frontend-backend communication
- Auth blueprint registered
- All route blueprints registered

## 📊 Data Storage

### localStorage (Client-side)
```javascript
localStorage.setItem("loggedIn", "true");
localStorage.setItem("authToken", "jwt_token_here");
localStorage.setItem("userData", JSON.stringify({
    id: 1,
    email: "user@company.com",
    name: "John Doe",
    role: "buyer"
}));
```

### Database (Server-side)
- User credentials stored in `users` table
- Password stored as plain text (consider bcrypt hashing for production)
- JWT tokens NOT stored (stateless authentication)

## ⚠️ Important Notes

### CORS
- CORS is enabled on backend (`flask_cors.CORS(app)`)
- Allows requests from all origins
- For production, restrict to specific domains

### API URLs
- All API calls use `http://localhost:5000`
- Update this for production deployment

### Password Handling
- Current implementation: plain text comparison
- For production: use werkzeug's `generate_password_hash()` and `check_password_hash()`

### JWT Token
- Secret key: `"vendorbridge-secret-key-2024"`
- For production: use environment variables
- Expiry: 24 hours
- Algorithm: HS256

## 🧪 Testing Workflow

### 1. Test Index → Auth Navigation
- Open `index.html`
- Click "Login" button
- Verify redirects to `auth.html`

### 2. Test Login Flow
- Access `auth.html`
- Enter valid email/password
- Verify success toast
- Check localStorage for token
- Verify redirect to `dashboard.html`

### 3. Test Signup Flow
- Click "Create Account" on auth page
- Fill form with test data
- Verify success message
- Check database for new user
- Check localStorage for token

### 4. Test Dashboard
- Verify KPI cards display correct numbers
- Check console for `/dashboard` API call
- Verify data refreshes on page load

### 5. Test Logout
- Click logout button on dashboard
- Verify redirect to `index.html`
- Check localStorage is cleared
- Access `dashboard.html` directly
- Verify redirects to `auth.html`

## 📝 Sample Test Data

### Login Test
- Email: `admin@vendorbridge.com`
- Password: `admin123`

### Signup Test
- Name: `Test User`
- Company: `Test Corp`
- Email: `test@example.com`
- Phone: `+91 98765 43210`
- Password: `test@123`
- Role: `buyer`

## 🚨 Troubleshooting

### "Network error. Please try again"
- Check Flask server is running on port 5000
- Verify CORS is enabled
- Check browser console for CORS errors

### "Invalid credentials"
- Verify email exists in database
- Check password matches exactly
- Note: Passwords are case-sensitive

### "Email already registered"
- Try signup with different email
- Check database for existing email

### Redirect loops
- Clear localStorage and reload
- Check `localStorage.getItem("loggedIn")`
- Verify auth endpoints are working

### Dashboard shows 0 values
- Check if tables exist in database
- Verify queries in `/dashboard` endpoint
- Check database connection string

## 📚 Related Files
- `routes/dashboard.py` - Dashboard API endpoint
- `routes/user.py` - User management endpoints
- `utils/db.py` - Database connection utility
- `models/user.py` - User model

## 🎓 Key Technologies
- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Backend**: Python Flask, MySQL
- **Security**: JWT tokens, CORS
- **Database**: MySQL Connector

---

**Last Updated**: 2024  
**Status**: ✅ Complete Integration
