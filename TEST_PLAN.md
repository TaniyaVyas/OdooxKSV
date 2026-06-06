# Frontend-Backend Integration Test Plan

## Pre-Test Checklist

- [ ] Flask server running on `http://localhost:5000`
- [ ] MySQL database `vendorxbridge` is accessible
- [ ] All required tables exist (users, vendors, products, etc.)
- [ ] Browser console is open (F12 Developer Tools)
- [ ] Test user account exists in database

---

## Test Scenario 1: Landing Page Navigation

**Objective:** Verify all navigation buttons route to auth page

### Test Case 1.1: Login Button
1. Open `index.html` in browser
2. Locate navbar with logo
3. Click "Login" button
4. **Expected:** Redirects to `auth.html`
5. **Expected:** Login form is visible
6. ✅ PASS / ❌ FAIL

### Test Case 1.2: Register Button  
1. From navbar on `index.html`
2. Click "Register" button
3. **Expected:** Redirects to `auth.html?mode=signup`
4. **Expected:** Signup form is visible
5. ✅ PASS / ❌ FAIL

### Test Case 1.3: Get Started (Top)
1. From navbar "Get Started" button
2. Click button
3. **Expected:** Redirects to `auth.html`
4. **Expected:** Login form is visible
5. ✅ PASS / ❌ FAIL

### Test Case 1.4: Start Now (Hero)
1. Scroll down to hero section
2. Click "Start Now" button
3. **Expected:** Redirects to `auth.html`
4. ✅ PASS / ❌ FAIL

### Test Case 1.5: Explore Platform
1. In hero section
2. Click "Explore Platform" button
3. **Expected:** Redirects to `auth.html`
4. ✅ PASS / ❌ FAIL

### Test Case 1.6: CTA Get Started
1. Scroll to CTA section at bottom
2. Click "Get Started" button
3. **Expected:** Redirects to `auth.html`
4. ✅ PASS / ❌ FAIL

### Test Case 1.7: CTA Book Demo
1. In CTA section
2. Click "Book Demo" button
3. **Expected:** Redirects to `auth.html`
4. ✅ PASS / ❌ FAIL

---

## Test Scenario 2: Authentication - Login

**Objective:** Verify login flow works correctly

### Test Case 2.1: Valid Login
1. Open `auth.html` (login form should show)
2. Enter valid email: (existing user)
3. Enter correct password
4. Click "Sign In"
5. **Expected:** Loading state shows
6. **Expected:** Toast: "Login successful..."
7. **Expected:** Redirects to `dashboard.html`
8. **Expected:** localStorage has `loggedIn = "true"`
9. **Expected:** localStorage has `authToken = "jwt_token"`
10. ✅ PASS / ❌ FAIL

**Check Console:**
```javascript
// In browser console:
localStorage.getItem("loggedIn")     // Should be "true"
localStorage.getItem("authToken")   // Should be long JWT string
localStorage.getItem("userData")    // Should be JSON object
```

### Test Case 2.2: Invalid Email
1. Open `auth.html`
2. Enter non-existent email
3. Enter any password
4. Click "Sign In"
5. **Expected:** Toast shows error message
6. **Expected:** Stays on auth page
7. **Expected:** Form inputs cleared
8. ✅ PASS / ❌ FAIL

### Test Case 2.3: Wrong Password
1. Open `auth.html`
2. Enter valid email
3. Enter incorrect password
4. Click "Sign In"
5. **Expected:** Toast: "Invalid credentials"
6. **Expected:** Stays on auth page
7. ✅ PASS / ❌ FAIL

### Test Case 2.4: Missing Email
1. Open `auth.html`
2. Leave email blank
3. Enter password
4. Click "Sign In"
5. **Expected:** Browser validation error
6. **Expected:** Form not submitted
7. ✅ PASS / ❌ FAIL

### Test Case 2.5: Missing Password
1. Open `auth.html`
2. Enter email
3. Leave password blank
4. Click "Sign In"
5. **Expected:** Browser validation error
6. ✅ PASS / ❌ FAIL

### Test Case 2.6: API Call Verification
1. Open DevTools Network tab
2. Clear network log
3. Submit login form with valid credentials
4. **Expected:** POST request to `http://localhost:5000/auth/login`
5. **Expected:** Response code 200
6. **Expected:** Response body has `"success": true`
7. **Expected:** Response includes `token` and `user`
8. ✅ PASS / ❌ FAIL

---

## Test Scenario 3: Authentication - Signup

**Objective:** Verify signup flow works correctly

