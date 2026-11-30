# Performance

Measure first (Telescope, Debugbar, Pulse, Clockwork, Blackfire, slow query log, APM). Fix the biggest cost, re-measure.

## Order of attack

1. **Queries.** N+1 (eager load), missing indexes (`EXPLAIN`), selecting too much, loading collections to count/sum, unpaginated lists, `whereHas` on big tables, offset pagination on deep pages (use cursor pagination).
2. **Work in the request.** Move email, PDFs, exports, API calls to queues. Make the response return fast.
3. **Caching.** `Cache::remember` with explicit TTL and keys including what varies; tags (Redis) or versioned keys for invalidation. Cache expensive aggregates and external API results. HTTP caching (ETag/`Cache-Control`) for public GETs. Don't cache before measuring.
4. **Framework caches in production deploy:** `php artisan optimize` (config, routes, events, views), `composer install --no-dev --optimize-autoloader`, OPcache enabled with sensible settings (and preload where applicable).
5. **Runtime.** Octane (Swoole/RoadRunner/FrankenPHP) for high throughput: avoid static/global state, leaking singletons, and request scoped data in constructors. Test memory growth. Only adopt if measured gains justify the constraints.
6. **Assets.** Vite build, gzip/brotli, CDN, image optimization, lazy loading.
7. **Infrastructure.** Redis for cache/session/queue, DB read replicas for read heavy loads, connection limits matched to workers, separate queue servers.

## Habits

- `Model::preventLazyLoading()` outside production, `preventSilentlyDiscardingAttributes()`.
- `Model::shouldBeStrict()` in dev to catch mistakes.
- Large imports/exports: `LazyCollection`, `chunkById`, streamed responses, queued exports.
- Avoid `Collection` methods over huge datasets; push filtering to SQL.
- Session and cache drivers off `file` on multi server setups.
- Never claim a speedup you didn't measure.
