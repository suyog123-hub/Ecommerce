# Environment variables

Copy the example files and fill them in. Never commit the resulting `.env`
files — they are ignored by Git.

```bash
cp backend/drf_ecommerce/.env.example backend/drf_ecommerce/.env
cp frontend/.env.example frontend/.env
```

## Backend (`backend/drf_ecommerce/.env`)

| Variable               | Default           | Purpose                                          |
| ---------------------- | ----------------- | ------------------------------------------------ |
| `DJANGO_SECRET_KEY`    | —                 | Signing key. Required — settings fail without it.|
| `DJANGO_DEBUG`         | `True` in dev     | Verbose error pages — never enable in production |
| `DJANGO_ALLOWED_HOSTS` | `localhost,...`   | Comma-separated hostnames accepted by Django     |
| `DB_NAME`              | `Drf_ecommerce`   | PostgreSQL database name                         |
| `DB_USER`              | `postgres`        | PostgreSQL user                                  |
| `DB_PASSWORD`          | —                 | PostgreSQL password                              |
| `DB_HOST`              | `localhost`       | PostgreSQL host                                  |
| `DB_PORT`              | `5432`            | PostgreSQL port                                  |

`settings.dev` supplies local defaults for the database so a fresh checkout
starts without editing settings code. `settings.prod` reads the same variables
from the process environment.

## Frontend (`frontend/.env`)

| Variable       | Default                      | Purpose                                    |
| -------------- | ---------------------------- | ------------------------------------------ |
| `VITE_API_URL` | `http://127.0.0.1:8000/api`  | Base URL of the Django API, with `/api`    |

Vite only exposes variables prefixed with `VITE_` to browser code.
