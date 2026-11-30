# Queues, scheduler, events

## Queues

- Driver: Redis in production (database for small apps). Run workers under Supervisor/systemd or Horizon. Restart workers on every deploy (`php artisan queue:restart` / `horizon:terminate`).
- Dispatch after commit: `->afterCommit()` or `after_commit => true` in queue config, so jobs never run before the row exists.
- Jobs take IDs or `SerializesModels`. Keep payloads small.
- Idempotent jobs (at least once delivery). Use `ShouldBeUnique` or `WithoutOverlapping` where needed.
- Set `$tries`, `backoff()`, `$timeout`, `failed()` handler. Don't retry permanent failures: call `$this->fail($e)` or throw to fail fast.
- `retry_after` must exceed the longest job timeout.
- Separate queues by priority (`high`, `default`, `low`) and size Horizon supervisors accordingly.
- Batches (`Bus::batch`) and chains (`Bus::chain`) for multi step work. Handle `allowFailures`.
- Rate limit third party calls with `RateLimited` job middleware.
- Monitor with Horizon: failed jobs, wait times, throughput. Alert on queue wait and failure rate.

```php
final class SendInvoice implements ShouldQueue
{
    use Queueable;
    public int $tries = 5;
    public function backoff(): array { return [10, 60, 300]; }
    public function __construct(public int $invoiceId) {}
    public function handle(InvoiceMailer $mailer): void
    {
        $mailer->send(Invoice::findOrFail($this->invoiceId));
    }
}
```

## Events and listeners

Events for "something happened", listeners for reactions. Make slow listeners `ShouldQueue`. Don't hide core business flow behind events; use them for side effects (email, audit, analytics).

## Notifications and mail

Queue them. Use `Mailable` or `Notification` classes with markdown templates. Test with `Mail::fake()`/`Notification::fake()`.

## Scheduler

One cron entry: `* * * * * php artisan schedule:run`. Define tasks in `routes/console.php` (or `Console\Kernel` in older versions; check the project). Use `withoutOverlapping()`, `onOneServer()` (needs a shared cache), `runInBackground()`, and logging/health pings. Prune stale data (`model:prune`, `queue:prune-batches`, Telescope/Horizon trimming).
