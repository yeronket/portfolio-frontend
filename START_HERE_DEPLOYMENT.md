# 🚀 START HERE: Deploy Your Portfolio in 15 Minutes

## ✅ Step 1: Code is Already on GitHub!

Your code is here: **https://github.com/yeronket/portfolio-frontend**

---

## 🎨 Step 2: Deploy Frontend (Vercel) - 5 minutes

### Quick Deploy Button (Easiest Way)

1. Click this link: **https://vercel.com/new**
2. Sign in with GitHub
3. Import: `yeronket/portfolio-frontend`
4. Click "Deploy" (use default settings)
5. Wait 2-3 minutes
6. **Save your URL:** `https://________.vercel.app`

That's it! Frontend is live!

---

## 🚂 Step 3: Deploy Backend (Railway) - 5 minutes

### Quick Deploy

1. Click: **https://railway.app/new**
2. Sign in with GitHub
3. "Deploy from GitHub repo" → Select `yeronket/portfolio-frontend`
4. Wait for deploy to complete
5. Click on your service → Settings
6. **Set Root Directory:** `server`
7. **Add Environment Variables** (click Variables tab):
   ```
   PORT=3001
   DB_TYPE=sqlite
   EMAIL_SERVICE=gmail
   EMAIL_USER=workuteshome01@gmail.com
   EMAIL_PASSWORD=qiozofakvaxdblrm
   RECIPIENT_EMAIL=workuteshome01@gmail.com
   ```
8. Service will restart automatically
9. **Copy your URL:** Settings → Domains → Copy the URL

---

## 🔗 Step 4: Connect Them - 2 minutes

1. Go back to **Vercel** → Your project
2. Settings → Environment Variables
3. **Add new variable:**
   - Name: `VITE_API_URL`
   - Value: Your Railway URL (paste it here)
   - Example: `https://portfolio-backend-production.up.railway.app`
4. Deployments → Click "Redeploy"

---

## 🌱 Step 5: Add Projects - 3 minutes

Visit your dashboard: `https://your-vercel-url.vercel.app/dashboard`

**Option A: Import from GitHub**
- Enter your GitHub username
- Select repositories
- Click Import

**Option B: Add Manually**
- Click "Add New Project"
- Fill in details
- Save

---

## ✅ DONE! Test Your Live Site

Visit: `https://your-vercel-url.vercel.app`

You should see:
- ✅ Your portfolio homepage
- ✅ Projects section with your projects
- ✅ Working contact form
- ✅ Functional dashboard

---

## 🎉 Congratulations!

Your portfolio is now LIVE on the internet! 🌍

**Share your link:**
```
https://your-vercel-url.vercel.app
```

---

## 🔄 How to Update Your Site Later

```bash
# 1. Make changes in your code
# 2. Test locally
npm run dev

# 3. Push to GitHub
git add .
git commit -m "Update portfolio"
git push origin main

# 4. Vercel & Railway auto-deploy!
# Your site updates in 2-3 minutes
```

---

## 📱 Optional: Add Custom Domain

### On Vercel:
1. Settings → Domains
2. Add your domain (e.g., `yourname.com`)
3. Update DNS records (follow Vercel instructions)

---

## 🆘 Need Help?

### Site not loading?
- Wait 2-3 minutes after deployment
- Check Vercel deployment logs

### Projects not showing?
- Check if backend URL is correct in Vercel
- Visit `https://your-railway-url.up.railway.app/api/projects`
- Should return JSON data

### Contact form not working?
- Email credentials in Railway environment variables
- Check Railway logs for errors

---

## 📚 More Resources

- Full Guide: `PUSH_AND_DEPLOY_GUIDE.md`
- Checklist: `DEPLOY_CHECKLIST.md`
- Complete Details: `DEPLOYMENT_COMPLETE.md`

---

## 💡 Quick Links

- **Vercel Dashboard:** https://vercel.com/dashboard
- **Railway Dashboard:** https://railway.app/dashboard
- **GitHub Repo:** https://github.com/yeronket/portfolio-frontend

---

**Your portfolio is ready to shine! 🌟**

Total time: ~15 minutes | Cost: $0 (free tiers)
