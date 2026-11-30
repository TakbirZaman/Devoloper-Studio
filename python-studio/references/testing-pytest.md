# Testing with pytest

## What to test

Behavior at boundaries: API contracts, services with branching logic, permissions, validation errors, money/date math, and bug regressions. Skip testing the framework or trivial getters.

Pyramid: many fast unit tests, fewer integration tests (real DB), a handful of end to end flows.

## Structure

```
tests/
  conftest.py       # fixtures: app, client, db session, factories
  unit/
  integration/
  e2e/
```

## Patterns

- Name tests by behavior: `test_create_user_rejects_duplicate_email`.
- Arrange, act, assert. One reason to fail per test.
- `@pytest.mark.parametrize` for input matrices.
- Fixtures over setup methods; scope them deliberately (`function` default, `session` for expensive and read only).
- DB: real Postgres in CI (testcontainers or service container), transaction rollback per test. SQLite is not Postgres.
- HTTP: `httpx.AsyncClient` against the ASGI app, or Django `APIClient`. Mock outbound calls with `respx` or `responses`.
- Time: `freezegun` or `time-machine`. Randomness: seed it.
- Mock at the boundary you own, not deep internals. Prefer fakes over heavy `Mock` chains.
- Factories (`factory_boy`, `polyfactory`) instead of hand-built dicts.
- Async tests: `pytest-asyncio` or `anyio`; set mode once in config.

## Coverage

Use it to find untested branches, not as a target to game. Fail CI on a floor, review the diff coverage.

## Bug fix rule

Write the failing test first, then fix. The test stays.
