#!/bin/bash

echo "╔═══════════════════════════════════════════════════════╗"
echo "║       GitHub Push Helper - Portfolio Project          ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""
echo "📝 INSTRUCTIONS:"
echo ""
echo "1. Make sure you have created a NEW GitHub token"
echo "   (Go to: https://github.com/settings/tokens)"
echo ""
echo "2. When prompted, enter your GitHub username: yeronket"
echo ""
echo "3. When prompted for password, PASTE YOUR NEW TOKEN"
echo "   (The token won't show on screen - that's normal)"
echo ""
echo "Ready? Press Enter to continue..."
read

echo ""
echo "🔧 Setting up git credentials..."
git config --global credential.helper store

echo ""
echo "🚀 Pushing to GitHub..."
echo ""
git push origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Your code is now on GitHub!"
    echo ""
    echo "Next steps:"
    echo "1. Deploy frontend on Vercel: https://vercel.com"
    echo "2. Deploy backend on Render: https://render.com"
    echo ""
else
    echo ""
    echo "❌ Push failed. Check the error above."
    echo ""
    echo "Common issues:"
    echo "- Wrong token (make sure you created a NEW one)"
    echo "- Token doesn't have 'repo' permission"
    echo "- Token has been revoked"
    echo ""
    echo "Fix: Create a new token at https://github.com/settings/tokens"
    echo ""
fi
