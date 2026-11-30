# Vercel storage

Choose and wire storage: Blob, Global Config, and marketplace databases.

## Provider choice for bootstrap

Need a database right now? Managed Postgres from the marketplace (Neon) is
the fastest path. Need auth/storage/RLS too? Supabase. The choice is
reversible at the schema layer — keep DB access behind a service module.

## Active first-party storage

### Vercel Blob — file storage

For user uploads, generated assets, and static-ish files:

- Upload from the server with a client token; never ship a write token to
  the browser.
- Generate short-lived upload URLs for direct client uploads.
- Files are public-by-URL when configured so — treat private files with
  signed/expiring URLs.

### Global Config (formerly Edge Config)

A globally replicated, read-optimized key-value store read at the edge with
near-zero latency:

- Feature flags, kill switches, small config — ideal.
- Writes are infrequent by design; don't use it as a database.
- Read via the SDK at the edge; fall back to defaults if unreadable so an
  outage can't take the app down.

## Marketplace storage (partner-provided)

> **Important:** `@vercel/postgres` and `@vercel/kv` are sunset. Use the
> marketplace equivalents below.

### Neon Postgres (replaces @vercel/postgres)

- Provision from the marketplace; `DATABASE_URL` (and pooled URL) is
  injected automatically.
- Serverless-friendly: use the HTTP/websocket driver or the **pooled**
  connection string in serverless functions; direct connections exhaust
  limits under scale-out.
- For scripts that read `.env` files, source env vars first, or use
  `dotenv-cli` (recommended) rather than hand-parsing.

### Upstash Redis (replaces @vercel/kv)

- Provision from the marketplace; `UPSTASH_REDIS_REST_URL` and token are
  injected.
- Use the REST-based client in serverless — no TCP connection pooling
  needed.
- Good for caching, rate limiting, simple queues; not a primary database.

### Supabase (marketplace native)

Postgres + Auth + Storage + RLS. Provisioned via marketplace, env vars
injected. RLS on every table, policies in the same migration; never ship
`service_role` keys to the client.

### Prisma Postgres (marketplace native)

Managed Postgres wired for Prisma ORM with built-in connection management.
Pick when the project is Prisma-first.

### MongoDB Atlas / Convex / Turso

Also available via marketplace. Convex for reactive realtime data; Turso
(libSQL) for edge-read-heavy workloads; Atlas for existing MongoDB
investments. All inject their connection env vars on provision.

## Storage decision matrix

| Need | Pick |
|---|---|
| Relational data, SQL | Neon or Supabase or Prisma Postgres |
| Auth + files + RLS alongside DB | Supabase |
| Cache / rate limit / counters | Upstash Redis |
| User file uploads | Vercel Blob |
| Global flags/config | Global Config |
| Document/NoSQL | MongoDB Atlas |
| Reactive realtime sync | Convex |
| Edge-heavy reads, SQLite-style | Turso |

## Migration guide

**From `@vercel/postgres` → Neon:** provision Neon in the marketplace
(same `DATABASE_URL` shape), swap the driver package to Neon's serverless
driver, keep schema/queries unchanged, deploy and smoke-test.

**From `@vercel/kv` → Upstash Redis:** provision Upstash, swap the client
package to the Upstash REST client; the command surface
(`get`/`set`/`incr`...) maps nearly 1:1; deploy and verify TTLs.

## Installing marketplace storage (CLI)

```bash
# Find storage integrations and their product slugs
vercel marketplace ls

# See products, metadata keys, and billing plans for one integration
vercel marketplace info <integration>

# Provision non-interactively (name, plan, metadata from --help)
vercel marketplace add <integration> --product <slug> --name <name> --plan <plan>

# Pick a product from a multi-product integration
vercel marketplace add <integration> --product <product-slug>
```

Env vars are injected into connected deployments after provisioning; run
`vercel env pull` to fetch them locally.
