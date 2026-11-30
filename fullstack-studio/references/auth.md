# Authentication (Next.js)

Implement authentication with Clerk or Better Auth. Check current provider
docs before wiring — both evolve quickly.

## Clerk

1. Install the Clerk provider package for Next.js and set the publishable and
   secret keys from the dashboard. On Vercel, the marketplace integration can
   provision these automatically.
2. Wrap the app with the provider in the root layout; add the middleware so
   route protection happens before handlers run.
3. Protect routes in middleware (`auth.protect()` or equivalent) — not inside
   individual handlers — so nothing unprotected ships by accident.
4. Sign-in and sign-up pages: use the provider's components; mount them at
   stable routes and keep the rest of the app behind the middleware.
5. Server components read the session with the server helper; API routes
   verify auth first and return 401 before any work.
6. For cross-origin or proxied deployments, configure the proxy/domain
   settings so token validation matches the host users actually visit.

## Better Auth (self-hosted)

1. Install, then point it at a Postgres database (managed Postgres from the
   marketplace or Supabase both work; the connection URL comes from the
   environment).
2. Create the auth tables via the provider's migration command; commit the
   migration to the repo.
3. Configure the server instance in one module (plugins, trusted origins,
   session expiry) and mount its route handler at a fixed path.
4. Client: initialize once, call it from client components.
5. Session data on the server comes from the server helper — never decode a
   session cookie by hand.

## Rules that apply to both

- Secrets and keys live in environment variables validated by a config
  module. Nothing auth-related is hardcoded.
- Middleware owns route protection; handlers assume an authenticated user.
- Protected routes that depend on unknown schemas or roles get one clarifying
  question before building.
- After wiring auth, actually log in, log out, and hit a protected route in a
  browser. Auth that compiles is not auth that works.
