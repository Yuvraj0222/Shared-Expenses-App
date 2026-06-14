# SplitRight — Shared Expenses App

Built for Aisha, Rohan, Priya, Meera, Dev, and Sam.  
Stack: **React + Vite** (frontend) · **Express + SQLite** (backend) · **JWT auth**

---

## Quick Start (Local — 3 steps)

### Prerequisites
Node.js 18+ and npm.

### Step 1 — Install

```bash
git clone <your-repo-url>
cd shared-expenses-app

cd backend && npm install
cd ../frontend && npm install
```

### Step 2 — Configure backend

```bash
cd backend
cp .env.example .env
# Optionally edit JWT_SECRET in .env
```

### Step 3 — Run (two terminals)

```bash
# Terminal 1
cd backend && npm run dev
# → API at http://localhost:4000

# Terminal 2
cd frontend && npm run dev
# → UI at http://localhost:5173
```

### Step 4 — Seed demo accounts

```bash
cd backend && node src/db/seed.js
```

Creates 6 accounts (password: `password123`) and the "Flat 4B" group with correct membership dates:

| Name  | Email                | Joined      | Left        |
|-------|----------------------|-------------|-------------|
| Aisha | aisha@flat4b.com     | 2026-02-01  | —           |
| Rohan | rohan@flat4b.com     | 2026-02-01  | —           |
| Priya | priya@flat4b.com     | 2026-02-01  | —           |
| Meera | meera@flat4b.com     | 2026-02-01  | 2026-03-31  |
| Dev   | dev@flat4b.com       | 2026-03-08  | 2026-03-14  |
| Sam   | sam@flat4b.com       | 2026-04-15  | —           |

### Step 5 — Import the CSV

Log in → select "Flat 4B" group → **Import CSV** → upload `expenses_export.csv`.  
The importer will detect all 20 anomalies, show you the full report, and surface 3 items needing your approval.

---

## Deploy to the Web (Free)

### Option A: Railway (recommended — persistent SQLite)

1. Push the repo to GitHub.
2. Go to [railway.app](https://railway.app) → **New Project** → **Deploy from GitHub**.
3. Select `backend/` as the root directory.
4. Set environment variables:
   - `JWT_SECRET` = any 40+ char random string
   - `NODE_ENV` = `production`
   - `PORT` = `4000`
5. Railway gives you a URL like `https://splitright-production.up.railway.app`.
6. Deploy `frontend/` to [Vercel](https://vercel.com):
   - Root directory: `frontend/`
   - Build command: `npm run build`
   - Output: `dist/`
   - Set `VITE_API_URL` = your Railway URL

### Option B: Render

**Backend (Web Service):**
- Root: `backend/`
- Build: `npm install`  
- Start: `node src/index.js`
- Env: `JWT_SECRET`, `NODE_ENV=production`

**Frontend (Static Site):**
- Root: `frontend/`
- Build: `npm install && npm run build`
- Publish: `dist/`

### Option C: Single-server production build

```bash
cd frontend && npm run build
# Copies dist/ into place

cd ../backend
NODE_ENV=production node src/index.js
# Serves API + static frontend on port 4000
```

---

## Git Commit Sequence

Run these in order to build a meaningful commit history:

```bash
git init
git add backend/package.json backend/.env.example
git commit -m "feat: init backend — Express + better-sqlite3"

git add backend/src/db/
git commit -m "feat: db schema — users, groups, memberships, expenses, settlements, import tables"

git add backend/src/middleware/ backend/src/routes/auth.js
git commit -m "feat: JWT auth — register, login, /me endpoint"

git add backend/src/routes/groups.js
git commit -m "feat: groups API — CRUD + temporal membership (joined_at/left_at)"

git add backend/src/utils/balances.js backend/src/routes/expenses.js
git commit -m "feat: expenses + balance computation — on-the-fly from expense_splits + settlements"

git add backend/src/utils/csvImporter.js backend/src/routes/import.js
git commit -m "feat: CSV importer — detects 20 anomaly types from real expenses_export.csv"

git add backend/src/db/seed.js
git commit -m "chore: seed script — 6 users, Flat 4B group, correct membership timeline"

git add backend/src/index.js
git commit -m "feat: Express server — CORS, routes, SPA fallback for production"

git add frontend/
git commit -m "feat: React frontend — login, dashboard, group page (expenses/balances/settlements/members tabs)"

git add frontend/src/pages/ImportPage.jsx frontend/src/components/
git commit -m "feat: import UI — drag-drop upload, anomaly log, pending approvals queue"

git add expenses_export.csv
git commit -m "data: add real expenses_export.csv (42 rows, 20 anomalies)"

git add README.md SCOPE.md DECISIONS.md AI_USAGE.md
git commit -m "docs: README, SCOPE anomaly log, DECISIONS log, AI_USAGE"
```

---

## Project Structure

```
shared-expenses-app/
├── backend/
│   ├── src/
│   │   ├── index.js              # Express server entry point
│   │   ├── db/
│   │   │   ├── migrate.js        # Schema: all 8 tables
│   │   │   ├── connection.js     # SQLite singleton
│   │   │   └── seed.js           # Demo users + Flat 4B group
│   │   ├── routes/
│   │   │   ├── auth.js           # POST /register, POST /login, GET /me, GET /users
│   │   │   ├── groups.js         # CRUD groups + membership
│   │   │   ├── expenses.js       # CRUD expenses + balances + settlements
│   │   │   └── import.js         # POST /csv, GET sessions, PATCH approvals
│   │   ├── middleware/
│   │   │   └── auth.js           # JWT verify middleware
│   │   └── utils/
│   │       ├── balances.js       # computeGroupBalances, minimizeTransfers, getBalanceBreakdown
│   │       └── csvImporter.js    # 20-anomaly-type importer for real CSV
│   ├── data/                     # SQLite DB (gitignored)
│   └── .env.example
├── frontend/
│   └── src/
│       ├── pages/                # LoginPage, RegisterPage, DashboardPage, GroupPage, ImportPage
│       ├── components/           # ExpensesTab, BalancesTab, SettlementsTab, MembersTab, modals
│       ├── context/AuthContext.jsx
│       └── utils/api.js          # Axios instance with JWT header injection
├── expenses_export.csv           # Real CSV from assignment (42 rows)
├── README.md
├── SCOPE.md                      # 20 anomalies + full DB schema
├── DECISIONS.md                  # 12 engineering decisions with alternatives
└── AI_USAGE.md                   # AI tool used + 3 bugs caught and fixed
```

---

## AI Tool

**Claude (Anthropic)** — see `AI_USAGE.md` for key prompts and three specific cases where Claude produced wrong code, how it was caught, and what was changed.
