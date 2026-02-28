#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "=============================="
echo "  TaskTracker — Production"
echo "=============================="

# Install backend dependencies
echo ""
echo "[1/4] Installing backend dependencies..."
(cd backend && npm install --omit=dev 2>&1 | tail -3)

# Install frontend dependencies
echo ""
echo "[2/4] Installing frontend dependencies..."
(cd frontend && npm install 2>&1 | tail -3)

# Build frontend
echo ""
echo "[3/4] Building frontend..."
(cd frontend && npm run build)

# Build backend
echo ""
echo "[4/4] Building backend..."
(cd backend && npm run build)

# Start
echo ""
echo "=============================="
echo "  Starting server on port ${PORT:-3001}..."
echo "  Access at: http://$(hostname -I | awk '{print $1}'):${PORT:-3001}"
echo "=============================="
echo ""

exec node backend/dist/index.js
