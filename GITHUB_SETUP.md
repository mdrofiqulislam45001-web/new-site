# 📦 GitHub Repository তৈরি করার সম্পূর্ণ নির্দেশনা

## Method 1: GitHub Website দিয়ে (সবচেয়ে সহজ)

### Step 1: GitHub Account তৈরি করুন

1. Browser-এ যান: **https://github.com**
2. "Sign up" button-এ click করুন
3. Sign up করুন:
   - **Username** দিন (যেমন: `mdriaz`)
   - **Email address** দিন
   - **Password** দিন (strong password)
   - "Create account" click করুন
4. Email verify করুন (GitHub email পাঠাবে)

### Step 2: Repository তৈরি করুন

1. GitHub-এ login করুন
2. **Right side-এ** "New" button-এ click করুন
   - অথবা **"+" icon** → "New repository"
3. Repository settings fill করুন:

   **Repository name:**
   ```
   master-traders
   ```
   (বা আপনার choice, lowercase, no spaces)

   **Description (Optional):**
   ```
   Master Traders E-Commerce Website
   ```

   **Visibility:**
   - ✅ **Public** (recommended - free, anyone can see code)
   - ⚪ **Private** (paid plan needed, only you can see)

   **Initialize this repository with:**
   - ⬜ Add a README file (uncheck করুন - আমরা code push করব)
   - ⬜ Add .gitignore (uncheck করুন - আমাদের project-এ আছে)
   - ⬜ Choose a license (uncheck করুন - optional)

4. **"Create repository"** button click করুন

### Step 3: Repository URL Copy করুন

Repository তৈরি হওয়ার পর, আপনি একটি page দেখবেন যেখানে commands আছে।

**Repository URL** copy করুন:
```
https://github.com/YOUR_USERNAME/master-traders.git
```

**Note:** `YOUR_USERNAME` এর জায়গায় আপনার GitHub username হবে।

---

## Method 2: GitHub CLI দিয়ে (Advanced)

### Step 1: GitHub CLI Install করুন

```bash
# Mac
brew install gh

# Verify
gh --version
```

### Step 2: Login করুন

```bash
gh auth login
```

### Step 3: Repository তৈরি করুন

```bash
gh repo create master-traders --public --source=. --remote=origin --push
```

---

## Local Project-এ Git Setup করুন

### Step 1: Git Initialize করুন

```bash
cd "/Users/mdriaz/Documents/MASER 2"

# Git initialize করুন
git init

# Check করুন
git status
```

### Step 2: Git Configuration (প্রথমবার)

```bash
# আপনার নাম set করুন
git config --global user.name "Your Name"

# Email set করুন
git config --global user.email "your.email@example.com"

# Check করুন
git config --list
```

### Step 3: Files Add করুন

```bash
# সব file add করুন
git add .

# Status check করুন
git status
```

### Step 4: Commit করুন

```bash
# Commit করুন
git commit -m "Initial commit: Master Traders website"
```

### Step 5: Main Branch Set করুন

```bash
git branch -M main
```

### Step 6: GitHub Repository-এর সাথে Connect করুন

```bash
# GitHub-এ repository তৈরি করুন (Method 1 অনুযায়ী)
# তারপর repository URL copy করুন

# Remote add করুন
git remote add origin https://github.com/YOUR_USERNAME/master-traders.git

# Verify করুন
git remote -v
```

**Output দেখাবে:**
```
origin  https://github.com/YOUR_USERNAME/master-traders.git (fetch)
origin  https://github.com/YOUR_USERNAME/master-traders.git (push)
```

### Step 7: Code Push করুন

```bash
# Code push করুন
git push -u origin main
```

**যদি authentication prompt আসে:**
- Username: আপনার GitHub username
- Password: GitHub Personal Access Token (password নয়!)

---

## GitHub Personal Access Token তৈরি করা

### Step 1: Token তৈরি করুন

1. GitHub → **Settings** → **Developer settings**
2. **Personal access tokens** → **Tokens (classic)**
3. **"Generate new token"** → **"Generate new token (classic)"**
4. **Note:** `master-traders-deploy` (বা যেকোনো নাম)
5. **Expiration:** 90 days (বা আপনার choice)
6. **Scopes:** ✅ **repo** (all repo permissions)
7. **"Generate token"** click করুন
8. **Token copy করুন** (একবারই দেখাবে, save করুন!)

### Step 2: Token ব্যবহার করুন

```bash
# Push করার সময়:
git push -u origin main

# Username: YOUR_USERNAME
# Password: YOUR_TOKEN (password নয়, token!)
```

---

## সম্পূর্ণ Command Sequence (Copy-Paste):

```bash
# 1. Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# 2. Git initialize করুন
git init

# 3. Git config (প্রথমবার)
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# 4. Files add করুন
git add .

# 5. Commit করুন
git commit -m "Initial commit: Master Traders website"

# 6. Main branch set করুন
git branch -M main

# 7. GitHub repository URL add করুন
git remote add origin https://github.com/YOUR_USERNAME/master-traders.git

# 8. Code push করুন
git push -u origin main
```

---

## Daily Workflow (Code Update করার জন্য):

```bash
# 1. Changes check করুন
git status

# 2. Changes add করুন
git add .

# 3. Commit করুন
git commit -m "Description of changes"

# 4. Push করুন
git push
```

---

## Troubleshooting

### Problem 1: "Repository not found"

**Solution:**
- Repository URL correct আছে কিনা check করুন
- Username correct আছে কিনা verify করুন
- Repository public আছে কিনা check করুন

### Problem 2: "Authentication failed"

**Solution:**
- Personal Access Token ব্যবহার করুন (password নয়)
- Token-এ `repo` permission আছে কিনা check করুন
- Token expire হয়ে গেছে কিনা check করুন

### Problem 3: "Remote origin already exists"

**Solution:**
```bash
# Remote remove করুন
git remote remove origin

# আবার add করুন
git remote add origin https://github.com/YOUR_USERNAME/master-traders.git
```

### Problem 4: "Failed to push"

**Solution:**
```bash
# Force push (যদি প্রয়োজন হয়, careful!)
git push -u origin main --force

# অথবা pull করুন
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

## GitHub Repository Settings

### Repository Name Change:

1. Repository → **Settings** → **General**
2. **Repository name** change করুন
3. **Rename** click করুন

### Repository Delete:

1. Repository → **Settings** → **General**
2. Scroll down → **Danger Zone**
3. **Delete this repository**
4. Repository name type করুন
5. **Delete** click করুন

---

## Best Practices

### .gitignore File

আমাদের project-এ `.gitignore` file আছে, যেটি automatically sensitive files ignore করবে:
- `node_modules/`
- `.next/`
- `.env.local`
- etc.

### Commit Messages

Good commit messages:
```
✅ "Add user authentication"
✅ "Fix cart calculation bug"
✅ "Update invoice design"
```

Bad commit messages:
```
❌ "update"
❌ "fix"
❌ "changes"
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

## GitHub Repository URL Format

```
https://github.com/USERNAME/REPOSITORY-NAME.git
```

**Example:**
```
https://github.com/mdriaz/master-traders.git
```

---

## Next Steps (Repository তৈরি হওয়ার পর)

1. ✅ Code push করুন (উপরে দেওয়া commands)
2. ✅ Vercel-এ connect করুন
3. ✅ Auto-deployment setup করুন

---

**Repository তৈরি হয়ে গেলে Vercel-এ deploy করতে পারবেন! 🚀**

