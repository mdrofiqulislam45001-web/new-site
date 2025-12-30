# 🚀 Deploy করার পরবর্তী ধাপসমূহ

## Step 1: Build Test করুন (Local-এ)

Deploy করার আগে local-এ build test করুন:

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Dependencies install করুন (যদি না করে থাকেন)
npm install

# Build test করুন
npm run build
```

**Expected Output:**
```
✓ Compiled successfully
✓ Linting and checking validity of types
✓ Collecting page data
✓ Generating static pages
```

**যদি error আসে:**
- Error message check করুন
- Fix করুন
- আবার build করুন

---

## Step 2: Vercel Login করুন

```bash
vercel login
```

**Options:**
1. **Browser login** (Recommended) - "Continue with GitHub/Bitbucket/GitLab"
2. **Email** - Email এবং password দিন

**Verify login:**
```bash
vercel whoami
```

আপনার email/username দেখাবে যদি login successful হয়।

---

## Step 3: Deploy করুন (Preview)

প্রথমবার preview deploy করুন:

```bash
cd "/Users/mdriaz/Documents/MASER 2"
vercel
```

**প্রশ্নগুলোর উত্তর দিন:**
```
? Set up and deploy "MASER 2"? [Y/n] 
➜ Y (Enter press করুন)

? Which scope do you want to deploy to?
➜ আপনার account select করুন (arrow keys ব্যবহার করুন, Enter press করুন)

? Link to existing project? [y/N] 
➜ N (Enter press করুন - নতুন project)

? What's your project's name? 
➜ master-traders (Enter press করুন)

? In which directory is your code located? 
➜ ./ (Enter press করুন - current directory)

? Want to override the settings? [y/N] 
➜ N (Enter press করুন - default settings ঠিক আছে)
```

**Deploy শুরু হবে...**

**Success হলে আপনি দেখবেন:**
```
✅  Production: https://master-traders-xxxxx.vercel.app
```

---

## Step 4: Production Deploy করুন

Preview successful হলে production-এ deploy করুন:

```bash
vercel --prod
```

**অথবা:**

```bash
vercel -p
```

**আপনি একটি Production URL পাবেন:**
```
https://master-traders.vercel.app
```

এই URL-এ আপনার website live হবে! 🎉

---

## Step 5: Website Test করুন

1. Browser-এ Production URL open করুন
2. সব page test করুন:
   - ✅ Home page loads
   - ✅ Login page works
   - ✅ Admin panel accessible
   - ✅ Dashboard loads

---

## Step 6: GitHub Integration (Optional কিন্তু Recommended)

### GitHub Repository তৈরি করুন

1. https://github.com এ যান
2. "New repository" click করুন
3. Repository name: `master-traders`
4. "Create repository" click করুন

### Code Push করুন

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Git initialize করুন (যদি না করে থাকেন)
git init

# .gitignore আছে কিনা check করুন
# (আমাদের project-এ আছে)

# সব file add করুন
git add .

# Commit করুন
git commit -m "Initial commit: Master Traders website"

# Main branch set করুন
git branch -M main

# GitHub repository-এর সাথে connect করুন
git remote add origin https://github.com/YOUR_USERNAME/master-traders.git

# Code push করুন
git push -u origin main
```

**Note:** `YOUR_USERNAME` এর জায়গায় আপনার GitHub username দিন।

### Vercel-এ GitHub Connect করুন

1. https://vercel.com/dashboard এ যান
2. আপনার project-এ click করুন
3. "Settings" → "Git"
4. "Connect Git Repository"
5. GitHub repository select করুন
6. "Connect" click করুন

**এখন থেকে:**
- Code push করলে automatically deploy হবে
- Pull request open করলে preview deployment হবে

---

## Step 7: Environment Variables Setup (যদি Database ব্যবহার করেন)

### Vercel Dashboard-এ:

1. Project → "Settings" → "Environment Variables"
2. "Add New" click করুন
3. **Key:** `MONGODB_URI` (বা আপনার variable name)
4. **Value:** আপনার connection string
5. **Environment:** Production, Preview, Development (সব select করুন)
6. "Save" click করুন
7. **Redeploy** করুন (Settings → Deployments → Redeploy)

---

## Step 8: Custom Domain Setup (যদি নিজের domain থাকে)

### Vercel Dashboard-এ:

1. Project → "Settings" → "Domains"
2. "Add Domain" click করুন
3. Domain name দিন: `mastertraders.com` (উদাহরণ)
4. "Add" click করুন

### DNS Configuration:

Vercel আপনাকে DNS records দেবে:

**Root Domain (A Record):**
```
Type: A
Name: @
Value: 76.76.21.21
```

**Subdomain (CNAME):**
```
Type: CNAME
Name: www
Value: cname.vercel-dns.com
```

### Domain Provider-এ DNS Update করুন:

**Namecheap/GoDaddy/Others:**
1. Domain dashboard-এ যান
2. DNS Management/Advanced DNS
3. Records add করুন (Vercel-এর দেওয়া values)
4. Save করুন

**SSL Certificate:**
- Vercel automatically SSL provide করবে (কিছু মিনিট লাগতে পারে)

---

## Step 9: Monitor Your Deployment

### Vercel Dashboard-এ:

1. **Deployments:** সব deployment history দেখতে পাবেন
2. **Analytics:** Website traffic দেখতে পাবেন
3. **Logs:** Error logs দেখতে পাবেন
4. **Functions:** Serverless functions monitor করতে পারবেন

---

## Common Commands Reference

```bash
# Login
vercel login

# Preview deploy
vercel

# Production deploy
vercel --prod

# Deploy specific directory
vercel --cwd /path/to/project

# View logs
vercel logs

# List projects
vercel ls

# Remove deployment
vercel remove

# Environment variables
vercel env add VARIABLE_NAME
vercel env ls
vercel env rm VARIABLE_NAME

# Domain management
vercel domains add example.com
vercel domains ls
vercel domains rm example.com
```

---

## Troubleshooting

### Problem: Build Failed

**Solution:**
1. Local-এ `npm run build` test করুন
2. Error fix করুন
3. আবার deploy করুন

### Problem: 404 Error

**Solution:**
1. File structure check করুন
2. `next.config.js` verify করুন
3. Build logs check করুন

### Problem: Environment Variables কাজ করছে না

**Solution:**
1. Vercel dashboard-এ variables আছে কিনা check করুন
2. Redeploy করুন
3. Variable names correct আছে কিনা verify করুন

---

## ✅ Deployment Checklist

- [ ] Local build successful
- [ ] Vercel CLI installed
- [ ] Vercel login successful
- [ ] Preview deployment successful
- [ ] Production deployment successful
- [ ] Website loads correctly
- [ ] All pages accessible
- [ ] GitHub connected (optional)
- [ ] Environment variables set (if needed)
- [ ] Custom domain configured (if needed)

---

**Deployment successful হলে আপনার website online! 🎉**

