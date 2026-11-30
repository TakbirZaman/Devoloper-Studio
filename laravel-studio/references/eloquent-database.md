# Eloquent and database

## Migrations

- One logical change per migration. Never edit one that has been deployed; add a new one.
- Foreign keys: `foreignId('user_id')->constrained()->cascadeOnDelete()` (choose the delete rule deliberately).
- Index every FK and every column used in `where`/`orderBy` on hot paths. Composite indexes ordered by selectivity and query shape.
- `unique` constraints in the DB, not only validation.
- Big tables: add nullable column, backfill in chunks (job or command), then add the constraint. Avoid long locks; check your DB's online DDL behavior.
- Write a working `down()` when practical.
- Use `->after()` sparingly, ordering columns doesn't matter.

## Models

```php
final class Order extends Model
{
    use HasFactory, SoftDeletes;

    protected $fillable = ['user_id', 'status', 'total_cents'];

    protected function casts(): array
    {
        return ['status' => OrderStatus::class, 'paid_at' => 'immutable_datetime'];
    }

    public function user(): BelongsTo { return $this->belongsTo(User::class); }
    public function scopePaid(Builder $q): Builder { return $q->whereNotNull('paid_at'); }
}
```

## Query habits

- **N+1:** `with('user','items')`, nested `with('items.product')`. Add `Model::preventLazyLoading(! app()->isProduction())` in `AppServiceProvider::boot`.
- Select only needed columns: `->select('id','name')` (keep keys needed for relations).
- Aggregates: `withCount`, `withSum`, `withExists` instead of loading collections.
- Big sets: `chunkById`, `lazyById`, `cursor`. Bulk writes: `insert`, `upsert`, `update` on query, not model loops.
- `exists()` not `count() > 0`. `firstOrFail` for required rows.
- `whereHas` can be slow; consider joins or `whereIn` subqueries on big tables.
- Pagination: `paginate` for UI, `simplePaginate`/`cursorPaginate` for large or infinite lists. Cap `per_page`.
- Locking: `lockForUpdate()` inside a transaction for contended rows (inventory, balances).
- Mass assignment safe with explicit `$fillable`.
- Soft deletes: remember they affect unique indexes and queries (`withTrashed`).

## Debugging queries

`DB::listen`, Telescope, Debugbar, `->toSql()`/`->dump()`, `EXPLAIN` on the real engine. Don't test DB behavior on SQLite when prod is Postgres/MySQL for anything non trivial.

## Seeders and factories

Factories for every model with states. Seeders for reference data only, idempotent (`updateOrCreate`).
