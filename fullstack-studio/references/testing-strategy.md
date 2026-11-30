# Testing strategy

Design a test plan that balances coverage, speed, and maintenance cost. Tests
exist to make refactoring safe, not to hit a coverage number.

## The pyramid

Many fast unit tests at the base; fewer integration tests in the middle; a
small number of end-to-end tests at the top. Push tests as low as the logic
allows — the lower a test lives, the cheaper it runs and the faster it fails.

## Strategy by component type

- **API endpoints** — unit tests for business logic, integration tests for
  the HTTP layer (real framework, real database where affordable), contract
  tests where consumers depend on the schema.
- **Data pipelines** — input validation, transformation correctness,
  idempotency (running twice does not double-apply).
- **Frontend** — component tests for rendering and interaction, visual
  regression for look, accessibility checks, one e2e path per critical flow
  (signup, login, checkout).
- **Infrastructure** — smoke tests after deploy, load tests for known traffic
  events, chaos tests only with solid monitoring in place.

## What to cover

Prioritize: business-critical paths, error handling, security boundaries,
edge cases, data integrity, and anything that has broken before.

Skip: trivial getters and setters, framework internals, generated code,
one-off scripts.

## Output

A test plan stating: what to test, the test type for each area, coverage
targets, and example test cases. When reviewing an existing suite, name the
gaps and the highest-value tests to add next.
