# 🌐 Website Visit করার নির্দেশনা

## Scenario 1: যদি Vercel-এ Deploy করে থাকেন

### Step 1: Vercel URL খুঁজে বের করুন

**Method 1: Terminal থেকে**
```bash
# Last deployment URL দেখুন
vercel ls

# অথবা
vercel inspect
```

**Method 2: Vercel Dashboard**
1. https://vercel.com/dashboard এ যান
2. Login করুন
3. আপনার project (master-traders) click করুন
4. **"Domains"** section-এ URL দেখবেন
5. URL copy করুন

**URL Format:**
```
https://master-traders-xxxxx.vercel.app
```

### Step 2: Browser-এ Open করুন

1. Browser খুলুন (Chrome, Safari, Firefox)
2. Address bar-এ URL paste করুন
3. Enter press করুন

**Example:**
```
https://master-traders-abc123.vercel.app
```

✅ **Website load হবে!**

---

## Scenario 2: যদি এখনও Deploy না করে থাকেন (Local Development)

### Step 1: Development Server চালু করুন

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Dependencies install করুন (প্রথমবার)
npm install

# Development server চালু করুন
npm run dev
```

**Output দেখাবে:**
```
▲ Next.js 14.0.4
- Local:        http://localhost:3000
- ready started server on 0.0.0.0:3000
```

### Step 2: Browser-এ Open করুন

1. Browser খুলুন
2. Address bar-এ type করুন:
   ```
   http://localhost:3000
   ```
3. Enter press করুন

✅ **Local website দেখতে পাবেন!**

**Note:** 
- শুধু আপনার computer-এ কাজ করবে
- অন্যরা দেখতে পারবে না
- Server stop করলে website offline

---

## Scenario 3: Production Build Test (Local)

### Step 1: Build করুন

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Build করুন
npm run build

# Production server start করুন
npm start
```

### Step 2: Browser-এ Open করুন

```
http://localhost:3000
```

---

## Quick Reference:

| Scenario | Command | URL |
|----------|---------|-----|
| **Local Development** | `npm run dev` | `http://localhost:3000` |
| **Production Build (Local)** | `npm run build && npm start` | `http://localhost:3000` |
| **Vercel Deployed** | - | `https://master-traders-xxxxx.vercel.app` |

---

## Vercel URL খুঁজে বের করার Methods:

### Method 1: Vercel Dashboard

1. https://vercel.com এ যান
2. Login করুন
3. Dashboard-এ project list দেখবেন
4. **"master-traders"** project click করুন
5. **"Domains"** tab-এ যান
6. Production URL দেখবেন

### Method 2: Terminal

```bash
# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# Deployment list দেখুন
vercel ls

# Current deployment URL দেখুন
vercel inspect
```

### Method 3: Email

- Vercel deployment email check করুন
- Deployment successful email-এ URL থাকবে

---

## Website Test করার Checklist:

### ✅ Basic Checks:
- [ ] Home page loads
- [ ] Login page works
- [ ] Dashboard accessible
- [ ] Admin panel accessible (যদি admin)
- [ ] All pages load correctly

### ✅ Functionality Checks:
- [ ] Search works
- [ ] Cart works
- [ ] Order placement works
- [ ] Language switch works
- [ ] Profile shows correctly

### ✅ Mobile Check:
- [ ] Mobile browser-এ test করুন
- [ ] Responsive design check করুন

---

## Troubleshooting:

### Problem: "This site can't be reached" (Localhost)

**Solution:**
```bash
# Server running আছে কিনা check করুন
# Terminal-এ দেখবেন: "ready started server"

# যদি না থাকে:
npm run dev
```

### Problem: "404 Not Found" (Vercel)

**Solution:**
1. Vercel dashboard-এ deployment check করুন
2. Build successful আছে কিনা verify করুন
3. Correct URL ব্যবহার করছেন কিনা check করুন

### Problem: "Connection refused"

**Solution:**
```bash
# Port 3000 already use হচ্ছে কিনা check করুন
# Server restart করুন
# Ctrl+C press করে stop করুন
# আবার start করুন: npm run dev
```

---

## Mobile Device-এ Visit করা:

### Vercel URL (Online):
1. Mobile browser খুলুন
2. Vercel URL type করুন
3. Website load হবে

### Localhost (Same Network):
1. Computer-এর IP address নিন:
   ```bash
   # Mac/Linux
   ifconfig | grep "inet "
   
   # Windows
   ipconfig
   ```
2. Mobile-এ type করুন:
   ```
   http://YOUR_IP:3000
   ```
   Example: `http://192.168.1.100:3000`

**Note:** Computer এবং mobile same Wi-Fi network-এ থাকতে হবে

---

## Share করার জন্য:

### Vercel URL Share করুন:
```
https://master-traders-xxxxx.vercel.app
```

### Custom Domain (যদি থাকে):
```
https://mastertraders.com
```

---

## Summary:

**Local Development:**
```bash
npm run dev
# Visit: http://localhost:3000
```

**Vercel Deployed:**
```
Visit: https://master-traders-xxxxx.vercel.app
```

**Vercel URL খুঁজে বের করুন:**
- Vercel Dashboard → Project → Domains
- অথবা: `vercel ls`

---

**এখন আপনার website visit করুন! 🌐**

