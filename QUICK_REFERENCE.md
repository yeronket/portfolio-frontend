# 🚀 Portfolio Quick Reference Card

## ⚡ Most Important Commands

```bash
# Start everything (USE THIS!)
npm run dev

# Check status
./portfolio.sh status

# Stop everything
./portfolio.sh stop
```

## 🌐 URLs

- **Your Portfolio:** http://localhost:5173
- **Dashboard:** http://localhost:5173/dashboard
- **API:** http://localhost:3001/api/projects

## 📋 Command Cheat Sheet

| Command | What It Does |
|---------|-------------|
| `npm run dev` | ⭐ Start both servers (RECOMMENDED) |
| `./portfolio.sh status` | Check if servers are running |
| `./portfolio.sh start` | Start servers (alternative) |
| `./portfolio.sh stop` | Stop all servers |
| `./portfolio.sh restart` | Restart everything |
| `./check-servers.sh` | Quick status check |
| `npm start` | Start frontend only (⚠️ not enough!) |
| `cd server && npm start` | Start backend only |

## 🐛 Quick Fixes

### Projects not showing?
```bash
./portfolio.sh status
npm run dev
```

### Port already in use?
```bash
lsof -ti:3001 | xargs kill -9
lsof -ti:5173 | xargs kill -9
npm run dev
```

### Check if API works?
```bash
curl http://localhost:3001/api/projects
```

## ⚠️ Remember

✅ **DO:** Keep terminal open while working
✅ **DO:** Use `npm run dev`
✅ **DO:** Check status if projects disappear

❌ **DON'T:** Close the terminal
❌ **DON'T:** Run only `npm start`
❌ **DON'T:** Stop the backend

## 📁 Important Files

- `HOW_TO_START.md` - Detailed guide
- `ISSUE_SOLVED.md` - What was fixed
- `PROJECTS_PERSISTENCE_FIX.md` - Technical details
- `portfolio.sh` - Management tool
- `server/database.sqlite` - Your projects database

## 📊 Current Status

✅ 8 projects in database
✅ Backend ready on port 3001
✅ Frontend ready on port 5173
✅ All systems operational

## 🎯 One-Liner Solution

```bash
npm run dev
```

**That's all you need!** Keep it running, and your projects stay visible. 🎉
