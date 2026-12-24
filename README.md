# QMIS ERP â€” Frontend (deploy mirror)

React / Vite web app for Queen Mira International School ERP.

**Source of truth:** [Heuristic-Labs/QMIS_new](https://github.com/Heuristic-Labs/QMIS_new) (monorepo).
This repository is a **deploy mirror** for DevOps. Day-to-day development stays in `QMIS_new`.

## Production build

```bash
npm ci
npm run build
```

Set `VITE_API_BASE_URL` to the deployed API (`QMIS_backend`) host.

Synced from monorepo commit: 4bf9706
