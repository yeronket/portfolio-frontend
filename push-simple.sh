#!/bin/bash

echo "═══════════════════════════════════════════════════════"
echo "  Simple GitHub Push - Type Your Token"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "Enter your GitHub token (will be visible):"
read token

echo ""
echo "Configuring git..."
git remote set-url origin "https://${token}@github.com/yeronket/portfolio-frontend.git"

echo ""
echo "Pushing to GitHub..."
git push origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Code pushed to GitHub!"
    echo ""
else
    echo ""
    echo "❌ Failed. Check token and try again."
    echo ""
fi
