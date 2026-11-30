# Auth and authorization

Use the official starter kits and first party packages. Check the current docs for which starter kit exists in this Laravel version before scaffolding.

## Choose

| Need | Use |
|---|---|
| Web app, sessions, email verification, 2FA | official starter kit (Fortify based) |
| SPA on same top level domain | Sanctum cookie (session) auth |
| Mobile app or third party tokens | Sanctum personal access tokens with abilities |
| Full OAuth2 server (third party clients) | Passport |
| Social login | Socialite |
| Admin panel | Filament with its own panel auth |

## Authentication rules

- `Hash::make` / bcrypt or argon (framework default). Never custom hashing.
- Rate limit login (`RateLimiter`, Fortify does it). Generic failure messages.
- Regenerate session on login, invalidate on logout.
- Tokens: set expiry (`sanctum.expiration`), narrow abilities, revoke on logout and password change.
- Email verification (`MustVerifyEmail`) and the `verified` middleware where it matters.
- Password reset through the built in broker; throttle it.
- 2FA for admin users at least.

## Authorization

- **Policies** for model actions, registered by convention. `$this->authorize()`, `Gate::allows`, `@can` in Blade, `->can()` middleware.
- Scope queries to the owner (`$request->user()->orders()`) in addition to policy checks. This stops IDOR by construction.
- Roles and permissions: `spatie/laravel-permission` when you need more than a simple `role` column. Check permissions, not role names, in code.
- Multi tenancy: global scope on `tenant_id` plus tests proving cross tenant access fails.
- `Gate::before` for super admin only if you really need it, and log its use.

```php
final class OrderPolicy
{
    public function update(User $user, Order $order): bool
    {
        return $user->id === $order->user_id && $order->status === OrderStatus::Pending;
    }
}
```

## Checklist

Every route either public on purpose or behind `auth` middleware; every state changing action authorized; sensitive routes throttled; `$hidden` includes `password`, `remember_token`, tokens.
