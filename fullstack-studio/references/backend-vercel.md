# Backend architecture on Vercel

Choose the right Vercel product for each backend need before writing code.

## Product map

| Need | Product |
|---|---|
| HTTP endpoints, APIs, webhooks | Functions (with Fluid Compute) |
| Long-running or compute-heavy requests | Functions with raised memory/maxDuration |
| Background work after a response | `waitUntil` or Next.js `after()` |
| Job queues with retries | Queues |
| Durable multi-step workflows (sleeps, human-in-the-loop) | Workflow |
| Always-on processes (WebSocket servers,cron alternatives) | usually not Functions — see below |
| File storage | Blob |
| Static/global key-value | Global Config (formerly Edge Config) |
| Postgres / Redis / full databases | Marketplace storage (Neon, Upstash, Supabase, Prisma Postgres) |

## Databases and data stores

Prefer managed Postgres (Neon via the marketplace, or Supabase when auth/
storage/RLS are also needed) and managed Redis (Upstash) over rolling your
own. Serverless databases must tolerate many short-lived connections — use
the HTTP-based driver or a pooled connection string; direct TCP pools get
exhausted by serverless scale-out.

## Backend frameworks

Next.js route handlers cover most needs. For a standalone API, any
Node-compatible framework (Hono, Express, Fastify) or Python (FastAPI,
Flask) deploys as functions. Match the framework to the team, not to fashion.

## Work sequence

1. Classify each requirement into the map above — endpoints, background
   work, queues, workflow, storage.
2. Design the data model against the chosen store first.
3. Build endpoints with validation (Zod) at the boundary and a service layer
   between handler and data access.
4. Prove it: deploy a preview, hit the real endpoints, check logs.
