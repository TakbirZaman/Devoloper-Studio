# FastAPI

Check the installed FastAPI and Pydantic versions first. Use Pydantic v2 APIs (`model_validate`, `model_dump`, `ConfigDict`, `field_validator`).

## Layout

```
app/
  main.py            # app factory, lifespan, router include
  core/              # config.py, security.py, logging.py
  api/v1/            # routers only, thin
  schemas/           # Pydantic request/response models
  services/          # business logic
  repositories/      # DB access
  models/            # SQLAlchemy models
  deps.py            # shared dependencies
tests/
```

## Rules

- Separate schemas: `UserCreate`, `UserRead`, `UserUpdate`. Never return ORM models or password hashes directly. Set `response_model`.
- Dependencies (`Depends`) for DB session, current user, pagination, permissions. One session per request, closed in a `yield` dependency.
- Use `lifespan` for startup/shutdown (clients, pools), not `on_event`.
- `async def` only when the whole path is async (async driver, httpx). Otherwise plain `def`, FastAPI runs it in a threadpool.
- Status codes: 201 create, 204 delete, 409 conflict, 422 validation, 401 vs 403 correctly.
- Raise `HTTPException` only in the API layer. Services raise domain exceptions, a handler maps them.
- Pagination: `limit` (capped) and `offset` or cursor. Return total only when cheap.
- Background work that must not be lost goes to a real queue, not `BackgroundTasks`.
- CORS: explicit origins, never `*` with credentials.
- Version routes under `/api/v1`.

## Skeleton

```python
# app/main.py
from contextlib import asynccontextmanager
from collections.abc import AsyncIterator
from fastapi import FastAPI

@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncIterator[None]:
    # init pools/clients
    yield
    # dispose

def create_app() -> FastAPI:
    app = FastAPI(title="API", lifespan=lifespan)
    app.include_router(users_router, prefix="/api/v1/users", tags=["users"])
    return app

app = create_app()
```

## Testing

`httpx.AsyncClient(transport=ASGITransport(app=app))`, override dependencies with `app.dependency_overrides`, roll back DB per test. See `testing-pytest.md`.

## Common failures

- Event loop blocked: sync call inside `async def` (see `async-concurrency.md`).
- `DetachedInstanceError`/lazy load in async: eager load with `selectinload` or return schemas before the session closes.
- 422 surprises: body vs query param confusion, missing `Annotated[..., Body()]`.
