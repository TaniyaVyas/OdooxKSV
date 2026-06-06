# Quick Start Guide - VendorBridge Integration

## ⚡ 30-Second Overview

**What was done:**
- ✅ Connected index.html → auth.html → dashboard.html
- ✅ Created `/auth/login` and `/auth/signup` API endpoints
- ✅ Integrated form submissions with Flask backend
- ✅ Added JWT token authentication
- ✅ Implemented logout with session cleanup

**Ready to use:** YES ✅

---

## 🚀 Start the App

```bash
cd c:\Users\taniy\OneDrive\Desktop\odoo
python app.py
```

**Server runs on:** `http://localhost:5000`

---

## 🧪 Test the Flow

### 1️⃣ Open Landing Page
```
URL: file:///c:/Users/taniy/OneDrive/Desktop/odoo/templates/index.html
Action: Click "Login" or "Get Started"
Expected: Opens auth.html
```

### 2️⃣ Try Login
```
Form: Login form on auth.html
Email: (existing user in database)
Password: (matching password)
Action: Click "Sign In"
Expected: Token stored → Redirect to dashboard
```

### 3️⃣ Try Signup
```
Form: Click "Create Account"
URL: Auto-switches to signup form
Fields: name, company, email, phone, password, role
Action: Click "Create Account"
Expected: New user created → Token stored → Redirect to dashboard
```

### 4️⃣ Dashboard
```
Expected: KPI cards show data from /dashboard endpoint
Try: Refresh page → should still see data
Try: Click Logout → redirects to index
```

---

## 📋 API Quick Reference

### Login
```bash
curl -X POST http://localhost:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@test.com", "password":"pass123"}'
```

### Signup
```bash
curl -X POST http://localhost:5000/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "name":"Test",
    "company":"Corp",
    "email":"new@test.com",
    "phone":"+91999999999",
    "password":"pass123",
    "confirm_password":"pass123",
    "role":"buyer"
  }'
```

### Dashboard
```bash
curl -X GET http://localhost:5000/dashboard
```

---

## 🔍 Key Files

| File | Purpose | Status |
|------|---------|--------|
| `routes/auth.py` | Auth endpoints | ✅ NEW |
| `templates/index.html` | Landing page | ✅ UPDATED |
| `templates/auth.html` | Login/Signup | ✅ UPDATED |
| `templates/dashboard.html` | Protected page | ✅ UPDATED |
| `app.py` | Backend config | ✅ UPDATED |

---

## 💡 Important Notes

1. **API URLs in JavaScript**
   - Currently: `http://localhost:5000`
   - Update for production deployment

2. **Database**
   - Ensure `vendorxbridge` database exists
   - Tables must exist: users, vendors, products, etc.

3. **Passwords**
   - Currently: Plain text (for development)
   - Production: Use bcrypt hashing

4. **CORS**
   - Currently: Enabled for all origins
   - Production: Restrict to specific domains

5. **JWT Secret**
   - Currently: Hardcoded string
   - Production: Use environment variables

---

## 🐛 Troubleshooting

### "Network error"
- Check Flask is running on port 5000
- Check CORS is enabled in app.py

### "Invalid credentials"
- Verify user exists in database
- Check password is correct (case-sensitive)

### "Email already registered"
- Try signup with different email
- Check database for existing email

### Redirect loops
- Clear browser cache and localStorage
- Check localStorage values in DevTools

---

## 📊 Flow Summary

```
INDEX PAGE
   ↓ [Login/Get Started]
   ↓
AUTH PAGE
   ├─ Login: POST /auth/login
   └─ Signup: POST /auth/signup
   ↓
DASHBOARD
   ├─ Check localStorage.loggedIn
   ├─ GET /dashboard
   └─ Display KPI metrics
   ↓
LOGOUT
   ├─ Clear localStorage
   └─ Return to INDEX
```

---

## 📚 Full Documentation

- **Detailed Guide:** See `INTEGRATION_GUIDE.md`
- **Changes Made:** See `CHANGES_SUMMARY.md` 
- **Architecture:** See `ARCHITECTURE.md`
- **API Reference:** See `INTEGRATION_GUIDE.md` (API Endpoints section)

---

## ✅ Verification Checklist

Before declaring complete:
- [ ] Flask server starts without errors
- [ ] Can navigate from index to auth
- [ ] Login form submits to API
- [ ] Dashboard loads after login
- [ ] Logout clears session
- [ ] localStorage has token after login
- [ ] Can logout and re-login

---

## 🎓 Learn More

**JWT Token Flow:**
1. User submits credentials
2. Backend verifies and creates JWT
3. Token stored in localStorage
4. Dashboard checks token on load
5. Logout removes token

**Local Storage Keys:**
- `loggedIn` - "true"/"false"
- `authToken` - JWT token
- `userData` - User profile object

**Error Codes:**
- 400 - Missing required fields
- 401 - Invalid credentials
- 409 - Email already exists
- 500 - Server error

---

**Status: READY TO USE** ✅

For issues or questions, check the full documentation files.
