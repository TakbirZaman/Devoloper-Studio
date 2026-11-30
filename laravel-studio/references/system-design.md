# System design

## Process

1. **Requirements.** Users, scale (req/s, data size, growth), latency, consistency, budget, team size. State assumptions.
2. **Data model.** Entities, relationships, hot queries. Design tables from access patterns.
3. **Interfaces.** Web, API (versioned), webhooks, admin. Idempotency for writes with side effects. Consistent error shape.
4. **Boundaries.** Start as a modular monolith. Split to services only for a concrete reason: independent scaling, team ownership, different runtime.
5. **Cross cutting.** Auth, multi tenancy, caching, queues, search, file storage, notifications, observability, backups.
6. **Failure modes.** DB/cache/queue/third party down? Timeouts, retries, circuit breakers, degraded modes, outbox for reliable events.
7. **Evolution.** What breaks first at 10x?

## Laravel specific defaults

- MySQL/Postgres + Redis (cache, sessions, queues, locks). Scout with Meilisearch/Typesense/Algolia when DB search isn't enough.
- Multi tenancy: single DB with `tenant_id` + global scope (simple, test it hard), or `stancl/tenancy` / separate DBs for stronger isolation. Decide early, it's costly to retrofit.
- Modules grouped by domain; communicate through actions and events.
- Payments: Cashier (Stripe/Paddle), webhook handlers idempotent, store provider IDs, never card data.
- Realtime: Reverb (or Pusher) with Echo; broadcast from queued events; authorize channels.
- File storage: S3 compatible disk, signed URLs for private files.
- Audit: model events + `spatie/laravel-activitylog` or similar for sensitive actions.
- Reporting: read replicas or summary tables built by scheduled jobs, not heavy live queries.

## Deliver

A short doc: context, decision, alternatives and trade offs, Mermaid diagram, risks, rollout plan. Label every traffic or cost figure as an assumption. Never invent numbers.
