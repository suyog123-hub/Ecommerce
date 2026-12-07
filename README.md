# Ecommerce

A small full-stack ecommerce demo: a Django REST Framework API in `backend/` and a
React + Vite storefront in `frontend/`.

## Stack

| Layer    | Technology                                                        |
| -------- | ----------------------------------------------------------------- |
| Backend  | Python 3.12, Django 6, Django REST Framework, PostgreSQL, Argon2   |
| Frontend | React 19, React Router 7, Vite 8, Bootstrap Icons, Oxlint, Axios   |

## Repository layout

```
.
├── backend/drf_ecommerce/     # Django project
│   ├── apps/                  # Feature apps (about, home, ...)
│   ├── _common/               # Shared base model, pagination, logging, permissions
│   ├── _validator/            # Reusable file / image / phone validators
│   └── drf_ecommerce/         # Settings (base / dev / prod), URLconf, WSGI/ASGI
└── frontend/                  # React single-page app
    └── src/
        ├── components/        # Header, Footer, Layout
        ├── pages/             # Home, About, placeholders
        └── lib/api.js         # Configured Axios client
```

## Quick start

### Backend

```bash
cd backend/drf_ecommerce
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

cp .env.example .env          # fill in database credentials
python manage.py migrate
python manage.py runserver
```

The dev server starts on <http://127.0.0.1:8000>. It uses
`drf_ecommerce.settings.dev`; the WSGI entry point defaults to
`drf_ecommerce.settings.prod` for deployments.

### Frontend

```bash
cd frontend
npm install
cp .env.example .env          # point VITE_API_URL at the backend
npm run dev
```

Vite serves the app on <http://127.0.0.1:5173>. Backend CORS is pre-configured for
ports `3000` and `5173`.

## Available endpoints

| Endpoint        | Methods           | Description                     |
| --------------- | ----------------- | ------------------------------- |
| `/api/health/`  | GET               | Liveness check                  |
| `/api/about/`   | GET, POST, DELETE | Storefront about record         |
| `/product/`     | —                 | Product routes (not built yet)  |
| `/admin/`       | GET               | Django admin                    |

See [docs/API.md](docs/API.md) for request and response examples.

## Common tasks

```bash
make backend            # run the Django dev server
make migrate            # apply database migrations
make frontend           # run the Vite dev server
make lint               # lint the frontend
```

## Environment variables

Every variable is documented in [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md). Nothing
secret is committed to the repository — `.env` files are ignored.
