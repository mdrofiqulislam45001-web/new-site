# 📦 Vercel CLI Install করার নির্দেশনা

## Prerequisites (প্রয়োজনীয়)

### Node.js এবং npm check করুন

```bash
# Node.js version check করুন
node --version
# Output: v18.x.x বা v20.x.x হওয়া উচিত

# npm version check করুন
npm --version
# Output: 9.x.x বা তার উপরে হওয়া উচিত
```

**যদি Node.js না থাকে:**
1. https://nodejs.org/ এ যান
2. LTS version download করুন (v20.x.x recommended)
3. Install করুন
4. Terminal restart করুন

---

## Vercel CLI Install (Mac/Linux/Windows)

### Method 1: npm ব্যবহার করে (Recommended)

```bash
# Global install করুন
npm install -g vercel

# Install verify করুন
vercel --version
```

**Expected Output:**
```
vercel/32.x.x
```

### Method 2: npx ব্যবহার করে (Temporary, no install needed)

```bash
# প্রতিবার npx ব্যবহার করতে হবে
npx vercel
```

### Method 3: Homebrew ব্যবহার করে (Mac only)

```bash
# Homebrew install করুন (যদি না থাকে)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Vercel CLI install করুন
brew install vercel-cli

# Verify করুন
vercel --version
```

---

## Installation Troubleshooting

### Problem 1: Permission Denied Error

**Error:** `EACCES: permission denied`

**Solution (Mac/Linux):**
```bash
# Option 1: sudo ব্যবহার করুন (not recommended)
sudo npm install -g vercel

# Option 2: npm prefix change করুন (better)
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
npm install -g vercel
```

**Solution (Windows):**
- Run Terminal as Administrator
- Or use PowerShell as Administrator

### Problem 2: Command Not Found

**Error:** `vercel: command not found`

**Solution:**
```bash
# npm global bin path check করুন
npm config get prefix

# PATH-এ add করুন
export PATH="$(npm config get prefix)/bin:$PATH"

# Permanent করার জন্য ~/.zshrc বা ~/.bashrc-এ add করুন
echo 'export PATH="$(npm config get prefix)/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### Problem 3: Old Version

**Solution:**
```bash
# Update করুন
npm update -g vercel

# অথবা uninstall করে reinstall করুন
npm uninstall -g vercel
npm install -g vercel@latest
```

---

## Verify Installation

```bash
# Version check
vercel --version

# Help দেখুন
vercel --help

# Login test
vercel login
```

---

## First Time Setup

### Step 1: Login

```bash
vercel login
```

**Options:**
- Browser-এ login (recommended)
- Email + password
- GitHub OAuth

### Step 2: Verify Login

```bash
vercel whoami
```

**Expected Output:**
```
Your email or username
```

---

## Quick Test

```bash
# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# Test deploy (preview)
vercel

# Production deploy
vercel --prod
```

---

## Uninstall (যদি প্রয়োজন হয়)

```bash
# Uninstall করুন
npm uninstall -g vercel

# Verify
vercel --version
# Should show: command not found
```

---

## Alternative: Use Vercel Dashboard

যদি CLI install করতে সমস্যা হয়, আপনি Vercel Dashboard ব্যবহার করতে পারেন:

1. https://vercel.com এ যান
2. Sign up/Login করুন
3. "Add New Project" click করুন
4. GitHub repository connect করুন
5. Auto-deploy হবে

---

## System Requirements

- **Node.js:** v18.x.x বা তার উপরে
- **npm:** v9.x.x বা তার উপরে
- **OS:** macOS, Linux, Windows
- **Internet:** Active connection required

---

## Additional Resources

- Official Docs: https://vercel.com/docs/cli
- GitHub: https://github.com/vercel/vercel
- Support: https://vercel.com/support

---

**Installation successful হলে আপনি deploy করতে পারবেন! 🚀**

