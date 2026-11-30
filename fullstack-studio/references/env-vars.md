# Vercel environment variables

Manage `.env` files locally and environment variables on Vercel.

## .env file hierarchy (Next.js load order)

| File | Loaded | Committed |
|---|---|---|
| `.env` | all environments | yes (non-secret defaults only) |
| `.env.local` | all environments, overrides `.env` | no |
| `.env.development` / `.env.production` | `next dev` / `next build`+start | yes |
| `.env.development.local` / `.env.production.local` | override the above | no |

Later files win. Secrets always live in the `.local` variants or on Vercel —
never in a committed file.

## Critical rules

- `NEXT_PUBLIC_*` is inlined into the client bundle at build time. It is
  public. Never put a secret in it, and never expect a runtime change to a
  `NEXT_PUBLIC_*` value to take effect without a rebuild.
- Server-only secrets are read through `process.env` in server code only.
- Validate configuration at startup with a schema (Zod) — fail fast on a
  missing variable instead of at 2am.

## vercel env CLI

```bash
# Bootstrap a fresh clone: pull everything for development
vercel env pull .env.local
vercel env pull .env.development.local --environment=development

# Pull for a specific environment, overwrite without prompting
vercel env pull --environment=preview --overwrite

# Add (interactive prompts for value, environments, sensitive flag)
vercel env add

# Add non-interactively, reading the value from a file so it never lands in
# shell history or process arguments
vercel env add MY_KEY production < ./my_key.txt

# Add to multiple environments in one command; set type explicitly
vercel env add MY_KEY production preview --sensitive

# List / filter / remove
vercel env ls
vercel env ls production
vercel env rm MY_KEY preview
vercel env rm MY_KEY          # removes from all environments
```

Read values from a file (`< file`) rather than inline arguments so secrets
stay out of shell history and process lists.

## Bootstrap flow (fresh clone / new machine)

```bash
vercel link                # associate the repo with the project
vercel env pull .env.local # fetch development env vars
npm ci && npm run dev
```

## OIDC tokens

When AWS/OIDC-style federation is configured, tokens are injected at runtime
(`VERCEL_OIDC_TOKEN`). Use them inside the runtime — never print them to
logs or bake them into build output.
