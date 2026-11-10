# ✅ Deployment Checklist

## Step 1: Push to GitHub ✅

```bash
./push-to-github.sh
```

Or manually:
```bash
git add .
git commit -m "Prepare for deployment"
git push origin main
```

## Step 2: Deploy Frontend to Vercel 🎨

1. Go to: https://vercel.com/signup
2. Sign in with GitHub
3. Click "New Project"
4. Import `yeronket/portfolio-frontend`
5. Settings:
   - Framework: Vite
   - Build Command: `npm run build`
   - Output Directory: `dist`
6. Environment Variables:
   - `VITE_API_URL` = (will add after backend is deployed)
7. Click "Deploy"

## Step 3: Deploy Backend to Railway 🚂

1. Go to: https://railway.app/login
2. Sign in with GitHub
3. Click "New Project" → "Deploy from GitHub repo"
4. Select `yeronket/portfolio-frontend`
5. Settings:
   - Root Directory: `server`
   - Start Command: `npm start`
6. Add Environment Variables:
   ```
   PORT=3001
   DB_TYPE=sqlite
   GITHUB_TOKEN=your_token_here
   EMAIL_SERVICE=gmail
   EMAIL_USER=workuteshome01@gmail.com
   EMAIL_PASSWORD=qiozofakvaxdblrm
   RECIPIENT_EMAIL=workuteshome01@gmail.com
   ```
7. Click "Deploy"
8. **Copy your Railway URL** (e.g., `https://portfolio-backend-production.up.railway.app`)

## Step 4: Connect Frontend to Backend 🔗

1. Go back to Vercel project
2. Settings → Environment Variables
3. Update `VITE_API_URL` with your Railway URL
4. Redeploy (Deployments → Click "Redeploy")

## Step 5: Seed Database 🌱

Railway CLI:
```bash
npm install -g @railway/cli
railway login
railway link
railway run node seed-projects.js
```

Or create projects manually via dashboard at:
`https://your-vercel-url.vercel.app/dashboard`

## Step 6: Test Everything ✅

- [ ] Frontend loads: https://your-vercel-url.vercel.app
- [ ] Projects display correctly
- [ ] Contact form works
- [ ] GitHub import works (if token set)
- [ ] Dashboard accessible

---

## Quick Deploy Commands

```bash
# 1. Push to GitHub
./push-to-github.sh

# 2. Deploy (if CLI installed)
vercel --prod
railway up
```

---

## Your URLs (Fill these in after deployment)

```
Frontend: https://_____________________.vercel.app
Backend: https://_____________________.railway.app
Dashboard: https://_____________________.vercel.app/dashboard
GitHub Repo: https://github.com/yeronket/portfolio-frontend
```

---

## Support

- Vercel Docs: https://vercel.com/docs
- Railway Docs: https://docs.railway.app
- Full Guide: See PUSH_AND_DEPLOY_GUIDE.md