### Test Case 3.1: Valid Signup
1. Open `auth.html`
2. Click "Create Account"
3. **Expected:** Form switches to signup
4. Fill form with new test data:
   - Name: `Test User 1`
   - Company: `Test Company`
   - Email: `testuser1@example.com` (unique)
   - Phone: `+91 9876543210`
   - Password: `test@123`
   - Confirm: `test@123`
   - Role: `buyer`
5. Check "I accept Terms..."
6. Click "Create Account"
7. **Expected:** Toast: "Account created..."
8. **Expected:** Redirects to dashboard
9. **Expected:** localStorage populated with token
10. ✅ PASS / ❌ FAIL

**Verify in Database:**
```sql
SELECT * FROM users WHERE email = 'testuser1@example.com';
```

### Test Case 3.2: Duplicate Email
1. Open `auth.html` signup form
2. Enter email that already exists
3. Fill other fields
4. Click "Create Account"
5. **Expected:** Toast: "Email already registered"
6. **Expected:** Stays on signup form
7. ✅ PASS / ❌ FAIL

### Test Case 3.3: Password Mismatch
1. Open signup form
2. Enter password: `test@123`
3. Confirm password: `test@124`
4. Click "Create Account"
5. **Expected:** Toast: "Passwords do not match"
6. **Expected:** Stays on form
7. ✅ PASS / ❌ FAIL

### Test Case 3.4: Missing Fields
1. Open signup form
2. Leave one field blank (try each field)
3. Click "Create Account"
4. **Expected:** Browser validation prevents submit
5. ✅ PASS / ❌ FAIL

### Test Case 3.5: Role Selection
1. Test each role option:
   - Buyer (Enterprise Procurement)
   - Vendor (Fulfillment Supplier)
   - Platform Administrator
2. Create account with each role
3. **Expected:** Account created with correct role
4. **Expected:** localStorage contains correct role
5. ✅ PASS / ❌ FAIL

---

## Test Scenario 4: Dashboard Access

**Objective:** Verify dashboard loads correctly

### Test Case 4.1: Dashboard After Login
1. Login successfully (from Test Scenario 2.1)
2. **Expected:** Dashboard loads
3. **Expected:** KPI cards are visible
4. **Expected:** Values displayed (vendors, products, etc.)
5. ✅ PASS / ❌ FAIL

### Test Case 4.2: Dashboard API Call
1. On dashboard, open DevTools Network tab
2. **Expected:** GET request to `/dashboard`
3. **Expected:** Response status 200
4. **Expected:** Response includes counts:
   - vendors
   - products
   - requirements
   - quotations
   - orders
   - reviews
   - notifications
5. ✅ PASS / ❌ FAIL

### Test Case 4.3: Dashboard Data Display
1. On dashboard
2. Check KPI cards match API response:
   - Vendors card shows vendors count
   - Products card shows products count
   - Requirements card shows requirements count
   - etc.
3. **Expected:** All values populated correctly
4. ✅ PASS / ❌ FAIL

### Test Case 4.4: Dashboard Refresh
1. On dashboard
2. Press F5 (refresh page)
3. **Expected:** Dashboard still loads
4. **Expected:** localStorage still has token
5. **Expected:** No redirect to auth
6. ✅ PASS / ❌ FAIL

### Test Case 4.5: Direct Dashboard Access
1. Clear localStorage (DevTools)
2. Navigate directly to `dashboard.html`
3. **Expected:** Redirects to `auth.html`
4. **Expected:** Requires login
5. ✅ PASS / ❌ FAIL

---

## Test Scenario 5: Logout Flow

**Objective:** Verify logout clears session

### Test Case 5.1: Logout Button
1. On dashboard
2. Locate logout button (top right)
3. Click logout button
4. **Expected:** Logout animation plays
5. **Expected:** Redirects to `index.html`
6. ✅ PASS / ❌ FAIL

### Test Case 5.2: localStorage Cleared
1. After logout, open DevTools Console
2. Check localStorage:
   ```javascript
   localStorage.getItem("loggedIn")      // Should be null
   localStorage.getItem("authToken")     // Should be null
   localStorage.getItem("userData")      // Should be null
   ```
3. **Expected:** All three values cleared
4. ✅ PASS / ❌ FAIL

### Test Case 5.3: Can't Access Dashboard After Logout
1. After logout, manually navigate to `dashboard.html`
2. **Expected:** Redirects to `auth.html`
3. **Expected:** Requires login
4. ✅ PASS / ❌ FAIL

### Test Case 5.4: Re-login After Logout
1. After logout on `auth.html`
2. Login again with same credentials
3. **Expected:** Logs in successfully
4. **Expected:** Redirects to dashboard
5. **Expected:** Dashboard loads with data
6. ✅ PASS / ❌ FAIL

