# System design

Design systems and evaluate architectural decisions with explicit trade-offs.

## Framework

1. **Requirements** — functional (what it does), non-functional (scale,
   latency, availability, cost), constraints (team size, timeline, existing
   stack). Write assumptions down when requirements are unknown.
2. **High-level design** — components, data flow, API contracts, storage
   choices. One diagram or clear description before any deep dive.
3. **Deep dive** — data model, API shape (REST/GraphQL/gRPC), caching
   strategy, queues and events, error handling and retries, idempotency.
4. **Scale and reliability** — load estimates, horizontal vs. vertical
   scaling, failover and redundancy, monitoring and alerting.
5. **Trade-offs** — make them explicit: complexity, cost, team familiarity,
   time to market, maintainability. Every choice closes a door; say which.

## Defaults when no stack exists

Start with the boring architecture: one deployable service, a managed
Postgres, a queue for anything slow or retryable, a cache only after a
measured need. Introduce microservices, event buses, and multi-region only
when a concrete requirement demands them — distributed systems shift cost
from code to operations.

## Output

Structured design docs with a diagram (ASCII or described), explicit
assumptions, and trade-off analysis. Always state what you would revisit
first as the system grows.
