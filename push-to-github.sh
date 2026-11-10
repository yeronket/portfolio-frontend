#!/bin/bash

# Push to GitHub Script
# Automates the process of adding, committing, and pushing changes

echo "🚀 Portfolio GitHub Push Script"
echo "================================"
echo ""

# Check if we're in a git repository
if [ ! -d .git ]; then
    echo "❌ Error: Not a git repository"
    echo "Run: git init"
    exit 1
fi

# Check git status
echo "📊 Checking git status..."
git status

echo ""
echo "─────────────────────────────────────"
echo ""

# Ask for confirmation
read -p "Do you want to add all changes? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Cancelled"
    exit 1
fi

# Add files
echo ""
echo "📦 Adding files to git..."

# Add specific important files
git add README.md 2>/dev/null
git add package.json 2>/dev/null
git add vite.config.js 2>/dev/null
git add tailwind.config.js 2>/dev/null
git add postcss.config.js 2>/dev/null
git add index.html 2>/dev/null
git add .gitignore 2>/dev/null

# Add documentation
git add *.md 2>/dev/null

# Add scripts
git add *.sh 2>/dev/null

# Add source directories
git add src/ 2>/dev/null
git add public/ 2>/dev/null

# Add server files (but not database or .env)
git add server/package.json 2>/dev/null
git add server/*.js 2>/dev/null
git add server/.env.example 2>/dev/null

echo "✅ Files added"

# Show what will be committed
echo ""
echo "📋 Files to be committed:"
git status --short

echo ""
echo "─────────────────────────────────────"
echo ""

# Ask for commit message
read -p "Enter commit message (or press Enter for default): " COMMIT_MSG

if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="Update portfolio: improvements and bug fixes"
fi

# Commit
echo ""
echo "💾 Committing changes..."
git commit -m "$COMMIT_MSG"

if [ $? -ne 0 ]; then
    echo "❌ Commit failed"
    exit 1
fi

echo "✅ Committed successfully"

# Check remote
echo ""
echo "🔍 Checking remote repository..."
REMOTE=$(git remote get-url origin 2>/dev/null)

if [ -z "$REMOTE" ]; then
    echo "❌ No remote repository configured"
    echo ""
    echo "To add a remote:"
    echo "git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
    exit 1
fi

echo "📍 Remote: $REMOTE"

# Ask to push
echo ""
read -p "Push to GitHub? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Push cancelled"
    echo "💡 To push later: git push origin main"
    exit 0
fi

# Get current branch
BRANCH=$(git branch --show-current)

if [ -z "$BRANCH" ]; then
    BRANCH="main"
fi

echo ""
echo "🚀 Pushing to GitHub (branch: $BRANCH)..."
git push origin $BRANCH

if [ $? -ne 0 ]; then
    echo ""
    echo "⚠️  Push failed. Trying with force..."
    read -p "Force push? This will overwrite remote. (y/n): " -n 1 -r
    echo ""
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git push -f origin $BRANCH
        
        if [ $? -ne 0 ]; then
            echo "❌ Force push failed"
            exit 1
        fi
    else
        echo "❌ Push cancelled"
        exit 1
    fi
fi

echo ""
echo "✅ Successfully pushed to GitHub!"
echo ""
echo "─────────────────────────────────────"
echo ""
echo "🎉 Next Steps:"
echo ""
echo "1. View your repo: https://github.com/yeronket/portfolio-frontend"
echo ""
echo "2. Deploy Frontend (Vercel):"
echo "   → Go to: https://vercel.com"
echo "   → Import your GitHub repo"
echo "   → Deploy!"
echo ""
echo "3. Deploy Backend (Railway):"
echo "   → Go to: https://railway.app"
echo "   → Import your GitHub repo"
echo "   → Set root directory: server"
echo "   → Deploy!"
echo ""
echo "📖 Read PUSH_AND_DEPLOY_GUIDE.md for detailed instructions"
echo ""
