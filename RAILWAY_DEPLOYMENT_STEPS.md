# 🚂 RAILWAY DEPLOYMENT - COMPLETE STEPS

## ✅ WHERE YOU ARE NOW:
- Frontend deployed on Vercel ✅
- On Railway dashboard
- Need to deploy backend

---

## 🎯 STEP-BY-STEP RAILWAY DEPLOYMENT

### **STEP 1: Create New Project on Railway**

**Look for one of these buttons (usually top right):**
- "New Project"
- "+ New"
- "Create"

**Click it!**

---

### **STEP 2: Choose Deployment Method**

You'll see options:
- **Deploy from GitHub repo** ← **CLICK THIS ONE**
- Deploy from template
- Empty project

**Click "Deploy from GitHub repo"**

---

### **STEP 3: Select Your Repository**

You'll see a list of your repositories.

**Find and click:** `yeronket/portfolio-frontend`

Railway will start deploying automatically.

---

### **STEP 4: Wait for Initial Deployment**

You'll see:
- Deployment logs
- "Building..."
- Progress

**Wait about 2-3 minutes.**

⚠️ **IT WILL FAIL** - This is expected! We need to configure it.

---

### **STEP 5: Configure Root Directory** ⚠️ **CRITICAL!**

After the deployment (even if failed):

**A. Find Settings:**
- Look for **"Settings"** tab/button (left sidebar or top)
- **Click it**

**B. Find Root Directory:**
- Scroll down in Settings
- Look for **"Root Directory"** or **"Source"** section
- You'll see a field that says: `/` 

**C. Change it:**
- Click the field
- Delete `/`
- Type: `server`
- **Click "Save"** or **"Update"**

---

### **STEP 6: Add Environment Variables** ⚠️ **CRITICAL!**

**A. Find Variables Tab:**
- Look for **"Variables"** tab (left sidebar or top)
- **Click it**

**B. Add Each Variable:**

Click **"New Variable"** or **"+ Add"** for each one:

**Variable 1:**
```
Name: PORT
Value: 3001
```
Click "Add"

**Variable 2:**
```
Name: DB_TYPE
Value: sqlite
```
Click "Add"

**Variable 3:**
```
Name: EMAIL_SERVICE
Value: gmail
```
Click "Add"

**Variable 4:**
```
Name: EMAIL_USER
Value: workuteshome01@gmail.com
```
Click "Add"

**Variable 5:**
```
Name: EMAIL_PASSWORD
Value: qiozofakvaxdblrm
```
Click "Add"

**Variable 6:**
```
Name: RECIPIENT_EMAIL
Value: workuteshome01@gmail.com
```
Click "Add"

---

### **STEP 7: Redeploy**

**A. Find Deployments:**
- Click **"Deployments"** tab (left sidebar or top)

**B. Trigger New Deployment:**
- Look for **"Deploy"** or **"Redeploy"** button
- **Click it**

**C. Wait:**
- Watch logs
- Wait 2-3 minutes
- Should say "Success" or "Deployed"

---

### **STEP 8: Get Your Railway URL** 🔗

**A. Go to Settings:**
- Click **"Settings"** tab

**B. Find Domains:**
- Scroll to **"Domains"** section
- You'll see a URL like:
  ```
  gallant-quietude-production.up.railway.app
  ```
  or
  ```
  portfolio-backend-production.up.railway.app
  ```

**C. Copy the URL:**
- **Just the domain part** (no https://)
- Example: `gallant-quietude-production.up.railway.app`

**📝 SAVE THIS URL!** You need it for the next step!

---

## 🔗 AFTER RAILWAY IS DEPLOYED

### **STEP 9: Connect Vercel to Railway**

**A. Go back to Vercel:**
- Open your Vercel tab
- Go to your project dashboard

**B. Open Settings:**
- Click **"Settings"** (top menu)
- Click **"Environment Variables"** (left sidebar)

**C. Add or Update Variable:**
- If you see `VITE_API_URL` → Click "Edit"
- If not → Click "Add New"

**Enter:**
```
Name: VITE_API_URL
Value: https://your-railway-domain.up.railway.app
```
(Use your Railway URL from Step 8, add `https://` at the start)

**Click "Save"**

**D. Redeploy Vercel:**
- Click **"Deployments"** (top menu)
- Find the latest deployment
- Click **"..."** (three dots menu)
- Click **"Redeploy"**
- Confirm
- Wait 1-2 minutes

---

### **STEP 10: Add Your Projects**

**A. Go to your live dashboard:**
```
https://your-vercel-url.vercel.app/dashboard
```

**B. Import from GitHub:**
1. Scroll to "Import from GitHub" section
2. Enter username: `yeronket`
3. Click "Fetch Repos"
4. Select your 8 repositories
5. Click "Import Selected Projects"

---

### **STEP 11: TEST YOUR SITE! 🎉**

**Visit:** `https://your-vercel-url.vercel.app`

You should see:
- ✅ Homepage loads
- ✅ All 8 projects displayed
- ✅ Contact form works
- ✅ Everything live!

---

## 📊 DEPLOYMENT CHECKLIST

- [x] Frontend deployed to Vercel
- [ ] Backend deployed to Railway
- [ ] Root directory set to `server`
- [ ] Environment variables added (6 total)
- [ ] Railway redeployed
- [ ] Railway URL copied
- [ ] Vercel VITE_API_URL updated
- [ ] Vercel redeployed
- [ ] Projects imported
- [ ] Site tested and working

---

## 🆘 TROUBLESHOOTING

### Railway deployment fails?
- Check root directory is `server`
- Check all 6 environment variables are added
- Redeploy after making changes

### Vercel shows "No projects"?
- Check VITE_API_URL is correct
- Must have `https://` at the start
- Must match your Railway URL exactly
- Redeploy after changing

### Can't find Railway URL?
- Settings tab → Domains section
- Should be at the top of domains list

---

## 🎯 SUMMARY

**Current Status:**
1. ✅ Frontend on Vercel (DONE)
2. ⏳ Backend on Railway (DO NOW)
3. ⏳ Connect them
4. ⏳ Import projects
5. ⏳ COMPLETE!

**Time Remaining:** ~10 minutes

---

**START NOW: Click "New Project" on Railway!** 🚀
