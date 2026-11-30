# Django and DRF

Read `settings` and installed apps first. Match the project's patterns. Check the Django version before using newer APIs.

## Rules

- Fat models are fine for invariants, but multi-model workflows go in `services.py`. Views stay thin.
- Always a custom user model at project start (`AbstractUser`), set `AUTH_USER_MODEL` before the first migration.
- Migrations: one logical change each, never edit applied ones, review generated SQL (`sqlmigrate`). Data migrations separate from schema. Safe on big tables: add nullable column, backfill in batches, then constrain.
- Query performance: `select_related` (FK/one-to-one), `prefetch_related` (M2M/reverse), `only`/`defer`, `.exists()`, `.count()`, `bulk_create`/`bulk_update`, `F()` and `Q()`. Check with `django-debug-toolbar` or `assertNumQueries`.
- Indexes and constraints (`UniqueConstraint`, `CheckConstraint`) in `Meta`, not only in validation.
- Transactions: `transaction.atomic()`, `select_for_update()` for contended rows, `transaction.on_commit` for enqueueing tasks.
- Settings split by env or one file driven by env vars. `DEBUG=False`, `ALLOWED_HOSTS`, `SECURE_*`, `CSRF_TRUSTED_ORIGINS` in prod. Run `manage.py check --deploy`.

## DRF

- `ModelSerializer` with explicit `fields` (never `__all__` on public APIs).
- Separate read and write serializers when shapes differ.
- Permissions per view, object-level checks for ownership (IDOR).
- Throttling on auth and public endpoints. Pagination default on.
- Filter with `django-filter`; validate ordering fields.
- Override `get_queryset` to scope by user and add `select_related`.

## Admin

Use it for internal ops: `list_display`, `search_fields`, `list_select_related`, `readonly_fields`. Never expose it publicly without 2FA or IP limits.

## Testing

pytest-django, `factory_boy`, `APIClient`. Test permissions, validation errors, and query counts, not just the happy path.
