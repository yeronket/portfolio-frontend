# 🚀 Complete Push to GitHub & Deploy Guide

## 📋 Table of Contents
1. [Push to GitHub](#push-to-github)
2. [Deploy Frontend (Vercel)](#deploy-frontend-vercel)
3. [Deploy Backend (Railway)](#deploy-backend-railway)
4. [Connect Frontend to Backend](#connect-everything)
5. [Final Testing](#final-testing)

---

## 1️⃣ PUSH TO GITHUB

### Current Status
- ✅ Git repository initialized
- ✅ Remote: https://github.com/yeronket/portfolio-frontend.git
- ⚠️ Has uncommitted changes

### Step 1: Add Files to Git

```bash
# Add all important files
git add README.md
git add server/index.js
git add src/components/GitHubImport.jsx
git add *.md
git add *.sh
git add package.json
git add vite.config.js
git add tailwind.config.js
git add postcss.config.js
git add index.html
git add src/
git add public/
git add server/package.json
git add server/db.js
git add server/db-ecommerce.js
git add server/github.js

# Check what will be committed
git status
```

### Step 2: Commit Changes

```bash
git commit -m "Update portfolio with GitHub import fix and deployment preparation"
```

### Step 3: Push to GitHub

```bash
git push origin main
```

If you get errors, use:
```bash
git push -f origin main  # Force push (only if needed)
```

---

## 2️⃣ DEPLOY FRONTEND (VERCEL)

### Why Vercel?
- ✅ Perfect for React/Vite apps
- ✅ Free tier available
- ✅ Automatic deployments from GitHub
- ✅ Fast global CDN

### Steps:

#### A. Install Vercel CLI (Optional)
```bash
npm install -g vercel
```

#### B. Deploy via Vercel Website (Recommended)

1. **Go to:** https://vercel.com
2. **Sign up/Login** with GitHub
3. **Click "New Project"**
4. **Import** your repository: `yeronket/portfolio-frontend`
5. **Configure Project:**
   ```
   Framework Preset: Vite
   Root Directory: ./
   Build Command: npm run build
   Output Directory: dist
   Install Command: npm install
   ```

6. **Add Environment Variables:**
   ```
   VITE_API_URL = https://your-backend-url.up.railway.app
   ```
   (We'll get this URL in the next step)

7. **Click Deploy**

#### C. Deploy via CLI (Alternative)
```bash
cd /home/gold/Desktop/portfolio
vercel

# Follow prompts:
# - Link to existing project? No
# - Project name? portfolio
# - Directory? ./
# - Override settings? No
```

---

## 3️⃣ DEPLOY BACKEND (RAILWAY)

### Why Railway?
- ✅ Easy Node.js deployment
- ✅ Free tier with database support
- ✅ PostgreSQL/MySQL available
- ✅ Environment variables support

### Steps:

#### A. Via Railway Website (Recommended)

1. **Go to:** https://railway.app
2. **Sign up/Login** with GitHub
3. **Click "New Project"**
4. **Select "Deploy from GitHub repo"**
5. **Choose:** `yeronket/portfolio-frontend`
6. **Configure:**
   ```
   Root Directory: server
   Start Command: npm start
   ```

7. **Add Environment Variables:**
   ```
   PORT=3001
   NODE_ENV=production
   DB_TYPE=sqlite
   GITHUB_TOKEN=your_github_token_here
   EMAIL_SERVICE=gmail
   EMAIL_USER=workuteshome01@gmail.com
   EMAIL_PASSWORD=qiozofakvaxdblrm
   RECIPIENT_EMAIL=workuteshome01@gmail.com
   ```

8. **Important:** Add SQLite persistent volume
   - Go to "Variables" tab
   - Click "Add Volume"
   - Mount Path: `/app/server`
   - This keeps your database persistent

9. **Deploy**

10. **Copy the URL** (e.g., `https://portfolio-backend-production.up.railway.app`)

#### B. Alternative: Use Render.com

1. **Go to:** https://render.com
2. **Sign up/Login** with GitHub
3. **New > Web Service**
4. **Connect:** `yeronket/portfolio-frontend`
5. **Configure:**
   ```
   Name: portfolio-backend
   Root Directory: server
   Environment: Node
   Build Command: npm install
   Start Command: npm start
   ```
6. **Add Environment Variables** (same as above)
7. **Create Web Service**

---

## 4️⃣ CONNECT FRONTEND TO BACKEND

### Update Frontend Environment

1. **Get your Railway backend URL**
   Example: `https://portfolio-backend-production.up.railway.app`

2. **Update Vercel Environment Variables:**
   - Go to Vercel Dashboard
   - Your Project > Settings > Environment Variables
   - Update `VITE_API_URL` to your Railway URL
   - Example: `VITE_API_URL=https://portfolio-backend-production.up.railway.app`

3. **Redeploy Frontend:**
   - Vercel Dashboard > Deployments
   - Click "Redeploy"

### Test Connection

```bash
# Test backend API
curl https://your-railway-url.up.railway.app/api/projects

# Should return your projects JSON
```

---

## 5️⃣ FINAL TESTING

### Test Your Live Site

1. **Open your Vercel URL:**
   Example: `https://portfolio-frontend.vercel.app`

2. **Check Projects Section:**
   - Should show all 8 projects
   - If not, check browser console (F12)

3. **Test Contact Form:**
   - Fill out and submit
   - Check if email arrives

4. **Test GitHub Import:**
   - Go to Dashboard
   - Try importing from GitHub
   - Should work if GITHUB_TOKEN is set

### Troubleshooting

#### Projects not showing?

**Check:**
```bash
# 1. Backend is running
curl https://your-backend-url/api/projects

# 2. CORS is enabled (already set in server/index.js)

# 3. Environment variable is correct
# In Vercel: VITE_API_URL should match your backend URL
```

**Fix:**
- Ensure `VITE_API_URL` in Vercel matches Railway URL exactly
- No trailing slash: ✅ `https://api.example.com`
- With trailing slash: ❌ `https://api.example.com/`

#### Database empty on Railway?

**Solution:** You need to seed projects on Railway

**Option 1: Add seed to start script**

Update `server/package.json`:
```json
{
  "scripts": {
    "start": "node index.js",
    "seed": "node seed-projects.js",
    "start:prod": "node seed-projects.js && node index.js"
  }
}
```

In Railway, set Start Command: `npm run start:prod`

**Option 2: Use Railway CLI**
```bash
railway login
railway link
railway run node seed-projects.js
```

---

## 📊 DEPLOYMENT CHECKLIST

### Before Deployment
- ✅ Code pushed to GitHub
- ✅ .gitignore excludes .env files
- ✅ All dependencies in package.json
- ✅ Build command tested locally

### Frontend (Vercel)
- ✅ Project imported from GitHub
- ✅ Build settings configured
- ✅ VITE_API_URL environment variable set
- ✅ Deployment successful
- ✅ Site loads correctly

### Backend (Railway)
- ✅ Project imported from GitHub
- ✅ Environment variables set
- ✅ Database volume configured
- ✅ Projects seeded
- ✅ API responding

### Connection
- ✅ Frontend can reach backend
- ✅ CORS working
- ✅ Projects displaying
- ✅ Contact form working

---

## 🎯 YOUR DEPLOYMENT URLS

After deployment, update these:

```
Frontend URL: https://portfolio-frontend.vercel.app
Backend URL: https://portfolio-backend.up.railway.app
Dashboard: https://portfolio-frontend.vercel.app/dashboard
```

---

## 🔄 FUTURE UPDATES

### To Update Your Site:

1. **Make changes locally**
2. **Test:** `npm run dev`
3. **Commit:** `git commit -am "Update message"`
4. **Push:** `git push origin main`
5. **Auto-deploy:** Vercel & Railway will auto-deploy!

---

## 🆘 COMMON ISSUES

### Issue: "Failed to fetch projects"

**Cause:** Frontend can't reach backend

**Fix:**
1. Check VITE_API_URL in Vercel
2. Ensure backend is running on Railway
3. Check CORS settings in server/index.js

### Issue: "Database is empty"

**Cause:** Projects not seeded on Railway

**Fix:**
1. Run seed script: `railway run node seed-projects.js`
2. Or import projects via Dashboard

### Issue: "GitHub import not working"

**Cause:** GITHUB_TOKEN not set or invalid

**Fix:**
1. Generate new token: https://github.com/settings/tokens
2. Add to Railway environment variables
3. Restart backend

---

## 🎓 ARCHITECTURE OVERVIEW

```
┌─────────────────────────────────────────────┐
│         YOUR DEPLOYED PORTFOLIO             │
├─────────────────────────────────────────────┤
│                                             │
│  Frontend (Vercel)        Backend (Railway) │
│  ↓                        ↓                 │
│  • React/Vite app         • Node.js API     │
│  • Global CDN             • SQLite DB       │
│  • Auto-deploy on push    • Persistent vol  │
│  • HTTPS enabled          • HTTPS enabled   │
│                                             │
│  Users → Vercel → Railway → Database        │
│          (UI)     (API)     (Data)          │
│                                             │
└─────────────────────────────────────────────┘
```

---

## 📚 HELPFUL COMMANDS

```bash
# Push to GitHub
git add .
git commit -m "Your message"
git push origin main

# Deploy frontend (Vercel CLI)
vercel --prod

# Check backend logs (Railway CLI)
railway logs

# Seed database on Railway
railway run node seed-projects.js

# Local development
npm run dev
```

---

**You're ready to deploy! Follow the steps above and your portfolio will be live!** 🚀
