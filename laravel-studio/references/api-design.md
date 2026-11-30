# API design

## Structure

```php
// routes/api.php
Route::prefix('v1')->middleware('auth:sanctum')->group(function () {
    Route::apiResource('orders', OrderController::class);
});
```

- Version in the URL (`/api/v1`). Don't break a version, add a new one.
- Controller: `FormRequest` in, `Resource` out.

```php
public function store(StoreOrderRequest $request, CreateOrder $action): JsonResponse
{
    $order = $action->handle($request->user(), $request->validated('items'));
    return OrderResource::make($order)->response()->setStatusCode(201);
}
```

## Resources

- Always use `JsonResource` / `ResourceCollection`; never return models directly (leaks columns).
- `whenLoaded()` for relations so unloaded ones aren't triggered. `when()` for conditional fields.
- Consistent envelope and error shape across the API.

## Errors

- Validation returns 422 with field errors (automatic with Form Requests and `Accept: application/json`).
- 401 unauthenticated, 403 unauthorized, 404 missing (also use for hidden resources), 409 conflict, 429 throttled.
- Customize in `bootstrap/app.php` (`withExceptions`) or the handler: map domain exceptions to responses, never expose stack traces.

## Practices

- Pagination on all list endpoints, capped `per_page`. Filtering and sorting through an allowlist (`spatie/laravel-query-builder` is a good fit).
- Idempotency keys on payment or create-heavy POSTs.
- Rate limiting via `RateLimiter::for()`, per user or IP, stricter on auth routes.
- Use `Route::scopeBindings()` for nested resources so children can't be fetched under the wrong parent.
- Authorization in every action: `$this->authorize('update', $order)` or `Gate`.
- File uploads: validate mimes and size, store on a disk (S3), return URLs through signed or temporary URLs when private.
- Document with OpenAPI (Scribe or Scramble) and keep it generated from code.
- Test every endpoint: success, validation failure, unauthenticated, forbidden, not found.
