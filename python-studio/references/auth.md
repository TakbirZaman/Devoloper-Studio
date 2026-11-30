# Auth

Prefer a proven library or provider over hand-rolled auth. Ask which strategy only if it changes the architecture.

## Options

| Need | Use |
|---|---|
| Server rendered Django site | Django sessions + `django-allauth` |
| SPA or mobile with your own backend | short lived access JWT + rotating refresh token (httpOnly cookie for web) |
| Social login / enterprise SSO | OIDC via `authlib` or a provider (Auth0, Clerk, Keycloak, Supabase) |
| Service to service | mTLS or signed tokens with narrow scopes |

## Passwords

`argon2-cffi` (or bcrypt via `passlib`/`bcrypt`). Never SHA/MD5. Constant time compare. Rate limit login, lock or slow after repeated failures, generic error messages ("invalid credentials").

## JWT rules

- Pin the algorithm on verify, reject `none`. Check `exp`, `aud`, `iss`.
- Short expiry (minutes). Refresh tokens stored server side (hashed), rotated, revocable.
- Secrets/keys from env or a secret manager, rotate with `kid`.
- Don't put sensitive data in the payload, it is readable.

## FastAPI pattern

`OAuth2PasswordBearer` or a custom `HTTPBearer` dependency returning the user, then `require_role("admin")` style dependencies. Auth in dependencies, never inside handler bodies.

## Authorization

Check ownership on every object access (IDOR): scope queries by `user_id`, return 404 not 403 when existence is sensitive. Centralize policy checks (functions or `casbin`/`oso`) rather than scattering `if`s.

## Cookies

`HttpOnly`, `Secure`, `SameSite=Lax` or `Strict`. CSRF protection when using cookies for auth.

## Checklist

Email verification, password reset with single use expiring tokens, logout invalidates refresh token, MFA for admin, audit log for auth events.
