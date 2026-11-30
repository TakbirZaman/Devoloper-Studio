# System design

## Process

1. **Requirements.** Users, scale (req/s, data size, growth), latency targets, consistency needs, budget, team size. State assumptions.
2. **Data model.** Entities, relationships, access patterns, which queries are hot. Design tables from the queries.
3. **Interfaces.** REST/GraphQL/gRPC, versioning, pagination, idempotency keys for writes, error shape.
4. **Components.** Start with a modular monolith. Split into services only for a concrete reason: independent scaling, team boundaries, different runtime needs.
5. **Cross cutting.** Auth, caching, queues, search, file storage, observability, deployment, backups.
6. **Failure modes.** What if the DB, cache, queue, or third party is down? Timeouts, retries, circuit breakers, degraded modes.
7. **Evolution.** What changes first at 10x scale?

## Defaults

- Postgres first. Add Redis for cache, rate limit, queues. Add search engine only when Postgres FTS isn't enough.
- Cache with explicit TTL and invalidation story; cache after measuring.
- Sync request path stays short; slow work goes to queues.
- Outbox pattern for reliable events with DB writes.
- Multi tenancy: row level `tenant_id` with enforced scoping, or schema per tenant for strong isolation.

## Deliver

A short doc: context, decision, alternatives considered with trade offs, diagram (Mermaid), risks, rollout plan. Never invent traffic numbers; label them as assumptions.
