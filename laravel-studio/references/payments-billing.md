# Payments and billing

Use Laravel Cashier (Stripe or Paddle) for subscriptions before hand rolling. Check the current Cashier docs for the installed version; Stripe/Paddle APIs and Cashier features change.

## Rules

- **Never touch card data.** Use hosted Checkout, Payment Element, or the provider's customer portal. Store only provider IDs.
- **Money:** integer minor units plus currency code, never float.
- **Source of truth is the provider.** Update local state from **webhooks**, not from the browser redirect.
- **Webhooks:** verify the signature, return 2xx fast, queue the work, dedupe by event ID, handle out of order and repeated events. Cashier registers a webhook route; extend it with listeners for events you care about.
- **Idempotency keys** on create calls so retries don't double charge.
- **Billable model:** `use Billable;` on User or Team (decide early if billing is per user or per team).
- **Plans and prices:** keep provider price IDs in config/env, not hardcoded. Use enums for plan names.
- **Entitlements:** gate features by subscription state (`$user->subscribed('default')`, `onTrial()`, `onGracePeriod()`) in a policy or middleware, not scattered `if`s.
- **Edge cases to design for:** failed payment and retries (dunning), SCA/3DS confirmation, proration on plan change, cancellation at period end vs immediately, trials, refunds, tax (Stripe Tax / Paddle as merchant of record), invoices and receipts.
- **Test mode** keys in non production. Stripe CLI to forward webhooks locally. `Http::fake()` for provider calls in tests; test webhook handlers with real payload fixtures.
- **Audit:** log billing state changes with provider event IDs.
- **Compliance:** privacy policy, refund policy, and tax rules are the owner's call. Flag them, don't invent legal text.

## Skeleton

```php
// routes/web.php
Route::post('/checkout', function (Request $request) {
    return $request->user()
        ->newSubscription('default', config('billing.prices.pro'))
        ->checkout([
            'success_url' => route('billing.success'),
            'cancel_url'  => route('billing.cancel'),
        ]);
})->middleware('auth');
```

Local payment providers (for example bKash, SSLCommerz, Razorpay, PayPal): no Cashier. Wrap each behind a `PaymentGateway` interface, verify callbacks server side with the provider's validation API, make the order update idempotent, and never trust redirect query params as proof of payment.
