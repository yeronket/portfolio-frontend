#!/bin/bash
# Helper script to push to GitHub

echo "🚀 Pushing to GitHub..."
echo ""
echo "When prompted:"
echo "  Username: yeronket"
echo "  Password: [PASTE YOUR NEW TOKEN]"
echo ""
echo "Press Enter to continue..."
read

GIT_ASKPASS=true git push origin main
