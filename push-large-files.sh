#!/bin/bash

echo "╔═══════════════════════════════════════════════════════╗"
echo "║     Push Large Files - Optimized for Slow Internet    ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""
echo "This script optimizes git for slow connections."
echo ""

# Get token
echo "Enter your GitHub token:"
read token

echo ""
echo "🔧 Optimizing git settings for slow connection..."

# Increase git buffer and timeout
git config http.postBuffer 524288000
git config http.lowSpeedLimit 0
git config http.lowSpeedTime 999999

# Configure remote
git remote set-url origin "https://${token}@github.com/yeronket/portfolio-frontend.git"

echo ""
echo "🚀 Pushing to GitHub (this may take a while)..."
echo ""

# Try pushing with increased timeout
GIT_CURL_VERBOSE=1 git push origin main --force --verbose

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Code pushed to GitHub!"
    echo ""
else
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Still having issues? Try these alternatives:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Option 1: Split into smaller commits"
    echo "  Run: ./push-in-parts.sh"
    echo ""
    echo "Option 2: Use GitHub Desktop"
    echo "  Download: https://desktop.github.com/"
    echo ""
    echo "Option 3: Try when internet is faster/more stable"
    echo ""
    echo "Option 4: Deploy without pushing"
    echo "  - Deploy directly from local files"
    echo "  - Use Vercel CLI or Render CLI"
    echo ""
fi
