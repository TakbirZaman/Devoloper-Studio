# Deployment

## Choose

| Situation | Option |
|---|---|
| Single VPS, fast to ship | Laravel Forge (or Ploi) on your own server |
| Serverless/autoscale on AWS | Vapor |
| Containers/Kubernetes | Docker image, separate web/worker/scheduler processes |
| Local dev | Sail or your own Docker/Herd/Valet setup |

## Deploy steps (any platform)

```bash
composer install --no-dev --optimize-autoloader --no-interaction
php artisan down --retry=60        # optional for risky releases
php artisan migrate --force
php artisan optimize               # config, route, event, view caches
php artisan queue:restart          # or horizon:terminate
php artisan up
```

Build frontend assets in CI (`npm ci && npm run build`), not on the server when possible. Zero downtime via symlinked releases (Forge, Envoyer, Deployer).

## Production config

- `APP_ENV=production`, `APP_DEBUG=false`, unique `APP_KEY`, `LOG_LEVEL` sensible, real mail/queue/cache drivers.
- `TrustProxies` set correctly behind a load balancer; HTTPS enforced.
- Storage: `php artisan storage:link`; user files on S3 for multi server.
- Scheduler: one cron line. Queue workers under Supervisor or Horizon. Run them as separate processes from web.
- Backups for DB and storage, tested restore. Migrations run once per deploy, not per instance.
- Health endpoint (`/up` exists by default in recent versions; check the project).

## Docker notes

Multi stage build, `php-fpm` + nginx or FrankenPHP/Octane, non-root user, OPcache on, no `.env` baked in, `.dockerignore` for `vendor`, `node_modules`, `.git`, `.env`. Separate containers (or commands) for `web`, `queue:work`/`horizon`, `schedule:work`.

## CI outline (GitHub Actions)

1. setup PHP + cache composer
2. `composer install`
3. `pint --test`, `phpstan`
4. `php artisan test --parallel` with MySQL/Postgres and Redis services
5. `npm ci && npm run build`
6. `composer audit`
7. deploy on main (SSH, Forge webhook, or image push)

## Monitoring

Log to stderr/daily files with context; Sentry/Flare for exceptions; Pulse or an APM for performance; uptime check on the health route; alert on failed jobs and queue wait.
