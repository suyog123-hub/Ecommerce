# Backend — Django REST API

Django 6 + Django REST Framework + PostgreSQL.

## Layout

| Path                | Purpose                                                 |
| ------------------- | ------------------------------------------------------- |
| `drf_ecommerce/`    | Project package: settings, root URLconf, WSGI/ASGI      |
| `drf_ecommerce/settings/` | `base.py` (shared), `dev.py` (local), `prod.py` (deploy) |
| `apps/`             | Feature apps (`about`, `home`, …)                       |
| `_common/`          | Shared base model, pagination, response helpers, logging |
| `_validator/`       | Reusable image / document / phone validators            |

## Setup

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

cp .env.example .env    # set database credentials
python manage.py migrate
python manage.py runserver
```

`manage.py` defaults to `drf_ecommerce.settings.dev`. Set
`DJANGO_SETTINGS_MODULE=drf_ecommerce.settings.prod` for production (the WSGI
entry point already does this).

## Environment variables

See [`.env.example`](.env.example) — `DJANGO_SECRET_KEY`, `DJANGO_ALLOWED_HOSTS`,
`DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT`.

## Endpoints

| Endpoint         | Methods           | Description                 |
| ---------------- | ----------------- | --------------------------- |
| `/api/health/`   | GET               | Liveness check              |
| `/api/about/`    | GET, POST, DELETE | Storefront about record     |
| `/admin/`        | GET               | Django admin                |

`GET /api/about/` returns the first `About` row (or `404` when the table is
empty), `POST` creates a new one, and `DELETE` removes all about rows.

## Tests

```bash
python manage.py test
```

## Docker

`Dockerfile` installs `requirements.txt` and runs the dev server on port `8000`
via `manage.py runserver`. For production, run the app behind a WSGI server such
as gunicorn instead.
