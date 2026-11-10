#!/bin/bash

echo "🔍 Checking Portfolio Servers..."
echo ""

# Check backend
if lsof -ti:3001 > /dev/null 2>&1; then
    echo "✅ Backend is running on port 3001"
    echo "   Testing API..."
    PROJECTS=$(curl -s http://localhost:3001/api/projects | python3 -c "import sys, json; print(len(json.load(sys.stdin)))" 2>/dev/null)
    if [ ! -z "$PROJECTS" ]; then
        echo "   ✅ API working! Found $PROJECTS projects"
    else
        echo "   ⚠️  API not responding"
    fi
else
    echo "❌ Backend is NOT running on port 3001"
    echo "   Run: cd server && npm start"
fi

echo ""

# Check frontend
if lsof -ti:5173 > /dev/null 2>&1; then
    echo "✅ Frontend is running on port 5173"
    echo "   Open: http://localhost:5173"
else
    echo "❌ Frontend is NOT running on port 5173"
    echo "   Run: npm run dev:frontend or npm start"
fi

echo ""

# Check database
if [ -f "server/database.sqlite" ]; then
    SIZE=$(ls -lh server/database.sqlite | awk '{print $5}')
    echo "✅ Database exists (Size: $SIZE)"
else
    echo "❌ Database file not found!"
fi

echo ""
echo "💡 Quick start: npm run dev (starts both servers)"
