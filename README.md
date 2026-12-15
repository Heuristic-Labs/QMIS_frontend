# QMIS ERP — Frontend (deploy mirror)

React / Vite web app for Queen Mira International School ERP.

**Source of truth:** [Heuristic-Labs/QMIS_new](https://github.com/Heuristic-Labs/QMIS_new) (monorepo).  
This repository is a **deploy mirror** for DevOps. Day-to-day development stays in `QMIS_new`.

## Stack

- React 19, Vite, Tailwind CSS 4, React Router 7

## Quick start

```bash
npm ci
cp .env.example .env.local   # Windows: copy .env.example .env.local
npm run dev
```

Open http://localhost:5173

## Production build

```bash
npm ci
npm run build
```

Output: `dist/`

## Configuration

| Variable | Default | Purpose |
|---|---|---|
| `VITE_API_BASE_URL` | `http://127.0.0.1:8000/api/v1` | Backend API base URL |
| `VITE_USE_API_AUTH` | `true` | Sign in through the API |

Point `VITE_API_BASE_URL` at the deployed `QMIS_backend` host in staging/production.

## Related repos

| Repo | Role |
|---|---|
| [QMIS_new](https://github.com/Heuristic-Labs/QMIS_new) | Monorepo source of truth |
| [QMIS_backend](https://github.com/Heuristic-Labs/QMIS_backend) | FastAPI deploy mirror |