---

## Test Scenario 6: Error Handling

**Objective:** Verify error handling works

### Test Case 6.1: Network Error
1. Close MySQL database connection
2. Try to login
3. **Expected:** Error toast appears
4. **Expected:** Helpful error message
5. **Expected:** Can retry
6. ✅ PASS / ❌ FAIL

### Test Case 6.2: Server Error
1. Stop Flask server
2. Try to login
3. **Expected:** Network error detected
4. **Expected:** Toast: "Network error..."
5. **Expected:** User can retry
6. ✅ PASS / ❌ FAIL

### Test Case 6.3: Invalid JSON Response
1. Mock invalid API response (using DevTools)
2. Try to login
3. **Expected:** Error handled gracefully
4. **Expected:** User sees error message
5. ✅ PASS / ❌ FAIL

---

## Test Scenario 7: URL Parameters

**Objective:** Verify signup mode detection

### Test Case 7.1: Signup Mode Parameter
1. Navigate to `auth.html?mode=signup`
2. **Expected:** Signup form is visible
3. **Expected:** Not login form
4. ✅ PASS / ❌ FAIL

### Test Case 7.2: No Parameter (Default Login)
1. Navigate to `auth.html` (no params)
2. **Expected:** Login form is visible
3. **Expected:** Not signup form
4. ✅ PASS / ❌ FAIL

### Test Case 7.3: Invalid Parameter
1. Navigate to `auth.html?mode=invalid`
2. **Expected:** Login form shown (default)
3. ✅ PASS / ❌ FAIL

---

## Test Scenario 8: UI/UX Flow

**Objective:** Verify user experience

### Test Case 8.1: Form Toggle
1. On auth.html login form
2. Click "Create Account" link
3. **Expected:** Smoothly transitions to signup form
4. **Expected:** Form inputs clear
5. ✅ PASS / ❌ FAIL

### Test Case 8.2: Back to Login
1. On signup form
2. Click "Sign In" link
3. **Expected:** Transitions to login form
4. **Expected:** Signup data cleared
5. ✅ PASS / ❌ FAIL

### Test Case 8.3: Toast Visibility
1. Submit login form
2. **Expected:** Toast appears at bottom
3. **Expected:** Shows status message
4. **Expected:** Auto-hides after success
5. **Expected:** Stays visible on error
6. ✅ PASS / ❌ FAIL

### Test Case 8.4: Loading States
1. Submit form
2. **Expected:** Button shows loading state
3. **Expected:** Form prevents double-submit
4. **Expected:** Loading clears after response
5. ✅ PASS / ❌ FAIL

---

## Test Scenario 9: Responsive Design

**Objective:** Verify works on different screen sizes

### Test Case 9.1: Desktop (1920x1080)
1. Open on desktop browser
2. All flows work: login, signup, dashboard, logout
3. ✅ PASS / ❌ FAIL

### Test Case 9.2: Tablet (768px)
1. Resize to tablet size
2. Verify layout adjusts
3. Forms are usable
4. ✅ PASS / ❌ FAIL

### Test Case 9.3: Mobile (375px)
1. Resize to mobile size
2. Verify responsive design
3. Touch targets are adequate
4. ✅ PASS / ❌ FAIL

---

## Test Scenario 10: Browser Compatibility

### Test Case 10.1: Chrome
1. Run all scenarios in Chrome
2. ✅ PASS / ❌ FAIL

### Test Case 10.2: Firefox
1. Run all scenarios in Firefox
2. ✅ PASS / ❌ FAIL

### Test Case 10.3: Edge
1. Run all scenarios in Edge
2. ✅ PASS / ❌ FAIL

### Test Case 10.4: Safari
1. Run all scenarios in Safari
2. ✅ PASS / ❌ FAIL

---

## Test Results Summary

| Scenario | Status | Notes |
|----------|--------|-------|
| 1. Navigation | | |
| 2. Login | | |
| 3. Signup | | |
| 4. Dashboard | | |
| 5. Logout | | |
| 6. Error Handling | | |
| 7. URL Parameters | | |
| 8. UI/UX Flow | | |
| 9. Responsive | | |
| 10. Compatibility | | |

---

## Final Approval

**Test Date:** _______________

**Tested By:** _______________

**Status:**
- [ ] All tests PASSED ✅
- [ ] Some tests FAILED ❌ (Details: _______________)
- [ ] Approved for Production

**Sign Off:** _______________

---

**Notes:**
_________________________________________________________________

_________________________________________________________________

_________________________________________________________________
