#!/bin/bash

# Jamia Hamdard Placement Portal - Start Script

echo "🚀 Starting Jamia Hamdard Placement Portal..."
echo ""

# Kill any existing processes on ports 5000 and 5173
echo "🧹 Cleaning up old processes..."
lsof -ti:5000 | xargs kill -9 2>/dev/null
lsof -ti:5173 | xargs kill -9 2>/dev/null
pkill -f "node server.js" 2>/dev/null
pkill -f nodemon 2>/dev/null
sleep 2

echo "✅ Cleanup complete!"
echo ""

# Check if .env files exist
if [ ! -f "backend/.env" ]; then
    echo "❌ Error: backend/.env not found!"
    echo "Please create backend/.env from backend/.env.example"
    exit 1
fi

if [ ! -f "frontend/.env" ]; then
    echo "❌ Error: frontend/.env not found!"
    echo "Please create frontend/.env from frontend/.env.example"
    exit 1
fi

# Start backend in background
echo "🔧 Starting Backend Server..."
cd backend
npm run dev > ../backend.log 2>&1 &
BACKEND_PID=$!
cd ..

sleep 3

# Check if backend started successfully
if ps -p $BACKEND_PID > /dev/null; then
    echo "✅ Backend started successfully on http://localhost:5000"
else
    echo "❌ Backend failed to start. Check backend.log for errors."
    exit 1
fi

# Start frontend in background
echo "🎨 Starting Frontend Server..."
cd frontend
npm run dev > ../frontend.log 2>&1 &
FRONTEND_PID=$!
cd ..

sleep 3

# Check if frontend started successfully
if ps -p $FRONTEND_PID > /dev/null; then
    echo "✅ Frontend started successfully on http://localhost:5173"
else
    echo "❌ Frontend failed to start. Check frontend.log for errors."
    exit 1
fi

echo ""
echo "🎉 All servers are running!"
echo ""
echo "📊 Backend:  http://localhost:5000"
echo "🌐 Frontend: http://localhost:5173"
echo ""
echo "📝 Logs:"
echo "   Backend:  tail -f backend.log"
echo "   Frontend: tail -f frontend.log"
echo ""
echo "🛑 To stop servers:"
echo "   ./stop.sh"
echo ""
