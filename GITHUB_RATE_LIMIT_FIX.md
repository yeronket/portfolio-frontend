# 🔧 GitHub Rate Limit - Quick Fix Guide

## Problem
You're seeing: **"GitHub rate limit reached. Add a GitHub token in the server .env file to continue."**

This happens because GitHub limits **unauthenticated requests to 60 per hour**.

## Solution
Add a GitHub Personal Access Token to bypass the limit (increases to **5,000 requests/hour**).

---

## Step-by-Step Instructions

### 1️⃣ Create GitHub Personal Access Token

1. **Go to GitHub Settings**
   - Visit: https://github.com/settings/tokens
   - Or: GitHub → Your Profile Picture → Settings → Developer settings → Personal access tokens → Tokens (classic)

2. **Generate New Token**
   - Click **"Generate new token"** → **"Generate new token (classic)"**

3. **Configure Token**
   - **Note**: `Portfolio GitHub Import` (or any name you like)
   - **Expiration**: Choose duration (90 days recommended, or "No expiration" if preferred)
   - **Select scopes** (permissions):
     - ✅ `public_repo` - Access public repositories
     - ✅ `read:user` - Read user profile data

4. **Generate and Copy**
   - Click **"Generate token"** at the bottom
   - **⚠️ IMPORTANT**: Copy the token immediately! You won't see it again.
   - Token looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

---

### 2️⃣ Add Token to Your Server

1. **Open the file**: `/home/gold/Desktop/portfolio/server/.env`

2. **Find this line**:
   ```env
   GITHUB_TOKEN=
   ```

3. **Paste your token after the equals sign**:
   ```env
   GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   ```

4. **Save the file**

---

### 3️⃣ Restart Your Server

**Stop the backend server** (Ctrl+C in the terminal where it's running)

**Start it again**:
```bash
cd server
npm start
```

You should see:
```
Server is running on http://localhost:3000
Using database: SQLITE
```

---

### 4️⃣ Test GitHub Import

1. Go to your Dashboard at: http://localhost:5173/dashboard
2. Click on **"Projects"** tab
3. Enter your GitHub username in the **"Import from GitHub"** section
4. Click **"Fetch Repos"**
5. ✅ Should work without rate limit errors!

---

## Current Database Status

You currently have **8 projects** in your database:

### Featured Projects (3):
1. **ShopVibe Ecommerce** - ID: 1
2. **Mesob HRMS** - ID: 2  
3. **Portfolio Website** - ID: 9

### Regular Projects (5):
4. Subscription Management System - ID: 3
5. Smart Leave Management System - ID: 4
6. E-Commerce Platform - ID: 6
7. Task Manager App - ID: 7
8. Weather Dashboard - ID: 8

---

## Troubleshooting

### Issue: "Still seeing rate limit error"
**Solution**: Make sure you:
- Saved the `.env` file with the token
- Restarted the server completely
- Token is valid (check on GitHub settings)

### Issue: "Token not working"
**Solution**: 
- Verify the token has `public_repo` and `read:user` scopes
- Token might be expired - create a new one
- No spaces before or after the token in `.env`

### Issue: "No featured projects showing"
**Solution**: Your featured projects ARE in the database. Check:
- Is the frontend running? `npm run dev` in portfolio folder
- Is the backend running? `npm start` in server folder
- Check browser console for errors (F12 → Console tab)

---

## Need Help?

Check these files for more details:
- `GITHUB_TOKEN_SETUP.md` - Detailed token setup guide
- `DASHBOARD_GUIDE.md` - How to use the dashboard
- `PROJECT_MANAGEMENT_GUIDE.md` - Managing projects

---

## Quick Reference

| Issue | Rate Limit |
|-------|------------|
| Without token | 60 requests/hour |
| With token | 5,000 requests/hour |

**Token Format**: `ghp_` followed by 36 characters

**Token Scopes Needed**:
- ✅ `public_repo`
- ✅ `read:user`

---

✅ Once you add the token and restart, you're all set!
