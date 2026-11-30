# Testing

Use what the repo uses (Pest or PHPUnit). Pest is the default for new projects.

## What to test

HTTP behavior (status, JSON shape, redirects), authorization (own vs other user, guest), validation failures, actions with branching logic, jobs, and bug regressions. Skip testing the framework.

## Patterns

```php
// tests/Feature/OrderTest.php
it('creates an order for the authenticated user', function () {
    $user = User::factory()->create();

    $this->actingAs($user)
        ->postJson('/api/v1/orders', ['items' => [['sku' => 'A1', 'qty' => 2]]])
        ->assertCreated()
        ->assertJsonPath('data.status', 'pending');

    expect($user->orders()->count())->toBe(1);
});

it('forbids updating another users order', function () {
    $order = Order::factory()->create();
    $this->actingAs(User::factory()->create())
        ->putJson("/api/v1/orders/{$order->id}", [])
        ->assertForbidden();
});
```

- `RefreshDatabase` (or `LazilyRefreshDatabase`). Use the same DB engine as production in CI (Postgres/MySQL service), not only SQLite.
- Factories with states (`->paid()`), no hand built rows. Seed only what the test needs.
- Datasets for input matrices: `it(...)->with([...])`.
- Fakes: `Queue::fake()`, `Event::fake()`, `Mail::fake()`, `Notification::fake()`, `Storage::fake()`, `Http::fake()`. Assert dispatched, not executed, unless the job logic is the target.
- Time: `$this->travel(...)`, `freezeTime()`.
- Query counts: `DB::enableQueryLog()` or `expect(fn)->toExecuteQueries`-style helpers to guard N+1 on hot endpoints.
- Livewire: `Livewire::test(Component::class)`. Browser flows: Pest browser testing or Dusk for login, checkout, forms.
- Name tests by behavior. Arrange, act, assert. One reason to fail.
- Parallel: `php artisan test --parallel`.

## Bug rule

Write the failing test first, then fix. The test stays.

## CI

`pint --test`, `phpstan`, `php artisan test --parallel --coverage --min=` (set a sensible floor), run on every PR.
