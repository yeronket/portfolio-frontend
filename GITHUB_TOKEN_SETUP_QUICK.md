# 🔑 QUICK: ADD GITHUB TOKEN (5 Minutes)

## ⚠️ CURRENT ISSUE:

**"GitHub rate limit reached"**

GitHub allows only **60 requests/hour** without a token.  
With a token, you get **5,000 requests/hour**!

---

## ✅ QUICK SOLUTION (5 Minutes):

### **Step 1: Create GitHub Token**

1. **Go to:** https://github.com/settings/tokens

2. **Click:** "Generate new token" → "Generate new token (classic)"

3. **Fill in:**
   - **Note:** `Portfolio Import`
   - **Expiration:** `90 days`
   - **Scopes:** Check these two boxes:
     - ✅ `public_repo`
     - ✅ `read:user`

4. **Click:** "Generate token" (green button at bottom)

5. **COPY THE TOKEN** immediately!
   - Looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - **IMPORTANT:** Copy it NOW! You won't see it again!

---

### **Step 2: Add Token to Your Project**

**Open this file:**
```
/home/gold/Desktop/portfolio/server/.env
```

**Find this line:**
```env
GITHUB_TOKEN=
```

**Add your token after the =**
```env
GITHUB_TOKEN=ghp_your_token_here
```

**Example:**
```env
GITHUB_TOKEN=ghp_1234567890abcdefABCDEFghijklmnop
```

**Save the file!** ✅

---

### **Step 3: Restart Server**

```bash
# Stop current server (Ctrl+C if running)
# Then restart:
cd /home/gold/Desktop/portfolio
npm run dev
```

**That's it!** ✅

---

## 🎯 FULL STEP-BY-STEP WITH SCREENSHOTS:

### **1. Go to GitHub Token Settings**

Open: https://github.com/settings/tokens

You'll see "Personal access tokens" page.

### **2. Generate New Token**

Click: **"Generate new token"** dropdown  
Select: **"Generate new token (classic)"**

### **3. Configure Token**

Fill in the form:

**Token name (Note):**
```
Portfolio GitHub Import
```

**Expiration:**
```
90 days (or "No expiration" if you prefer)
```

**Select scopes:** (Check these boxes)
```
✅ public_repo
   Access public repositories
   
✅ read:user
   Read ALL user profile data
```

**Scroll down and click:**
```
Generate token (green button)
```

### **4. Copy Your Token**

You'll see a green box with your token:
```
ghp_1234567890abcdefghijklmnopqrstuvwxyz1234
```

**COPY IT IMMEDIATELY!**
- Click the copy icon 📋
- Or select all and Ctrl+C

⚠️ **You won't be able to see this token again!**

### **5. Add to .env File**

**Option A: Edit in terminal**
```bash
nano /home/gold/Desktop/portfolio/server/.env
```

**Option B: Edit in Kiro (or any text editor)**
- Open: `server/.env`
- Find: `GITHUB_TOKEN=`
- Add your token after the =
- Save file

**Before:**
```env
GITHUB_TOKEN=
```

**After:**
```env
GITHUB_TOKEN=ghp_1234567890abcdefghijklmnopqrstuvwxyz1234
```

### **6. Restart Your Server**

**If server is running:**
- Press `Ctrl+C` to stop it

**Then restart:**
```bash
cd /home/gold/Desktop/portfolio
npm run dev
```

**You'll see:**
```
Server is running on http://localhost:3001
```

### **7. Test GitHub Import**

1. Go to: `http://localhost:5174/dashboard`
2. Scroll to "Import from GitHub"
3. Enter username: `yeronket`
4. Click "Fetch Repos"
5. **Should work now!** ✅

---

## 🚀 ALTERNATIVE: MANUAL PROJECT IMPORT

If you don't want to create a token right now, you can add projects manually:

### **In Dashboard:**

1. Click **"Add New Project"** button
2. Fill in the form:
   - **Title:** e.g., "ShopVibe Ecommerce"
   - **Description:** What the project does
   - **Technologies:** React, Node.js, etc.
   - **GitHub URL:** Your repo URL
   - **Demo URL:** (optional)
3. Click **"Add Project"**
4. Repeat for all 8 projects

**This works without a token!** ✅

---

## ⏰ ANOTHER OPTION: WAIT 1 HOUR

GitHub rate limit resets every hour.

If you don't want to create a token, you can:
- **Wait 60 minutes**
- Then try importing again
- Limit resets automatically

---

## 🔐 SECURITY NOTE:

**Is it safe to add a GitHub token?**

✅ **YES**, because:
- Token only has `public_repo` and `read:user` permissions
- Cannot write, delete, or modify anything
- Only reads public data (repos you can already see on GitHub)
- Stored in `.env` file (not committed to GitHub)
- Can be revoked anytime at: https://github.com/settings/tokens

**Token is in `.gitignore`** - it won't be uploaded to GitHub! ✅

---

## 📊 RATE LIMITS:

| Method | Requests/Hour | Best For |
|--------|---------------|----------|
| **Without Token** | 60 | Small imports |
| **With Token** | 5,000 | Multiple imports, frequent use |

**Recommendation:** Add a token! It takes 5 minutes and lasts 90 days. ✅

---

## 🆘 TROUBLESHOOTING:

### **Problem: Token not working**

**Check:**
- Token copied completely (no spaces)
- Selected `public_repo` and `read:user` scopes
- Saved `.env` file
- Restarted server (`npm run dev`)

### **Problem: Can't find .env file**

**Location:**
```
/home/gold/Desktop/portfolio/server/.env
```

**Not:**
```
/home/gold/Desktop/portfolio/.env  ❌ (This is different)
```

### **Problem: Token expired**

**Solution:**
1. Go to: https://github.com/settings/tokens
2. Find your token
3. Click "Regenerate token"
4. Copy new token
5. Update `.env` file

---

## ✅ SUMMARY:

**To fix "GitHub rate limit":**

**Option 1: Add Token (5 mins)** ⭐ Recommended
1. Create token: https://github.com/settings/tokens
2. Copy token
3. Add to `server/.env` file
4. Restart server
5. Import works! ✅

**Option 2: Manual Import (10 mins)**
- Add projects manually in dashboard
- No token needed

**Option 3: Wait (60 mins)**
- Rate limit resets automatically
- Then try again

---

## 🎯 RECOMMENDED ACTION:

**Create the token!** It takes 5 minutes and lasts 90 days.

**Start here:** https://github.com/settings/tokens

**Follow steps above.** ✅

---

**Once token is added, you can import all your projects with one click!** 🚀

