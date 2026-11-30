# Background jobs

## Choose

| Need | Tool |
|---|---|
| Fire and forget, tiny, loss acceptable | FastAPI `BackgroundTasks` |
| Reliable jobs, retries, scheduling, Django or mixed | Celery (+ Redis/RabbitMQ) |
| Async native, simpler | ARQ or Dramatiq |
| Plain recurring cron | system cron, Kubernetes CronJob, or Celery beat |
| Long multi-step durable flows | Temporal or similar |

## Rules

- **Idempotent tasks.** Delivery is at least once. Use an idempotency key or check state before acting.
- Pass IDs, not objects. Re-fetch inside the task.
- Enqueue after commit (`transaction.on_commit` in Django, or an outbox table) so workers never see missing rows.
- Retries with exponential backoff and jitter, a max, and a dead letter path. Don't retry non-retryable errors (validation, 4xx).
- Timeouts per task (`soft_time_limit`/`time_limit`). Visibility timeout longer than the longest task.
- Separate queues for slow vs fast work so a backlog doesn't starve urgent jobs.
- Rate limit calls to third parties inside tasks.
- Observability: log task id and correlation id, alert on queue depth and failure rate (Flower, Prometheus).
- Results backend off unless you need results.
- Never run workers with `DEBUG`-style config, and don't import heavy app state at module import.

## Celery sketch

```python
@app.task(bind=True, autoretry_for=(httpx.TransportError,),
          retry_backoff=True, retry_jitter=True, max_retries=5,
          acks_late=True)
def send_invoice(self, invoice_id: int) -> None:
    ...
```
