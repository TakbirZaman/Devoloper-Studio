# Deployment

## Dockerfile (uv, multi stage)

```dockerfile
FROM python:3.12-slim AS build
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project
COPY . .
RUN uv sync --frozen --no-dev

FROM python:3.12-slim
RUN useradd -m app
WORKDIR /app
COPY --from=build /app /app
ENV PATH="/app/.venv/bin:$PATH" PYTHONUNBUFFERED=1
USER app
EXPOSE 8000
CMD ["gunicorn","app.main:app","-k","uvicorn.workers.UvicornWorker","-w","4","-b","0.0.0.0:8000"]
```

Match Python version to `requires-python`. Add `.dockerignore` (`.git`, `.venv`, `__pycache__`, `.env`, tests).

## Rules

- Config from env vars only, validated at startup. No `.env` in the image.
- Run as non-root. One process type per container (web, worker, beat).
- Health endpoints: `/healthz` (liveness, cheap) and `/readyz` (checks DB/Redis).
- Graceful shutdown: handle SIGTERM, finish in flight requests and tasks.
- Workers: `2 * cores + 1` for sync gunicorn; fewer async workers with more concurrency. Total DB connections = workers x pool size, keep under limit.
- Migrations as a separate release step before new code serves traffic.
- Static files: WhiteNoise or CDN/object storage (Django `collectstatic`).
- Behind a proxy: trust forwarded headers only from it (`--forwarded-allow-ips`).

## CI (GitHub Actions outline)

1. checkout, set up uv with cache
2. `uv sync --frozen`
3. `ruff check`, `ruff format --check`, type checker
4. `pytest` with a Postgres service container
5. build image, scan (Trivy), push
6. deploy on main after approval

## Logging and monitoring

JSON logs to stdout. Sentry for errors. Metrics via Prometheus client or OpenTelemetry. Alert on error rate, p95 latency, queue depth.
