#!/bin/bash

# Install PM2 globally if not installed
if ! command -v pm2 &> /dev/null
then
    echo "📦 Installing PM2 (process manager)..."
    npm install -g pm2
fi

# Navigate to server directory
cd server

# Stop any existing pm2 processes
pm2 delete portfolio-backend 2>/dev/null

# Start backend with PM2
echo "🚀 Starting backend server with PM2..."
pm2 start index.js --name portfolio-backend

# Save PM2 configuration
pm2 save

# Show status
pm2 status

echo ""
echo "✅ Backend server is now running permanently on port 3001"
echo "📊 View logs: pm2 logs portfolio-backend"
echo "🔄 Restart: pm2 restart portfolio-backend"
echo "🛑 Stop: pm2 stop portfolio-backend"
echo ""
echo "Now start your frontend with: npm run dev"
