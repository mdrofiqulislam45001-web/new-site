# 🚀 ওয়েবসাইট Online করার সম্পূর্ণ বিস্তারিত নির্দেশনা

## 📋 Table of Contents
1. [প্রস্তুতি](#প্রস্তুতি)
2. [Vercel দিয়ে Deploy (সবচেয়ে সহজ)](#vercel-দিয়ে-deploy)
3. [GitHub Setup](#github-setup)
4. [Database Setup](#database-setup)
5. [Environment Variables](#environment-variables)
6. [Custom Domain Setup](#custom-domain-setup)
7. [Troubleshooting](#troubleshooting)
8. [Production Checklist](#production-checklist)

---

## প্রস্তুতি

### প্রয়োজনীয় Software
1. **Node.js** (v18 বা তার উপরে)
   - Check করুন: `node --version`
   - Download: https://nodejs.org/

2. **Git** (যদি GitHub ব্যবহার করতে চান)
   - Check করুন: `git --version`
   - Download: https://git-scm.com/

3. **Code Editor** (VS Code recommended)
   - Download: https://code.visualstudio.com/

### Project Build Test
Deploy করার আগে local-এ build test করুন:

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Dependencies install করুন (যদি না করে থাকেন)
npm install

# Build test করুন
npm run build

# যদি build successful হয়, তাহলে proceed করুন
# যদি error আসে, তাহলে আগে fix করুন
```

---

## Vercel দিয়ে Deploy

### Method 1: Vercel CLI (সবচেয়ে সহজ)

#### Step 1: Vercel Account তৈরি করুন

1. Browser-এ যান: https://vercel.com
2. "Sign Up" button-এ click করুন
3. Sign up options:
   - **GitHub** (recommended) - GitHub account দিয়ে
   - **Google** - Gmail account দিয়ে
   - **Email** - Email এবং password দিয়ে

#### Step 2: Vercel CLI Install করুন

**Mac/Linux:**
```bash
npm install -g vercel
```

**Windows:**
```bash
npm install -g vercel
```

**Verify installation:**
```bash
vercel --version
```

#### Step 3: Project Deploy করুন

```bash
# 1. Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# 2. Vercel login করুন
vercel login

# Browser খুলবে, login করুন

# 3. Deploy করুন
vercel

# 4. প্রশ্নগুলোর উত্তর দিন:
#    ? Set up and deploy "MASER 2"? [Y/n] Y
#    ? Which scope? (আপনার account select করুন)
#    ? Link to existing project? [y/N] N
#    ? What's your project's name? master-traders
#    ? In which directory is your code located? ./
#    ? Want to override the settings? [y/N] N
```

#### Step 4: Production Deploy

```bash
# Production-এ deploy করতে:
vercel --prod

# অথবা:
vercel -p
```

#### Step 5: URL পাওয়া

Deploy successful হলে আপনি একটি URL পাবেন:
```
✅ Production: https://master-traders-xxxxx.vercel.app
```

এই URL-এ আপনার website live হবে!

---

### Method 2: GitHub + Vercel Dashboard (আরও ভালো, Auto-deploy)

#### Step 1: GitHub Repository তৈরি করুন

1. https://github.com এ যান
2. Login করুন (যদি account না থাকে, sign up করুন)
3. "New repository" button-এ click করুন
4. Repository details:
   - **Repository name:** master-traders
   - **Description:** Master Traders E-Commerce Website
   - **Visibility:** Public (বা Private, আপনার choice)
   - **Initialize:** ✅ Add a README file (optional)
5. "Create repository" click করুন

#### Step 2: Local Project-এ Git Initialize করুন

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Git initialize করুন
git init

# .gitignore file আছে কিনা check করুন
# (আমাদের project-এ আছে)

# সব file add করুন
git add .

# Commit করুন
git commit -m "Initial commit: Master Traders website"

# Main branch-এ switch করুন
git branch -M main

# GitHub repository-এর সাথে connect করুন
git remote add origin https://github.com/YOUR_USERNAME/master-traders.git

# Code push করুন
git push -u origin main
```

**Note:** `YOUR_USERNAME` এর জায়গায় আপনার GitHub username দিন।

#### Step 3: Vercel-এ Project Connect করুন

1. https://vercel.com/dashboard এ যান
2. "Add New..." → "Project" click করুন
3. "Import Git Repository" section-এ:
   - GitHub repository select করুন (master-traders)
   - "Import" click করুন
4. Project Configuration:
   - **Project Name:** master-traders (বা আপনার choice)
   - **Framework Preset:** Next.js (auto-detected)
   - **Root Directory:** `./` (default)
   - **Build Command:** `npm run build` (auto)
   - **Output Directory:** `.next` (auto)
   - **Install Command:** `npm install` (auto)
5. Environment Variables (এখন skip করুন, পরে add করব)
6. "Deploy" button click করুন

#### Step 4: Auto-Deployment

- Code push করলে automatically deploy হবে
- Vercel dashboard-এ deployment status দেখতে পাবেন
- Success হলে URL পাবেন

---

## GitHub Setup (বিস্তারিত)

### Git Configuration (প্রথমবার)

```bash
# আপনার নাম set করুন
git config --global user.name "Your Name"

# Email set করুন
git config --global user.email "your.email@example.com"

# Check করুন
git config --list
```

### Daily Workflow

```bash
# Changes check করুন
git status

# Changes add করুন
git add .

# Commit করুন
git commit -m "Description of changes"

# Push করুন
git push
```

### Branch Management

```bash
# New branch তৈরি করুন
git checkout -b feature-name

# Main branch-এ ফিরুন
git checkout main

# Branch merge করুন
git merge feature-name
```

---

## Database Setup

বর্তমানে website-এ **in-memory storage** আছে, যা production-এ কাজ করবে না। Database setup করা প্রয়োজন।

### Option 1: MongoDB Atlas (Recommended)

#### Step 1: Account তৈরি করুন
1. https://www.mongodb.com/cloud/atlas এ যান
2. "Try Free" click করুন
3. Sign up করুন (Google/GitHub/Email)

#### Step 2: Cluster তৈরি করুন
1. "Build a Database" click করুন
2. **Free tier (M0)** select করুন
3. **Cloud Provider:** AWS (বা আপনার choice)
4. **Region:** Closest to your users (Asia Pacific - Mumbai recommended)
5. "Create" click করুন

#### Step 3: Database User তৈরি করুন
1. "Database Access" → "Add New Database User"
2. **Authentication Method:** Password
3. **Username:** admin (বা আপনার choice)
4. **Password:** Strong password দিন (save করুন!)
5. **Database User Privileges:** Read and write to any database
6. "Add User" click করুন

#### Step 4: Network Access Setup
1. "Network Access" → "Add IP Address"
2. **Access List Entry:** 
   - Development: "Add Current IP Address"
   - Production: "Allow Access from Anywhere" (0.0.0.0/0)
3. "Confirm" click করুন

#### Step 5: Connection String পাওয়া
1. "Database" → "Connect"
2. "Connect your application" click করুন
3. **Driver:** Node.js
4. **Version:** 5.5 or later
5. Connection string copy করুন:
   ```
   mongodb+srv://admin:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```
6. `<password>` এর জায়গায় আপনার password দিন

#### Step 6: Code-এ MongoDB Connect করুন

**Package install:**
```bash
npm install mongodb
```

**lib/database.ts file তৈরি করুন:**
```typescript
import { MongoClient } from 'mongodb'

const uri = process.env.MONGODB_URI || ''
const client = new MongoClient(uri)

export async function connectDB() {
  try {
    await client.connect()
    return client.db('master-traders')
  } catch (error) {
    console.error('Database connection error:', error)
    throw error
  }
}
```

**lib/data.ts update করুন:**
```typescript
// MongoDB functions ব্যবহার করুন in-memory storage-এর পরিবর্তে
```

---

### Option 2: Supabase (PostgreSQL)

#### Step 1: Account তৈরি করুন
1. https://supabase.com এ যান
2. "Start your project" click করুন
3. GitHub দিয়ে sign up করুন

#### Step 2: Project তৈরি করুন
1. "New Project" click করুন
2. **Organization:** Create new (বা existing)
3. **Project Name:** master-traders
4. **Database Password:** Strong password (save করুন!)
5. **Region:** Southeast Asia (Singapore) - closest
6. "Create new project" click করুন

#### Step 3: Connection String পাওয়া
1. Project dashboard-এ যান
2. "Settings" → "Database"
3. **Connection string** copy করুন:
   ```
   postgresql://postgres:[YOUR-PASSWORD]@db.xxxxx.supabase.co:5432/postgres
   ```

#### Step 4: Code-এ Connect করুন

**Package install:**
```bash
npm install @supabase/supabase-js
```

**lib/supabase.ts file তৈরি করুন:**
```typescript
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || ''
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || ''

export const supabase = createClient(supabaseUrl, supabaseKey)
```

---

### Option 3: PlanetScale (MySQL)

#### Step 1: Account তৈরি করুন
1. https://planetscale.com এ যান
2. "Sign up" click করুন
3. GitHub দিয়ে sign up করুন

#### Step 2: Database তৈরি করুন
1. "Create database" click করুন
2. **Database name:** master-traders
3. **Region:** Asia Pacific (Singapore)
4. **Plan:** Free (Hobby)
5. "Create database" click করুন

#### Step 3: Connection String পাওয়া
1. Database dashboard-এ যান
2. "Connect" button click করুন
3. **Connection method:** Prisma (বা Node.js)
4. Connection string copy করুন

---

## Environment Variables

### Local Development (.env.local)

Project root-এ `.env.local` file তৈরি করুন:

```bash
# Database
MONGODB_URI=mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/master-traders
# অথবা
DATABASE_URL=postgresql://user:password@host:5432/dbname

# Next.js
NEXT_PUBLIC_SITE_URL=http://localhost:3000

# Admin
ADMIN_EMAIL=limonr4565@gmail.com
ADMIN_PHONE=01740686663
ADMIN_WHATSAPP=8801740686663
```

### Vercel-এ Environment Variables Add করা

#### Method 1: Vercel Dashboard
1. Vercel dashboard-এ project-এ যান
2. "Settings" → "Environment Variables"
3. **Key:** `MONGODB_URI`
4. **Value:** আপনার connection string
5. **Environment:** Production, Preview, Development (সব select করুন)
6. "Save" click করুন

#### Method 2: Vercel CLI
```bash
vercel env add MONGODB_URI
# Value paste করুন
# Environment select করুন
```

### Code-এ Environment Variables ব্যবহার

```typescript
// lib/data.ts
const mongoUri = process.env.MONGODB_URI
if (!mongoUri) {
  throw new Error('MONGODB_URI is not defined')
}
```

---

## Custom Domain Setup

### Step 1: Domain কিনুন (যদি না থাকে)
- Namecheap: https://namecheap.com
- GoDaddy: https://godaddy.com
- Google Domains: https://domains.google

### Step 2: Vercel-এ Domain Add করুন

1. Vercel dashboard → Project → "Settings" → "Domains"
2. "Add Domain" click করুন
3. Domain name দিন: `mastertraders.com` (উদাহরণ)
4. "Add" click করুন

### Step 3: DNS Configuration

Vercel আপনাকে DNS records দেবে:

**Option A: A Record (Root Domain)**
```
Type: A
Name: @
Value: 76.76.21.21
TTL: Auto
```

**Option B: CNAME (Subdomain)**
```
Type: CNAME
Name: www
Value: cname.vercel-dns.com
TTL: Auto
```

### Step 4: Domain Provider-এ DNS Update করুন

**Namecheap:**
1. Domain List → Manage
2. "Advanced DNS" tab
3. Records add করুন (Vercel-এর দেওয়া values)

**GoDaddy:**
1. My Products → DNS
2. Records add করুন

### Step 5: SSL Certificate

Vercel automatically SSL certificate provide করবে (কিছু মিনিট লাগতে পারে)

---

## Troubleshooting

### Problem 1: Build Error

**Error:** `Module not found` বা `Type error`

**Solution:**
```bash
# node_modules delete করুন
rm -rf node_modules package-lock.json

# Fresh install করুন
npm install

# Build test করুন
npm run build
```

### Problem 2: Deployment Failed

**Error:** Build timeout বা memory error

**Solution:**
1. Vercel dashboard → Project → Settings → General
2. **Node.js Version:** 18.x বা 20.x select করুন
3. **Build Command:** `npm run build`
4. **Output Directory:** `.next`

### Problem 3: Environment Variables কাজ করছে না

**Solution:**
1. Vercel dashboard → Settings → Environment Variables
2. Check করুন সব variables আছে কিনা
3. **Redeploy** করুন (Settings → Deployments → Redeploy)

### Problem 4: Database Connection Error

**Solution:**
1. Connection string check করুন
2. MongoDB Atlas-এ Network Access check করুন (IP whitelist)
3. Database user credentials verify করুন
4. Environment variables correctly set আছে কিনা check করুন

### Problem 5: 404 Error on Routes

**Solution:**
1. `next.config.js` check করুন
2. File structure check করুন (`app/` folder structure)
3. Build logs check করুন

---

## Production Checklist

### Pre-Deployment

- [ ] `npm run build` successful
- [ ] All environment variables set
- [ ] Database connected and tested
- [ ] Error handling implemented
- [ ] Security measures in place
- [ ] Performance optimized

### Post-Deployment

- [ ] Website loads correctly
- [ ] All pages accessible
- [ ] Login system works
- [ ] Admin panel accessible
- [ ] Database operations work
- [ ] Images load properly
- [ ] Mobile responsive
- [ ] SSL certificate active

### Security

- [ ] Strong admin password
- [ ] Environment variables secured
- [ ] Database credentials protected
- [ ] API routes secured (if any)
- [ ] Input validation implemented

### Performance

- [ ] Images optimized
- [ ] Code minified
- [ ] CDN enabled (Vercel auto)
- [ ] Caching configured
- [ ] Database queries optimized

---

## Monitoring & Maintenance

### Vercel Analytics

1. Vercel dashboard → Project → Analytics
2. Enable Analytics (Free tier available)
3. Monitor:
   - Page views
   - Performance metrics
   - Error rates

### Error Monitoring

**Sentry Setup (Optional):**
```bash
npm install @sentry/nextjs
npx @sentry/wizard@latest -i nextjs
```

### Regular Updates

```bash
# Dependencies update করুন
npm update

# Security vulnerabilities check করুন
npm audit

# Fix করুন
npm audit fix
```

---

## Backup Strategy

### Database Backup

**MongoDB Atlas:**
- Automatic backups (Paid tier)
- Manual export: `mongodump`

**Supabase:**
- Automatic daily backups
- Manual backup from dashboard

### Code Backup

- GitHub repository = automatic backup
- Regular commits করুন

---

## Cost Estimation

### Free Tier (Starting)

| Service | Free Tier |
|---------|-----------|
| Vercel | ✅ Unlimited (with limits) |
| MongoDB Atlas | ✅ 512MB storage |
| Supabase | ✅ 500MB database |
| Domain | ❌ ~$10-15/year |

### Paid Tier (When Needed)

| Service | Starting Price |
|---------|----------------|
| Vercel Pro | $20/month |
| MongoDB Atlas | $9/month |
| Supabase Pro | $25/month |

---

## Support & Resources

### Official Documentation
- Next.js: https://nextjs.org/docs
- Vercel: https://vercel.com/docs
- MongoDB: https://docs.mongodb.com
- Supabase: https://supabase.com/docs

### Community
- Next.js Discord: https://nextjs.org/discord
- Stack Overflow: https://stackoverflow.com
- GitHub Discussions

---

## Quick Reference Commands

```bash
# Local development
npm run dev

# Build test
npm run build
npm start

# Deploy to Vercel
vercel
vercel --prod

# Environment variables
vercel env add VARIABLE_NAME
vercel env ls
vercel env rm VARIABLE_NAME

# Logs
vercel logs

# Domain
vercel domains add example.com
```

---

**শুভকামনা! আপনার website online করার জন্য! 🚀**

