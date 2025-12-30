# 📍 Local Project Location

## Project Path (সম্পূর্ণ Path):

```
/Users/mdriaz/Documents/MASER 2
```

## কিভাবে খুঁজে পাবেন:

### Method 1: Finder দিয়ে (Mac)

1. **Finder** খুলুন
2. **Documents** folder-এ যান
3. **"MASER 2"** folder খুলুন

**Path:**
```
Documents → MASER 2
```

### Method 2: Terminal দিয়ে

```bash
# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# Current location check করুন
pwd

# Output: /Users/mdriaz/Documents/MASER 2

# Files list দেখুন
ls -la
```

### Method 3: VS Code দিয়ে

1. **VS Code** খুলুন
2. **File** → **Open Folder**
3. Path paste করুন: `/Users/mdriaz/Documents/MASER 2`
4. **Open** click করুন

---

## Project Structure:

```
/Users/mdriaz/Documents/MASER 2/
├── app/                    # Next.js app directory
│   ├── page.tsx           # Home page
│   ├── login/             # Login page
│   ├── dashboard/         # User dashboard
│   ├── admin/             # Admin panel
│   └── about/             # About page
├── components/             # React components
│   ├── Cart.tsx
│   └── LanguageSwitcher.tsx
├── contexts/              # React contexts
│   └── LanguageContext.tsx
├── lib/                   # Utility functions
│   └── data.ts
├── package.json           # Dependencies
├── tsconfig.json          # TypeScript config
├── next.config.js         # Next.js config
└── tailwind.config.js     # Tailwind CSS config
```

---

## Quick Navigation Commands:

```bash
# Project folder-এ যান
cd "/Users/mdriaz/Documents/MASER 2"

# অথবা relative path
cd ~/Documents/MASER\ 2

# Current location check
pwd

# Files দেখুন
ls

# VS Code দিয়ে open করুন
code .
```

---

## Important Files Location:

| File | Location |
|------|----------|
| Home Page | `app/page.tsx` |
| Login Page | `app/login/page.tsx` |
| Dashboard | `app/dashboard/page.tsx` |
| Admin Panel | `app/admin/page.tsx` |
| Data Functions | `lib/data.ts` |
| Language Context | `contexts/LanguageContext.tsx` |
| Cart Component | `components/Cart.tsx` |
| Package Config | `package.json` |

---

## VS Code-এ Open করার জন্য:

```bash
cd "/Users/mdriaz/Documents/MASER 2"
code .
```

---

**এই folder-এ সব commands run করতে হবে! 📁**

