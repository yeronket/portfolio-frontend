# 🔄 RAILWAY BACKEND RESTART GUIDE

## ⚠️ CURRENT STATUS:

The Railway backend is showing a **502 error** (Application failed to respond).

This is **normal** and easily fixed! Railway's free tier services sleep after inactivity.

---

## ✅ HOW TO FIX (2 MINUTES):

### **Step 1: Go to Railway Dashboard**

Open this URL:
```
https://railway.app/dashboard
```

Log in with your Railway account.

---

### **Step 2: Find Your Service**

Look for your project/service named:
- **"virtuous-success"**
- Or **"portfolio-frontend"**

Click on it to open the service details.

---

### **Step 3: Check the Logs**

1. Click on the **"Logs"** tab
2. Look for any error messages
3. Common issues:
   - "Port already in use" → Restart will fix
   - "Missing environment variable" → Check variables
   - "Cannot find module" → Redeploy needed

---

### **Step 4: Restart the Service**

**Option A: Quick Restart**
1. Click the **"⋮" (three dots)** menu
2. Select **"Restart"**
3. Wait 30 seconds for service to restart

**Option B: Redeploy**
1. Click **"Deployments"** tab
2. Click **"Redeploy"** on the latest deployment
3. Wait 1-2 minutes for deployment to complete

---

### **Step 5: Verify Environment Variables**

Click on **"Variables"** tab and confirm these exist:

```
PORT = 3001
DB_TYPE = sqlite
EMAIL_SERVICE = gmail
EMAIL_USER = workuteshome01@gmail.com
EMAIL_PASSWORD = qiozofakvaxdblrm
RECIPIENT_EMAIL = workuteshome01@gmail.com
```

If any are missing, add them and restart.

---

### **Step 6: Test the Backend**

After restart, test the API in your browser:

```
https://portfolio-frontend-production-289a1864.up.railway.app/api/projects
```

**You should see:** `[]` (empty array)

This means the backend is working! ✅

---

## 🔧 COMMON ISSUES & SOLUTIONS:

### **Issue 1: "Application failed to respond"**
- **Cause:** Service is sleeping (cold start)
- **Solution:** Click "Restart" and wait 30 seconds

### **Issue 2: "Port 3001 already in use"**
- **Cause:** Previous instance didn't stop
- **Solution:** Restart will force kill old instance

### **Issue 3: "Cannot find module"**
- **Cause:** Dependencies not installed
- **Solution:** Click "Redeploy" to reinstall

### **Issue 4: "Database locked"**
- **Cause:** Multiple instances accessing SQLite
- **Solution:** Restart to clear lock

### **Issue 5: "Missing environment variable"**
- **Cause:** Variables not set in Railway
- **Solution:** Add missing variables in Variables tab

---

## 📱 AFTER BACKEND IS FIXED:

1. **Test your dashboard:**
   ```
   https://portfolio-frontend-9ui8-vercel.app/dashboard
   ```
   Should load without "Failed to fetch" errors

2. **Import your projects:**
   - Use GitHub Import feature
   - Username: `yeronket`

3. **Check your live portfolio:**
   ```
   https://portfolio-frontend-9ui8-vercel.app
   ```
   Projects should display!

---

## 🎯 ALTERNATIVE: REDEPLOY FROM GITHUB

If restart doesn't work, trigger a fresh deployment:

### **In Railway Dashboard:**

1. Click **"Settings"** tab
2. Scroll to **"Service Source"**
3. Click **"Disconnect"** (if needed)
4. Click **"Connect Repo"**
5. Select: `yeronket/portfolio-frontend`
6. Set **Root Directory:** `server`
7. Click **"Deploy"**
8. Wait 2-3 minutes

---

## 🔍 VERIFY DEPLOYMENT SETTINGS:

**In Railway Settings, confirm:**

| Setting | Value |
|---------|-------|
| **Root Directory** | `server` |
| **Start Command** | `npm start` |
| **Port** | `3001` |
| **Region** | Any (closest to you) |

---

## 📊 RAILWAY SERVICE DETAILS:

**Your Service Info:**
- **Service Name:** virtuous-success
- **Domain:** portfolio-frontend-production-289a1864.up.railway.app
- **Framework:** Node.js
- **Port:** 3001
- **Database:** SQLite (file-based)

---

## 💡 PRO TIPS:

### **Tip 1: Keep Service Active**
Railway free tier sleeps after inactivity. To keep it active:
- Visit the dashboard URL regularly
- Or upgrade to paid tier ($5/month)

### **Tip 2: Monitor Logs**
Check logs regularly:
- Click "Logs" tab in Railway
- Filter by "Error" to see issues
- Logs show all API requests

### **Tip 3: Database Persistence**
Your SQLite database persists across restarts:
- Projects won't be lost
- Data is stored in Railway volumes

### **Tip 4: Use Health Check**
Add to your backend code (optional):
```javascript
app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});
```

---

## 🆘 IF NOTHING WORKS:

### **Last Resort: Fresh Deployment**

1. **Delete the Railway service:**
   - Go to Settings → Danger Zone
   - Click "Delete Service"
   - Confirm deletion

2. **Create new service:**
   - Click "New Project"
   - Select "Deploy from GitHub"
   - Choose `yeronket/portfolio-frontend`
   - Set root directory to `server`
   - Add all environment variables
   - Deploy!

3. **Update Vercel:**
   - Go to Vercel dashboard
   - Open your project settings
   - Update `VITE_API_URL` with new Railway URL
   - Redeploy

---

## ✅ QUICK CHECKLIST:

- [ ] Logged into Railway dashboard
- [ ] Found "virtuous-success" service
- [ ] Checked logs for errors
- [ ] Verified environment variables exist
- [ ] Clicked "Restart"
- [ ] Waited 30 seconds
- [ ] Tested API endpoint (should return `[]`)
- [ ] Tested dashboard (no "Failed to fetch" errors)
- [ ] Ready to import projects!

---

## 🎉 ONCE BACKEND IS RUNNING:

Your portfolio will be **100% operational!**

**Next steps:**
1. ✅ Backend restarted
2. ✅ API responding
3. ✅ Dashboard working
4. ⏳ Import your 8 projects
5. ⏳ Share your portfolio!

---

**Dashboard:** https://portfolio-frontend-9ui8-vercel.app/dashboard

**Test API:** https://portfolio-frontend-production-289a1864.up.railway.app/api/projects

**Railway:** https://railway.app/dashboard

---

