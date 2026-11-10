# 🚀 How to Start Your Portfolio

## ⚠️ THE PROBLEM YOU'RE FACING

When you close your terminal or browser, **the backend server stops running**. This means:
- ❌ Projects disappear when you refresh
- ❌ GitHub import doesn't work
- ❌ Contact form stops working
- ❌ Database can't be accessed

## ✅ THE SOLUTION

You need to **keep BOTH servers running**:
1. **Backend Server** (port 3001) - Serves your database and API
2. **Frontend Server** (port 5173) - Serves your React website

---

## 🎯 RECOMMENDED: Use the Built-in Dev Script

You already have `concurrently` configured! Just run:

```bash
npm run dev
```

This will start **BOTH** servers at once:
- 📦 Backend: http://localhost:3001
- 🎨 Frontend: http://localhost:5173

**✨ Keep this terminal window open while you work!**

---

## 📋 ALTERNATIVE METHODS

### Method 1: Manual (Two Terminals)

**Terminal 1 - Backend:**
```bash
cd server
npm start
```
Keep this running!

**Terminal 2 - Frontend:**
```bash
npm run dev:frontend
# OR
npm start
```

### Method 2: Use the Startup Script

```bash
./start-dev.sh
```

This script starts both servers in the background.

### Method 3: Keep Backend Running Forever (PM2)

Install PM2 and run the backend permanently:

```bash
./start-backend-forever.sh
```

Then start frontend normally:
```bash
npm start
```

With PM2, the backend will:
- ✅ Keep running even after you close terminal
- ✅ Auto-restart if it crashes
- ✅ Survive computer restarts (with `pm2 startup`)

---

## 🐛 TROUBLESHOOTING

### Projects not showing?

**Check if backend is running:**
```bash
curl http://localhost:3001/api/projects
```

If you get an error, backend is not running!

**Check if frontend can reach backend:**
Open browser console (F12) and look for errors.

### Port already in use?

**Kill processes on ports:**
```bash
# Kill backend
lsof -ti:3001 | xargs kill -9

# Kill frontend  
lsof -ti:5173 | xargs kill -9
```

### Database is empty?

Check if database file exists:
```bash
ls -lh server/database.sqlite
```

Re-seed the database:
```bash
cd server
node seed-projects.js
```

---

## 📝 QUICK REFERENCE

| Command | What it does |
|---------|-------------|
| `npm run dev` | Start both servers (RECOMMENDED) |
| `npm start` | Start frontend only |
| `cd server && npm start` | Start backend only |
| `./start-dev.sh` | Start both with script |
| `./start-backend-forever.sh` | Keep backend running forever |
| `pm2 status` | Check PM2 processes |
| `pm2 logs portfolio-backend` | View backend logs |
| `pm2 restart portfolio-backend` | Restart backend |
| `pm2 stop portfolio-backend` | Stop backend |

---

## 🌐 ACCESS YOUR PORTFOLIO

Once both servers are running:

- **Frontend (Your Website):** http://localhost:5173
- **Backend API:** http://localhost:3001
- **Dashboard:** http://localhost:5173/dashboard

---

## ⚡ IMPORTANT NOTES

1. **Always keep the terminal running** while developing
2. **Don't close the terminal** where `npm run dev` is running
3. If you close it, just run `npm run dev` again
4. Your projects are safe in `server/database.sqlite`

---

## 🎓 FOR PRODUCTION/DEPLOYMENT

When you deploy to Vercel, Netlify, or a VPS:
- Frontend will be built and served statically
- Backend needs to run on a hosting service (Railway, Render, etc.)
- See `DEPLOYMENT_GUIDE.md` for details

---

## 🆘 STILL HAVING ISSUES?

1. Make sure you're in the project root directory
2. Install dependencies: `npm install && cd server && npm install`
3. Check if ports 3001 and 5173 are free
4. Restart both servers: `npm run dev`

---

**🎉 That's it! Keep both servers running and your projects will always be visible!**
