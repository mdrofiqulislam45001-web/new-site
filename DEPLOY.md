# 🚀 ওয়েবসাইট Online করার নির্দেশনা

> **বিস্তারিত নির্দেশনার জন্য:** `DEPLOY_DETAILED.md` file দেখুন

## সবচেয়ে সহজ পদ্ধতি: Vercel (বিনামূল্যে)

Vercel Next.js-এর official hosting platform। এটি সবচেয়ে সহজ এবং বিনামূল্যে।

### ধাপ ১: Vercel Account তৈরি করুন
1. https://vercel.com এ যান
2. "Sign Up" করুন (GitHub, Google, বা Email দিয়ে)

### ধাপ ২: Project Deploy করুন

#### Option A: Vercel CLI ব্যবহার করে (সবচেয়ে সহজ)
```bash
# Vercel CLI install করুন
npm install -g vercel

# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# Deploy করুন
vercel

# প্রথমবার হলে login করতে বলা হবে
# তারপর কিছু প্রশ্নের উত্তর দিন:
# - Set up and deploy? Yes
# - Which scope? আপনার account select করুন
# - Link to existing project? No
# - Project name? master-traders (অথবা যেকোনো নাম)
# - Directory? ./
# - Override settings? No
```

#### Option B: GitHub ব্যবহার করে (আরও ভালো)
1. GitHub-এ repository তৈরি করুন
2. Code push করুন:
```bash
cd "/Users/mdriaz/Documents/MASER 2"
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin YOUR_GITHUB_REPO_URL
git push -u origin main
```
3. Vercel website-এ যান
4. "Add New Project" ক্লিক করুন
5. GitHub repository select করুন
6. Auto-configure করুন (সব default রাখুন)
7. "Deploy" ক্লিক করুন

### ধাপ ৩: Domain Setup (যদি নিজের domain থাকে)
1. Vercel dashboard-এ project-এ যান
2. "Settings" → "Domains" → "Add Domain"
3. আপনার domain name দিন
4. DNS settings update করুন (Vercel instruction অনুযায়ী)

---

## বিকল্প ১: Netlify

### ধাপ ১: Netlify Account তৈরি করুন
1. https://netlify.com এ যান
2. Sign up করুন

### ধাপ ২: Deploy করুন
```bash
# Netlify CLI install করুন
npm install -g netlify-cli

# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# Build করুন
npm run build

# Deploy করুন
netlify deploy --prod
```

---

## বিকল্প ২: Railway

### ধাপ ১: Railway Account তৈরি করুন
1. https://railway.app এ যান
2. GitHub দিয়ে sign up করুন

### ধাপ ২: Deploy করুন
1. "New Project" → "Deploy from GitHub repo"
2. Repository select করুন
3. Auto-deploy হয়ে যাবে

---

## বিকল্প ৩: Render

### ধাপ ১: Render Account তৈরি করুন
1. https://render.com এ যান
2. Sign up করুন

### ধাপ ২: Deploy করুন
1. "New" → "Web Service"
2. GitHub repository connect করুন
3. Build command: `npm run build`
4. Start command: `npm start`
5. Deploy করুন

---

## ⚠️ গুরুত্বপূর্ণ নোট

### Data Storage সমস্যা
বর্তমানে ওয়েবসাইটটি **in-memory storage** ব্যবহার করছে, যার মানে:
- Server restart হলে সব data হারিয়ে যাবে
- Production-এর জন্য database প্রয়োজন

### Database Setup করার জন্য:

#### Option 1: MongoDB Atlas (বিনামূল্যে)
1. https://www.mongodb.com/cloud/atlas এ account তৈরি করুন
2. Free cluster তৈরি করুন
3. Connection string নিন
4. Code-এ MongoDB connect করুন

#### Option 2: Supabase (বিনামূল্যে)
1. https://supabase.com এ account তৈরি করুন
2. New project তৈরি করুন
3. PostgreSQL database পাবেন
4. Connection details নিন

#### Option 3: PlanetScale (MySQL, বিনামূল্যে)
1. https://planetscale.com এ account তৈরি করুন
2. Database তৈরি করুন
3. Connection string নিন

---

## 🔧 Production Build করার আগে

### Environment Variables Setup
```bash
# .env.local file তৈরি করুন
DATABASE_URL=your_database_connection_string
NEXT_PUBLIC_API_URL=your_api_url
```

### Production Build Test
```bash
# Local-এ test করুন
npm run build
npm start

# http://localhost:3000 এ চেক করুন সব ঠিক আছে কিনা
```

---

## 📱 Mobile App হিসেবে Deploy (Optional)

### PWA Setup
Next.js app-কে Progressive Web App (PWA) হিসেবে setup করতে পারেন:
1. `next-pwa` package install করুন
2. Service worker setup করুন
3. Manifest file তৈরি করুন
4. Mobile device-এ install করতে পারবে

---

## 💰 Cost Comparison

| Platform | Free Tier | Paid Starts At |
|----------|-----------|----------------|
| Vercel   | ✅ Excellent | $20/month |
| Netlify  | ✅ Good      | $19/month |
| Railway  | ✅ Limited    | $5/month  |
| Render   | ✅ Limited    | $7/month  |

---

## 🎯 Recommendation

**শুরু করার জন্য: Vercel ব্যবহার করুন**
- ✅ বিনামূল্যে
- ✅ Next.js-এর সাথে perfect compatibility
- ✅ Auto-deployment from GitHub
- ✅ Fast global CDN
- ✅ SSL certificate automatic
- ✅ খুব সহজ setup

---

## 📞 Support

যদি কোনো সমস্যা হয়:
1. Error message-গুলো check করুন
2. Platform-এর documentation দেখুন
3. Stack Overflow-এ search করুন

---

**শুভকামনা! 🚀**

