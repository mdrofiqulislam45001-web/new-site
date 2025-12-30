# 🔧 Localhost:3000 Error Fix - Complete Guide

## Problem: localhost:3000 কাজ করছে না

## Solution: Development Server চালু করুন

### Step 1: Project Folder-এ যান

```bash
cd "/Users/mdriaz/Documents/MASER 2"
```

### Step 2: Dependencies Install করুন

```bash
npm install
```

**এটা কিছু সময় নিতে পারে (2-5 minutes)**

### Step 3: Development Server Start করুন

```bash
npm run dev
```

**Terminal-এ দেখবেন:**
```
▲ Next.js 14.x.x
- Local:        http://localhost:3000
- ready started server on 0.0.0.0:3000
```

### Step 4: Browser-এ Open করুন

1. Browser খুলুন (Chrome, Safari, Firefox)
2. Address bar-এ type করুন: `http://localhost:3000`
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

## Common Errors এবং Solutions:

### Error 1: "This site can't be reached"

**Problem:** Server running নেই

**Solution:**
```bash
# Server start করুন
npm run dev

# Terminal-এ "ready started server" দেখতে পাবেন
# তারপর browser-এ open করুন
```

### Error 2: "Port 3000 already in use"

**Problem:** Port 3000-এ অন্য process running আছে

**Solution:**
```bash
# Process kill করুন
lsof -ti:3000 | xargs kill -9

# আবার start করুন
npm run dev

# অথবা অন্য port ব্যবহার করুন
PORT=3001 npm run dev
# তারপর visit করুন: http://localhost:3001
```

### Error 3: "Cannot GET /"

**Problem:** Server running কিন্তু route কাজ করছে না

**Solution:**
```bash
# Server restart করুন
# Terminal-এ Ctrl+C press করে stop করুন
# আবার start করুন
npm run dev
```

### Error 4: "Module not found"

**Problem:** Dependencies install নেই

**Solution:**
```bash
# Dependencies install করুন
npm install

# আবার start করুন
npm run dev
```

### Error 5: "Command not found: npm"

**Problem:** Node.js/npm install নেই

**Solution:**
- Node.js install করুন: https://nodejs.org/
- LTS version download করুন
- Install করুন
- Terminal restart করুন
- Verify: `node --version` এবং `npm --version`

---

## Step-by-Step Complete Fix:

### Method 1: Fresh Start

```bash
# 1. Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# 2. Clean everything
rm -rf node_modules package-lock.json .next

# 3. Fresh install
npm install

# 4. Start server
npm run dev

# 5. Browser-এ open করুন: http://localhost:3000
```

### Method 2: Port Change (যদি 3000 busy হয়)

```bash
# 1. Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# 2. Server start করুন (different port)
PORT=3001 npm run dev

# 3. Browser-এ open করুন: http://localhost:3001
```

---

## Verify Server is Running:

### Terminal-এ দেখবেন:

```
▲ Next.js 14.x.x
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

## Troubleshooting Checklist:

- [ ] Node.js installed (`node --version`)
- [ ] npm installed (`npm --version`)
- [ ] Project folder-এ আছেন (`cd "/Users/mdriaz/Documents/MASER 2"`)
- [ ] Dependencies installed (`npm install`)
- [ ] Server running (`npm run dev`)
- [ ] Terminal-এ "ready started server" দেখছেন
- [ ] Browser-এ `http://localhost:3000` open করেছেন
- [ ] Port 3000 free আছে (যদি error আসে, অন্য port ব্যবহার করুন)

---

## Alternative: Production Build Test

যদি development server কাজ না করে:

```bash
# Build করুন
npm run build

# Production server start করুন
npm start

# Browser-এ open করুন
http://localhost:3000
```

---

## Common Issues:

### Issue 1: Server Start হয় কিন্তু Website Load হয় না

**Fix:**
```bash
# Browser cache clear করুন
# Hard refresh করুন: Cmd+Shift+R (Mac) বা Ctrl+Shift+R (Windows)
# অথবা Incognito/Private window-এ open করুন
```

### Issue 2: "Error: listen EADDRINUSE"

**Fix:**
```bash
# Port 3000-এ running process kill করুন
lsof -ti:3000 | xargs kill -9

# আবার start করুন
npm run dev
```

### Issue 3: "Cannot find module"

**Fix:**
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install
npm run dev
```

---

## Quick Diagnostic:

```bash
# 1. Check Node.js
node --version
# Should show: v18.x.x or v20.x.x

# 2. Check npm
npm --version
# Should show: 9.x.x or higher

# 3. Check project files
ls -la
# Should show: package.json, app/, components/, etc.

# 4. Install dependencies
npm install

# 5. Start server
npm run dev
```

---

## If Still Not Working:

### Check Error Message:

Terminal-এ exact error message copy করুন এবং:
1. Error message share করুন
2. Stack Overflow-এ search করুন
3. GitHub Issues check করুন

### Common Error Messages:

- "EADDRINUSE" → Port busy
- "Module not found" → Dependencies missing
- "Cannot GET /" → Route issue
- "ECONNREFUSED" → Server not running

---

**এই steps follow করুন এবং server start করুন! 🚀**

