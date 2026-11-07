# 🔐 GitHub Authentication & Push Guide

## Issue: Authentication Failed

You need to set up GitHub authentication to push code.

---

## ✅ Solution: Use GitHub Personal Access Token

### Step 1: Create a GitHub Personal Access Token

1. **Go to GitHub Settings:**
   - Visit: https://github.com/settings/tokens
   - Or: Click your profile (top-right) → Settings → Developer settings → Personal access tokens → Tokens (classic)

2. **Generate New Token:**
   - Click "Generate new token" → "Generate new token (classic)"

3. **Configure Token:**
   ```
   Note: "Portfolio Deployment"
   Expiration: 90 days (or custom)
   
   Select scopes:
   ✅ repo (Full control of private repositories)
      ✅ repo:status
      ✅ repo_deployment
      ✅ public_repo
      ✅ repo:invite
   ✅ workflow (if you use GitHub Actions)
   ```

4. **Generate Token:**
   - Click "Generate token" at the bottom
   - **⚠️ COPY THE TOKEN IMMEDIATELY** (you won't see it again!)
   - It looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxx`

---

### Step 2: Configure Git to Use Token

**Option A: Store Credentials (Easier)**

```bash
# Configure Git to use credential helper
git config --global credential.helper store

# Now push (it will ask for credentials once)
git push origin main

# When prompted:
# Username: yeronket
# Password: [paste your token here - ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxx]
```

**Option B: Update Remote URL with Token**

```bash
# Update remote URL to include token
git remote set-url origin https://YOUR_TOKEN@github.com/yeronket/portfolio-frontend.git

# Replace YOUR_TOKEN with your actual token
# Example:
git remote set-url origin https://ghp_abc123xyz456@github.com/yeronket/portfolio-frontend.git

# Now push
git push origin main
```

**Option C: Use SSH (Most Secure - Recommended)**

```bash
# 1. Generate SSH key
ssh-keygen -t ed25519 -C "workuteshome01@gmail.com"
# Press Enter for all prompts (use default location)

# 2. Copy the public key
cat ~/.ssh/id_ed25519.pub
# Copy the entire output

# 3. Add SSH key to GitHub:
# - Go to: https://github.com/settings/ssh/new
# - Title: "Portfolio Laptop"
# - Key: [paste the copied public key]
# - Click "Add SSH key"

# 4. Change remote URL to SSH
git remote set-url origin git@github.com:yeronket/portfolio-frontend.git

# 5. Test connection
ssh -T git@github.com
# Should say: "Hi yeronket! You've successfully authenticated..."

# 6. Now push
git push origin main
```

---

## 🚀 Quick Command Reference

After setting up authentication:

```bash
# Check your changes
git status

# Add all changes
git add .

# Commit with message
git commit -m "your message here"

# Push to GitHub
git push origin main

# Pull latest changes
git pull origin main

# View commit history
git log --oneline

# Check remote URL
git remote -v
```

---

## 📝 Common Git Commands for Daily Use

### Making Changes
```bash
# Stage specific files
git add src/components/Contact.jsx

# Stage all changes
git add .

# Commit
git commit -m "fix: contact form validation"

# Stage and commit in one step
git commit -am "update: improve translations"
```

### Viewing Status
```bash
# See what changed
git status

# See commit history
git log

# See changes in files
git diff
```

### Undoing Changes
```bash
# Undo changes in a file (before staging)
git restore filename.js

# Unstage a file
git restore --staged filename.js

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1
```

### Branches
```bash
# Create new branch
git branch feature-name

# Switch to branch
git checkout feature-name

# Create and switch to new branch
git checkout -b feature-name

# List all branches
git branch -a

# Delete branch
git branch -d feature-name
```

---

## 🆘 Troubleshooting

### Issue: "Authentication failed"
- Create a new Personal Access Token
- Make sure you copied it correctly (no extra spaces)
- Check token hasn't expired

### Issue: "Permission denied (publickey)"
- Your SSH key isn't set up
- Use the Personal Access Token method instead
- Or follow SSH setup steps above

### Issue: "Failed to push some refs"
- Pull first: `git pull origin main`
- Then push: `git push origin main`
- Or force push (⚠️ careful): `git push origin main --force`

### Issue: "Remote rejected"
- Check you have write access to the repository
- Make sure you're pushing to the correct repository

---

## 🎯 Recommended: SSH Setup (One-Time)

SSH is the most secure and convenient method:

```bash
# 1. Generate key
ssh-keygen -t ed25519 -C "workuteshome01@gmail.com"

# 2. Start SSH agent
eval "$(ssh-agent -s)"

# 3. Add key
ssh-add ~/.ssh/id_ed25519

# 4. Copy public key
cat ~/.ssh/id_ed25519.pub

# 5. Add to GitHub (paste in https://github.com/settings/ssh/new)

# 6. Test
ssh -T git@github.com

# 7. Update remote
git remote set-url origin git@github.com:yeronket/portfolio-frontend.git

# 8. Push!
git push origin main
```

---

## ✅ After Setup, Regular Workflow

```bash
# 1. Make changes to your code
# 2. Stage changes
git add .

# 3. Commit
git commit -m "descriptive message"

# 4. Push
git push origin main

# Done! Your changes are on GitHub 🎉
```

---

**Need Help?** Just run these commands in order and paste the output.
