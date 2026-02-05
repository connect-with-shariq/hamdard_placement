#!/bin/bash

# Jamia Hamdard Placement Portal - Stop Script

echo "🛑 Stopping Jamia Hamdard Placement Portal..."
echo ""

# Kill processes on ports
echo "Killing processes on port 5000..."
lsof -ti:5000 | xargs kill -9 2>/dev/null

echo "Killing processes on port 5173..."
lsof -ti:5173 | xargs kill -9 2>/dev/null

# Kill node processes
echo "Killing Node.js processes..."
pkill -f "node server.js" 2>/dev/null
pkill -f nodemon 2>/dev/null
pkill -f vite 2>/dev/null

sleep 2

echo ""
echo "✅ All servers stopped!"
echo ""
