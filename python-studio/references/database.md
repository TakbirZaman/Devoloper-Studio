# Database access (SQLAlchemy 2.0, Alembic)

Use 2.0 style only: `select()`, `Mapped[...]`, `mapped_column()`, `session.execute()` / `scalars()`. No legacy `Query`.

## Model

```python
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column, relationship
from sqlalchemy import ForeignKey, String, func
from datetime import datetime

class Base(DeclarativeBase): ...

class User(Base):
    __tablename__ = "users"
    id: Mapped[int] = mapped_column(primary_key=True)
    email: Mapped[str] = mapped_column(String(320), unique=True, index=True)
    created_at: Mapped[datetime] = mapped_column(server_default=func.now())
```

## Rules

- One session per request/unit of work. Commit at the service boundary, not scattered.
- Async: `create_async_engine`, `async_sessionmaker(expire_on_commit=False)`, async driver (`asyncpg`). Never mix sync driver into async paths.
- Relationships: choose loading explicitly (`selectinload` for collections, `joinedload` for single). No implicit lazy loads in async.
- N+1: look at emitted SQL (`echo=True` locally). Fix with eager loading or one query with joins.
- Indexes for every FK and every filter/sort column in hot paths. Check with `EXPLAIN ANALYZE`.
- Constraints in the DB (unique, FK, check, not null). Validation alone is not integrity.
- Use `RETURNING`, bulk inserts (`insert().values([...])`), and `ON CONFLICT` upserts instead of loops.
- Money: `Numeric`, never float. Timestamps: timezone aware, store UTC.
- Pool: set `pool_size`, `max_overflow`, `pool_pre_ping=True`. Match to worker count so total connections stay under the DB limit.

## Alembic

- Autogenerate, then read the migration. Autogenerate misses renames, server defaults, and some constraints.
- Never edit applied migrations. One head only (`alembic heads`).
- Zero downtime pattern: add nullable, deploy, backfill in batches, add constraint, drop old later.
- Run migrations as a deploy step, not at app import time.

## Raw SQL

Only with bound parameters (`text("... :id")`, `{"id": x}`). Never f-strings.
