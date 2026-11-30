# Vercel deployments & CI/CD

Deploy, promote, roll back, and wire CI — with the CLI and GitHub Actions.

## Deployment commands

```bash
# Preview deployment from project root (creates a preview URL)
vercel

# Explicit preview
vercel deploy

# Production deployment
vercel deploy --prod

# Force a fresh build (skip cache)
vercel deploy --prod --force

# Build locally with production env vars, deploy the output only
vercel build --prod
vercel deploy --prebuilt
```

## Promote and roll back

```bash
# Stage a production build without assigning traffic
vercel deploy --prod --skip-domain

# Promote a staged build instantly (no rebuild)
vercel promote <deployment-url-or-id>

# Inspect before you roll back
vercel ls
vercel inspect <deployment-url-or-id>
vercel logs <deployment-url-or-id>

# Roll production back to a previous deployment
vercel rollback <deployment-url-or-id>
```

Prefer **build → inspect → promote** over deploying straight to production
for anything risky: you get the exact artifact you validated, without a
rebuild lottery.

## When a CI pipeline is warranted

The `vercel` GitHub app already builds every push and PR. Add a separate
pipeline (GitHub Actions) when you need to run tests, lint, or type checks
that must pass before merge — not to duplicate the deploy.

## GitHub Actions sketch

Required secrets: `VERCEL_TOKEN`, `VERCEL_ORG_ID`, `VERCEL_PROJECT_ID`
(org/project IDs are in `.vercel/project.json` after linking; create the
token in team settings).

```yaml
name: CI
on: [pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 22, cache: npm }
      - run: npm ci
      - run: npm run lint && npm run typecheck && npm test
```

Deploy jobs in CI use `vercel deploy --token="$VERCEL_TOKEN"` with the
environment-scoped scope; never commit a token to the repo.
