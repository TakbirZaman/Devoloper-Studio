# GraphQL

Use only when clients genuinely need flexible queries across a graph. Otherwise REST is simpler.

## Stack

- FastAPI/ASGI: **Strawberry** (typed, dataclass style) or Ariadne (schema first).
- Django: Strawberry Django or Graphene-Django.

## Rules

- **DataLoaders for every relation.** Without them GraphQL is an N+1 machine. One loader per (entity, key), request scoped.
- **Authorization per field/resolver**, not just at the endpoint. Scope data by the current user in resolvers and loaders.
- **Limit cost:** query depth limit, complexity/cost limit, max page size, timeouts, persisted queries for public clients.
- **Introspection and GraphiQL** off or gated in production.
- **Errors:** typed error unions or a consistent `errors` shape; never leak internals.
- **Pagination:** Relay style cursor connections for lists.
- **Mutations:** input types, return the changed object plus user errors. Idempotency keys for side effects.
- **Schema evolution:** add fields, deprecate (`deprecation_reason`), don't remove without a window.
- **Subscriptions:** only with a real pubsub (Redis) and auth on connect.
- **Testing:** execute queries directly against the schema in tests, assert query count to catch N+1.

## Strawberry sketch

```python
import strawberry

@strawberry.type
class User:
    id: strawberry.ID
    name: str

@strawberry.type
class Query:
    @strawberry.field
    async def me(self, info: strawberry.Info) -> User | None:
        return info.context.user
```
