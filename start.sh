#!/usr/bin/env bash
# start.sh — installs dependencies, seeds the DB, starts both servers
set -e
cd "$(dirname "$0")"

echo "=== SplitRight Setup ==="

echo "→ Installing backend dependencies..."
cd backend
npm install --silent
if [ ! -f .env ]; then cp .env.example .env; fi

echo "→ Seeding database (users + Flat 4B group)..."
node src/db/seed.js

echo "→ Installing frontend dependencies..."
cd ../frontend
npm install --silent
cd ..

echo ""
echo "✓ Setup complete!"
echo ""
echo "To run the app, open TWO terminals:"
echo ""
echo "  Terminal 1 (API):      cd backend && npm run dev"
echo "  Terminal 2 (Frontend): cd frontend && npm run dev"
echo ""
echo "Then open: http://localhost:5173"
echo ""
echo "Demo accounts (password: password123):"
echo "  aisha@flat4b.com  rohan@flat4b.com  priya@flat4b.com"
echo "  meera@flat4b.com  dev@flat4b.com    sam@flat4b.com"
echo ""
echo "Import the CSV: Log in → Flat 4B → Import CSV → upload expenses_export.csv"
