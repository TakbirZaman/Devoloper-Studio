# Debugging

## Loop

1. **Reproduce.** Exact request, user, data, environment, versions. Minimal repro if possible.
2. **Read the exception.** Message, class, and the first stack frame inside `app/`. Check `storage/logs/laravel.log` (or `php artisan pail`).
3. **Isolate.** What changed? `git bisect`, recent deploys, config, package updates, data.
4. **Hypothesize and test one at a time.** Inspect real values: `dump`/`ray`/`logger()` temporarily, Tinker (`php artisan tinker`), Telescope, Xdebug. Remove debug code afterward.
5. **Fix the root cause**, add a failing then passing regression test.
6. **Check siblings** for the same bug.

## Frequent Laravel culprits

- **Works locally, fails in prod:** stale caches (`php artisan optimize:clear`), `env()` outside config returning null after `config:cache`, missing `.env` values, file permissions on `storage/` and `bootstrap/cache`, different PHP version/extensions, case sensitive filesystem, queue worker running old code (restart it), missing `storage:link`, wrong `APP_URL`, trusted proxy/HTTPS issues.
- **419 Page Expired:** CSRF token, session driver/domain/secure cookie mismatch, cached page with stale token.
- **403/404 surprises:** policy returns false, route model binding with scoped/soft deleted models, route cache stale, middleware order.
- **500 with no log:** log permissions, `LOG_CHANNEL`, exception thrown in a service provider before logging boots.
- **N+1/slow:** enable query log, `preventLazyLoading`, `EXPLAIN`.
- **Queue jobs stuck or duplicated:** `retry_after` shorter than job time, worker not restarted, transaction not committed before dispatch, missing idempotency.
- **Mass assignment errors:** attribute missing from `$fillable`.
- **Timezone/date bugs:** app timezone vs DB vs user; use UTC storage, convert for display.
- **Memory exhaustion:** loading large collections; use `chunkById`/`cursor`/`LazyCollection`.
- **Octane:** state leaking between requests, singletons holding request data.
- **Livewire:** public property tampering, missing `wire:key`, component state vs DB drift.

## Production incidents

Correlate by request ID/user, check the error tracker, recent deploys, DB slow log, queue depth, resource limits. Mitigate first (rollback, feature flag, scale), diagnose after.

## Output

Root cause in one sentence, evidence, the fix, the regression test, and how to prevent it.
