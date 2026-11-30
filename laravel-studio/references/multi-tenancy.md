# Multi tenancy

Decide early; retrofitting is expensive. Ask only if it changes the architecture.

## Options

| Model | Isolation | Cost/complexity | Use when |
|---|---|---|---|
| Single DB, `tenant_id` column + global scope | logical | lowest | most SaaS, many small tenants |
| Schema per tenant (Postgres) | stronger | medium | moderate tenants, compliance wants separation |
| Database per tenant | strongest | highest (migrations x N) | few large tenants, strict isolation or per tenant backup |

Packages: `stancl/tenancy` (DB per tenant or single DB), Spatie multitenancy. Check current docs before choosing.

## Single DB pattern

```php
trait BelongsToTenant
{
    protected static function bootBelongsToTenant(): void
    {
        static::addGlobalScope('tenant', fn (Builder $q) =>
            $q->where($q->getModel()->getTable().'.tenant_id', tenant()->id));
        static::creating(fn (Model $m) => $m->tenant_id ??= tenant()->id);
    }
}
```

## Rules

- Resolve the tenant once per request in middleware (subdomain, domain, path, or token claim). Fail closed if unresolved.
- Every tenant owned table has `tenant_id` (indexed, part of composite uniques: unique email **per tenant**).
- Global scopes are bypassed by `withoutGlobalScopes()` and raw queries: grep for them in review.
- Queued jobs, scheduled commands, and notifications must carry and restore tenant context.
- Cache keys, filesystem paths, and search indexes are prefixed by tenant.
- Authorization checks tenant membership in addition to policies.
- **Tests that prove isolation:** create two tenants, assert tenant A cannot read, update, or list tenant B data on every endpoint and in jobs.
- Per tenant DB: run migrations per tenant in a job, track state, handle partial failures.
- Plan for: tenant onboarding, offboarding/deletion, data export, noisy neighbor limits, per tenant rate limits.
