# API reference

Base URL in development: `http://127.0.0.1:8000`

REST routes are mounted under `/api/`. Django admin and media files are served
from the site root.

## Health

### `GET /api/health/`

Cheap liveness probe used by the frontend on load.

```json
{ "status": "ok" }
```

## About

The same view is mounted twice: `/api/about/` (public API) and `/about/`
(legacy alias). Prefer `/api/about/`.

### `GET /api/about/`

Returns the first `About` record. Returns `404` when the table is empty.

```json
{
  "id": 1,
  "name": "NiceShop",
  "description": "Curated products for everyday living.",
  "image": "http://127.0.0.1:8000/media/about_videos/cover.jpeg",
  "created_at": "2026-01-04T10:15:00+05:45",
  "created_by": null,
  "updated_at": "2026-01-04T10:15:00+05:45",
  "updated_by": null
}
```

```json
{ "error": "About not found." }
```

### `POST /api/about/`

Creates an `About` record. Send `multipart/form-data` because `image` is a file
field.

| Field         | Type   | Required | Notes                           |
| ------------- | ------ | -------- | ------------------------------- |
| `name`        | string | yes      | Must not be empty               |
| `description` | string | yes      | Must not be empty               |
| `image`       | file   | yes      | Validated by `_validator.image` |

```bash
curl -X POST http://127.0.0.1:8000/api/about/ \
  -F 'name=NiceShop' \
  -F 'description=Curated products for everyday living.' \
  -F 'image=@about.jpg'
```

`201 Created` returns the serialized record. `400 Bad Request` returns field
errors:

```json
{ "name": ["This field is required."] }
```

### `DELETE /api/about/`

Deletes every `About` row.

```json
{ "message": "About deleted successfully." }
```

`404 Not Found` when the table is already empty.

## Product

`/product/` is wired in the URLconf but the app has no routes yet, so requests
return `404`.

## Admin

`/admin/` serves the Django admin. Create a login with:

```bash
python manage.py createsuperuser
```

## Errors

Unhandled exceptions are logged and returned as `500` with the exception
message:

```json
{ "error": "..." }
```
