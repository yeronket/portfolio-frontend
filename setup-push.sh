#!/bin/bash

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║           GitHub Token Setup - One-Time Configuration          ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "This script will configure your git to use your GitHub token."
echo ""
echo "⚠️  IMPORTANT: Before continuing:"
echo ""
echo "1. Go to: https://github.com/settings/tokens"
echo "2. Click 'Generate new token (classic)'"
echo "3. Give it a name: 'portfolio-deploy'"
echo "4. Check: ✅ repo (all repo permissions)"
echo "5. Click 'Generate token'"
echo "6. COPY the token (starts with ghp_)"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
read -p "Do you have your NEW token ready? (yes/no): " ready

if [ "$ready" != "yes" ]; then
    echo ""
    echo "❌ Please create a new token first, then run this script again."
    exit 1
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📝 Enter your GitHub Personal Access Token"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
read -sp "Paste your token here (it won't show): " token
echo ""
echo ""

# Validate token format
if [[ ! $token =~ ^ghp_[a-zA-Z0-9]{36}$ ]]; then
    echo "⚠️  Warning: Token format looks unusual."
    echo "Expected format: ghp_XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
    echo ""
    read -p "Continue anyway? (yes/no): " continue_anyway
    if [ "$continue_anyway" != "yes" ]; then
        echo "❌ Aborted. Please check your token."
        exit 1
    fi
fi

echo "🔧 Configuring git remote with token..."

# Update the remote URL with token
git remote set-url origin "https://${token}@github.com/yeronket/portfolio-frontend.git"

if [ $? -eq 0 ]; then
    echo "✅ Git remote updated successfully!"
    echo ""
    echo "🚀 Now pushing to GitHub..."
    echo ""
    
    git push origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "╔═══════════════════════════════════════════════════════════════╗"
        echo "║                    ✅ SUCCESS! ✅                              ║"
        echo "╚═══════════════════════════════════════════════════════════════╝"
        echo ""
        echo "🎉 Your code is now on GitHub!"
        echo ""
        echo "View it at: https://github.com/yeronket/portfolio-frontend"
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "📋 NEXT STEPS:"
        echo ""
        echo "1. Deploy Frontend on Vercel:"
        echo "   → Go to: https://vercel.com"
        echo "   → Import: portfolio-frontend"
        echo "   → Click Deploy"
        echo ""
        echo "2. Deploy Backend on Render:"
        echo "   → Go to: https://render.com"
        echo "   → New Web Service"
        echo "   → Root Directory: server"
        echo ""
        echo "3. Read DEPLOYMENT_GUIDE.md for detailed instructions"
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
    else
        echo ""
        echo "❌ Push failed. Error above ↑"
        echo ""
        echo "Possible issues:"
        echo "- Token might be invalid or revoked"
        echo "- Token might not have 'repo' permission"
        echo "- Repository might not exist"
        echo ""
        echo "Try creating a NEW token at: https://github.com/settings/tokens"
        echo ""
    fi
else
    echo "❌ Failed to update git remote"
fi
