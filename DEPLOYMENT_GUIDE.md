# 🚀 Portfolio Deployment Guide

Complete guide to push your portfolio to GitHub and deploy it online!

---

## 📋 Table of Contents
1. [Push to GitHub](#1-push-to-github)
2. [Deploy Frontend (Vercel/Netlify)](#2-deploy-frontend)
3. [Deploy Backend (Render/Railway)](#3-deploy-backend)
4. [Environment Variables](#4-environment-variables)
5. [Testing Deployment](#5-testing-deployment)

---

## 1. 🗂️ Push to GitHub

### Step 1: Check Current Status
Your git repository is already initialized and connected to:
```
https://github.com/yeronket/portfolio-frontend.git
```

### Step 2: Stage Your Changes
```bash
# Add all modified files
git add .

# Or add specific files
git add src/ server/ package.json
```

### Step 3: Commit Your Changes
```bash
git commit -m "feat: add multilingual support (English, Afan Oromo, Amharic)"
```

### Step 4: Push to GitHub
```bash
# Push to main branch
git push origin main

# If this is your first push and it fails, use:
git push -u origin main
```

### ✅ Verify on GitHub
Go to: https://github.com/yeronket/portfolio-frontend
- Check that your files are uploaded
- Verify the latest commit shows your changes

---

## 2. 🌐 Deploy Frontend (Vercel - RECOMMENDED)

Vercel is perfect for React/Vite apps and offers free hosting!

### Option A: Deploy via Vercel Dashboard (Easiest)

1. **Go to [vercel.com](https://vercel.com)** and sign up/login with GitHub

2. **Click "Add New Project"**

3. **Import your GitHub repository:**
   - Select `yeronket/portfolio-frontend`
   - Click "Import"

4. **Configure Project:**
   - **Framework Preset:** Vite
   - **Root Directory:** `./` (leave default)
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
   - **Install Command:** `npm install`

5. **Add Environment Variables:**
   ```
   VITE_API_URL=https://your-backend-url.com
   ```
   (We'll get this URL after deploying the backend)

6. **Click "Deploy"**

7. **Your site will be live at:** `https://your-portfolio.vercel.app`

### Option B: Deploy via Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
cd /home/gold/Desktop/portfolio
vercel

# Follow the prompts:
# - Set up and deploy? Yes
# - Which scope? Your account
# - Link to existing project? No
# - Project name? portfolio
# - Directory? ./
# - Override settings? No

# For production deployment:
vercel --prod
```

---

## 3. 🖥️ Deploy Backend (Render - FREE)

### Step 1: Prepare Backend for Deployment

First, let's make sure your backend is ready:

#### Update `server/package.json` with start script:
```json
{
  "scripts": {
    "start": "node index.js",
    "dev": "nodemon index.js"
  }
}
```

#### Create `server/.gitignore` if not exists:
```
node_modules/
.env
database.sqlite
*.log
```

### Step 2: Push Backend to GitHub

You can either:

**Option A: Same Repository (Monorepo)**
- Keep frontend and backend in same repo
- Backend in `/server` folder

**Option B: Separate Repository**
```bash
cd /home/gold/Desktop/portfolio/server
git init
git add .
git commit -m "initial commit: portfolio backend"
git branch -M main
git remote add origin https://github.com/yeronket/portfolio-backend.git
git push -u origin main
```

### Step 3: Deploy on Render

1. **Go to [render.com](https://render.com)** and sign up/login

2. **Click "New +" → "Web Service"**

3. **Connect GitHub Repository:**
   - If monorepo: Select `portfolio-frontend`, set Root Directory to `server`
   - If separate: Select `portfolio-backend`

4. **Configure Service:**
   ```
   Name: portfolio-backend
   Environment: Node
   Region: Choose closest to you
   Branch: main
   Root Directory: server (if monorepo)
   Build Command: npm install
   Start Command: node index.js
   ```

5. **Choose Free Plan**

6. **Add Environment Variables:**
   ```
   DB_TYPE=sqlite
   PORT=3000
   EMAIL_SERVICE=gmail
   EMAIL_USER=workuteshome01@gmail.com
   EMAIL_PASSWORD=qiozofakvaxdblrm
   RECIPIENT_EMAIL=workuteshome01@gmail.com
   GITHUB_TOKEN=your_github_token_here
   ```

7. **Click "Create Web Service"**

8. **Your backend URL will be:**
   ```
   https://portfolio-backend-xxxx.onrender.com
   ```

9. **Copy this URL** - you'll need it for the frontend!

---

## 4. 🔐 Environment Variables Setup

### Frontend (.env)
Create `/home/gold/Desktop/portfolio/.env`:
```env
VITE_API_URL=https://portfolio-backend-xxxx.onrender.com
```

### Backend (server/.env)
Already exists at `/home/gold/Desktop/portfolio/server/.env`:
```env
DB_TYPE=sqlite
PORT=3000
EMAIL_SERVICE=gmail
EMAIL_USER=workuteshome01@gmail.com
EMAIL_PASSWORD=qiozofakvaxdblrm
RECIPIENT_EMAIL=workuteshome01@gmail.com
GITHUB_TOKEN=your_github_token_here
```

**⚠️ IMPORTANT:** Never commit `.env` files to GitHub!

### Update Frontend with Backend URL

After backend is deployed:

1. Go to Vercel Dashboard → Your Project → Settings → Environment Variables
2. Add: `VITE_API_URL` = `https://your-backend-url.onrender.com`
3. Redeploy the frontend

---

## 5. ✅ Testing Deployment

### Test Frontend
1. Visit your Vercel URL: `https://your-portfolio.vercel.app`
2. Check all sections load correctly
3. Test language switching (🌐 globe icon)
4. Navigate through all pages

### Test Backend
1. Check backend health: `https://your-backend-url.onrender.com/api/projects`
2. Should return JSON with your projects

### Test Contact Form
1. Fill out the contact form on your deployed site
2. Click "Send Message"
3. Check if message is received
4. Verify email notification (if configured)

### Test Projects
1. Go to Dashboard page
2. Check if projects load from database
3. Try adding/editing projects

---

## 📝 Quick Deployment Checklist

- [ ] Push all changes to GitHub
- [ ] Deploy frontend on Vercel
- [ ] Deploy backend on Render
- [ ] Add backend URL to frontend environment variables
- [ ] Redeploy frontend with correct API URL
- [ ] Test all features on live site
- [ ] Share your portfolio URL! 🎉

---

## 🔄 Continuous Deployment

Both Vercel and Render offer automatic deployments:

### Vercel (Frontend)
- **Auto-deploys** when you push to `main` branch
- Preview deployments for pull requests
- Instant rollbacks if needed

### Render (Backend)
- **Auto-deploys** when you push to `main` branch
- Zero-downtime deployments
- Free SSL certificates

**To update your site:**
```bash
# Make changes to your code
git add .
git commit -m "your update message"
git push origin main

# Both frontend and backend will auto-deploy!
```

---

## 🌟 Alternative Deployment Options

### Frontend Alternatives:
1. **Netlify** - Similar to Vercel, great UI
2. **GitHub Pages** - Free, but requires some config
3. **Cloudflare Pages** - Fast global CDN

### Backend Alternatives:
1. **Railway** - Easy setup, generous free tier
2. **Fly.io** - Great for Node.js apps
3. **Heroku** - Classic choice (paid plans only now)
4. **DigitalOcean App Platform** - $5/month

---

## 🆘 Common Issues & Solutions

### Issue 1: CORS Errors
**Solution:** Add CORS configuration in `server/index.js`:
```javascript
app.use(cors({
  origin: ['https://your-portfolio.vercel.app'],
  credentials: true
}));
```

### Issue 2: Database Not Working
**Solution:** Render filesystem is ephemeral. Consider:
- Using PostgreSQL (Render offers free tier)
- Or use persistent storage add-on

### Issue 3: Environment Variables Not Working
**Solution:**
- Restart services after adding env vars
- Check spelling and values
- For Vite, must use `VITE_` prefix

### Issue 4: Build Fails on Vercel
**Solution:**
- Check `package.json` scripts
- Ensure all dependencies are listed
- Check build logs for specific errors

---

## 📞 Need Help?

If you encounter issues:
1. Check deployment logs (Vercel/Render dashboard)
2. Verify environment variables are set correctly
3. Test API endpoints directly
4. Check browser console for errors

---

## 🎉 You're Done!

Once deployed, your portfolio will be:
- ✅ Live on the internet
- ✅ Auto-updating when you push to GitHub
- ✅ Multilingual (English, Afan Oromo, Amharic)
- ✅ Professional and impressive

**Share your portfolio:**
```
🌐 Portfolio: https://your-portfolio.vercel.app
💼 GitHub: https://github.com/yeronket/portfolio-frontend
```

---

**Last Updated:** November 7, 2026
**Status:** Ready to Deploy! 🚀
