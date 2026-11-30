# Architecture

Start with the framework's conventions. Add layers only when a controller or model gets hard to read or reuse.

## Where logic goes

| Thing | Home |
|---|---|
| Validation | Form Request |
| Authorization | Policy / Gate |
| One business operation (create order, refund) | Action class (`app/Actions/CreateOrder.php`, single `handle()` or `__invoke`) |
| Logic shared across several actions, external API wrappers | Service class |
| Reusable query logic | Eloquent scope or a query builder class |
| Structured data between layers | readonly DTO or Data object (`spatie/laravel-data` optional) |
| Side effects after something happened | Event + Listener, or a queued Job |
| Response shape | API Resource |
| Fixed set of values | Backed enum |

Skip repositories unless you truly swap data sources. Eloquent already is the abstraction.

## Layout

```
app/
  Actions/        # one operation each
  Enums/
  Http/Controllers, Requests, Resources, Middleware
  Models/
  Policies/
  Services/
  Jobs/, Events/, Listeners/, Notifications/
```

Large apps: group by domain (`app/Domains/Billing/...` or `app/Modules/...`) instead of by type. Keep boundaries explicit; modules talk through actions and events, not each other's models.

## Rules

- Controller methods stay under about 15 lines. Use single action controllers or resource controllers.
- Route model binding, `scopeBindings()` for nested routes. Name every route.
- Dependency injection through constructors; bind interfaces in a service provider only when there are real alternatives.
- Facades are fine in app code; prefer injected contracts in reusable packages and when testing needs it.
- Config in `config/*.php` from env. Feature flags via config or Pennant.
- Money as integer minor units (or `brick/money`), never float.
- Time in UTC, `Carbon` immutables (`Date::use(CarbonImmutable::class)`).

## Example action

```php
// app/Actions/CreateOrder.php
final class CreateOrder
{
    public function handle(User $user, array $items): Order
    {
        return DB::transaction(function () use ($user, $items): Order {
            $order = $user->orders()->create(['status' => OrderStatus::Pending]);
            $order->items()->createMany($items);
            OrderPlaced::dispatch($order)->afterCommit();
            return $order;
        });
    }
}
```
