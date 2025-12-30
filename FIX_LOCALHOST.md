# 🔧 Localhost:3000 Not Working - Fix Guide

## Problem:
`http://localhost:3000` কাজ করছে না

## Solution: Development Server চালু করুন

### Step 1: Project Folder-এ যান

```bash
cd "/Users/mdriaz/Documents/MASER 2"
```

### Step 2: Dependencies Install করুন (প্রথমবার)

```bash
npm install
```

**এটা কিছু সময় নিতে পারে (2-5 minutes)**

**Output দেখাবে:**
```
added 150 packages, and audited 151 packages in 30s
```

### Step 3: Development Server Start করুন

```bash
npm run dev
```

**Output দেখাবে:**
```
▲ Next.js 14.0.4
- Local:        http://localhost:3000
- ready started server on 0.0.0.0:3000
```

### Step 4: Browser-এ Open করুন

1. Browser খুলুন
2. Type করুন: `http://localhost:3000`
3. Enter press করুন

✅ **Website load হবে!**

---

## সম্পূর্ণ Command Sequence:

```bash
# 1. Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# 2. Dependencies install করুন
npm install

# 3. Development server start করুন
npm run dev

# 4. Browser-এ open করুন: http://localhost:3000
```

---

## Troubleshooting:

### Problem 1: "Port 3000 already in use"

**Solution:**
```bash
# Port 3000-এ running process kill করুন
lsof -ti:3000 | xargs kill -9

# অথবা অন্য port ব্যবহার করুন
PORT=3001 npm run dev
# তারপর visit করুন: http://localhost:3001
```

### Problem 2: "Command not found: npm"

**Solution:**
- Node.js install করুন: https://nodejs.org/
- Terminal restart করুন
- Verify: `node --version` এবং `npm --version`

### Problem 3: "Module not found" Error

**Solution:**
```bash
# node_modules delete করুন
rm -rf node_modules package-lock.json

# Fresh install করুন
npm install

# আবার start করুন
npm run dev
```

### Problem 4: "Cannot GET /"

**Solution:**
- Server running আছে কিনা check করুন
- Terminal-এ "ready started server" দেখতে পাচ্ছেন কিনা
- Browser-এ `http://localhost:3000` (not `https://`)

### Problem 5: Server Start হয় কিন্তু Website Load হয় না

**Solution:**
```bash
# Build test করুন
npm run build

# Error check করুন
# Error fix করুন
# আবার dev server start করুন
npm run dev
```

---

## Step-by-Step Fix:

### 1. Check Node.js Installed:

```bash
node --version
npm --version
```

**যদি error আসে:**
- Node.js install করুন: https://nodejs.org/
- LTS version download করুন

### 2. Check Project Files:

```bash
cd "/Users/mdriaz/Documents/MASER 2"
ls -la
```

**Files থাকতে হবে:**
- `package.json`
- `app/` folder
- `next.config.js`

### 3. Install Dependencies:

```bash
npm install
```

**Wait করুন (2-5 minutes)**

### 4. Start Server:

```bash
npm run dev
```

**Terminal-এ দেখবেন:**
```
▲ Next.js 14.0.4
- Local:        http://localhost:3000
```

### 5. Browser-এ Open:

```
http://localhost:3000
```

---

## Common Errors and Solutions:

### Error: "EADDRINUSE: address already in use"

**Fix:**
```bash
# Process kill করুন
lsof -ti:3000 | xargs kill -9

# আবার start করুন
npm run dev
```

### Error: "Cannot find module"

**Fix:**
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Error: "Port 3000 is already in use"

**Fix:**
```bash
# Option 1: Kill process
lsof -ti:3000 | xargs kill -9

# Option 2: Use different port
PORT=3001 npm run dev
# Visit: http://localhost:3001
```

---

## Verify Server is Running:

### Terminal-এ দেখবেন:

```
▲ Next.js 14.0.4
- Local:        http://localhost:3000
- ready started server on 0.0.0.0:3000
```

**যদি এই message দেখেন = Server running! ✅**

---

## Browser-এ Test:

1. **Chrome/Safari/Firefox** খুলুন
2. Address bar-এ type করুন: `http://localhost:3000`
3. **Enter** press করুন

**যদি website load হয় = Success! ✅**

---

## Alternative: Production Build Test

```bash
# Build করুন
npm run build

# Production server start করুন
npm start

# Browser-এ open করুন
http://localhost:3000
```

---

## Quick Checklist:

- [ ] Node.js installed (`node --version`)
- [ ] npm installed (`npm --version`)
- [ ] Project folder-এ আছেন (`cd "/Users/mdriaz/Documents/MASER 2"`)
- [ ] Dependencies installed (`npm install`)
- [ ] Server running (`npm run dev`)
- [ ] Browser-এ `http://localhost:3000` open করেছেন

---

## If Still Not Working:

### Check Logs:

```bash
# Terminal-এ error messages check করুন
# Error message copy করুন
# Search করুন: Stack Overflow / Google
```

### Common Issues:

1. **Port conflict:** অন্য port ব্যবহার করুন
2. **Node version:** Node.js v18+ প্রয়োজন
3. **Dependencies:** `npm install` run করুন
4. **Firewall:** Firewall check করুন

---

**এই steps follow করুন এবং server start করুন! 🚀**

