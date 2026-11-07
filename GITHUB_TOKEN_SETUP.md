# 🔑 GitHub Token Setup Guide

## Why Do You Need This?

GitHub limits unauthenticated API requests to **60 per hour**. With a token, you get **5,000 requests per hour**!

---

## 📝 Step-by-Step Instructions

### Step 1: Create GitHub Personal Access Token

1. **Login to GitHub**

2. **Go to Settings**
   - Click your profile picture (top right)
   - Click "Settings"

3. **Navigate to Developer Settings**
   - Scroll down to "Developer settings" (bottom of left sidebar)
   - Click "Personal access tokens"
   - Click "Tokens (classic)"

4. **Generate New Token**
   - Click "Generate new token" button
   - Click "Generate new token (classic)"

5. **Configure Token**
   ```
   Note: Portfolio Import Token
   Expiration: 90 days (or No expiration)
   
   Select scopes:
   ☑ public_repo (Access public repositories)
   ☑ read:user (Read user profile data)
   ```

6. **Generate & Copy**
   - Click "Generate token" at bottom
   - **COPY THE TOKEN NOW** (you won't see it again!)
   - It looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

---

### Step 2: Add Token to .env File

1. **Open the file:**
   ```
   /home/gold/Desktop/portfolio/server/.env
   ```

2. **Find this line:**
   ```
   GITHUB_TOKEN=
   ```

3. **Paste your token:**
   ```
   GITHUB_TOKEN=ghp_your_token_here
   ```

4. **Save the file**

---

### Step 3: Restart Backend Server

Since you're using terminal:

```bash
# Stop the current server (Ctrl+C in the terminal where it's running)
# Then start it again:
cd /home/gold/Desktop/portfolio/server
npm start
```

Or if using Kiro's process manager, the server will auto-reload.

---

## ✅ Test It Works

1. Go to: `http://localhost:5174/dashboard`
2. Click "Projects" tab
3. Enter your GitHub username
4. Click "Fetch Repos"
5. Should work now! ✅

---

## 🔒 Security Notes

**IMPORTANT:**

1. ✅ **DO add** `.env` to `.gitignore` (already done)
2. ❌ **DON'T commit** `.env` to git
3. ❌ **DON'T share** your token publicly
4. ✅ **DO revoke** token if compromised

---

## 🆘 Troubleshooting

### Still getting rate limit error?

1. **Check token is saved correctly**
   ```bash
   cat server/.env | grep GITHUB_TOKEN
   ```
   Should show: `GITHUB_TOKEN=ghp_...`

2. **Restart backend server**
   - Stop and start again
   - Token needs server restart to load

3. **Check token has correct permissions**
   - Go to GitHub → Settings → Developer settings
   - Find your token
   - Should have `public_repo` scope

### Token not working?

1. **Verify token is valid**
   - Test with curl:
   ```bash
   curl -H "Authorization: token YOUR_TOKEN" https://api.github.com/user
   ```

2. **Create a new token**
   - Revoke old one
   - Generate new one with same permissions

---

## 💡 Alternative: Wait for Rate Limit Reset

If you don't want to add a token:

- Rate limit resets every hour
- Check reset time in error message
- Wait and try again
- Or use the 4 sample projects already in database!

---

## 📚 More Info

- [GitHub Personal Access Tokens Guide](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token)
- [GitHub API Rate Limiting](https://docs.github.com/en/rest/overview/resources-in-the-rest-api#rate-limiting)

---

**Once token is added, you can import unlimited repositories!** 🚀
