# Vercel CLI

Link, deploy, inspect, and debug projects from the terminal.

## Project linking first

Most CLI failures are unlinked-project failures. Link once per clone; the
`.vercel/` directory stores org/project IDs (gitignored, never committed):

```bash
vercel link          # interactive; associates repo with a project
```

## Quick start

```bash
vercel               # deploy a preview
vercel deploy --prod # deploy to production
vercel logs <url>    # runtime logs for a deployment
vercel ls            # recent deployments
vercel inspect <url> # build details, functions, metadata
```

## Decision guide

| Task | Command |
|---|---|
| First deploy / new clone | `vercel link` then `vercel` |
| Preview for a PR | `vercel` (share the printed URL) |
| Ship to production | `vercel deploy --prod` |
| Fresh build, skip cache | `vercel deploy --prod --force` |
| Build locally, ship artifact | `vercel build --prod` + `vercel deploy --prebuilt` |
| Is something broken in prod? | `vercel logs <deployment>` |
| Env vars on a new machine | `vercel env pull .env.local` |
| Rollback | `vercel rollback <deployment>` |

## Anti-patterns

- **Deploying straight to production to "test"** — deploy preview first,
  inspect, then promote.
- **Committing `.vercel/`** — it contains org/project identifiers and is
  machine-local.
- **Piping tokens through shell history** — use stdin/file input for env
  values and CI secrets; never `--token` inline in committed scripts beyond
  a CI secret reference.
- **Diagnosing prod by redeploying repeatedly** — read `vercel logs` and
  `vercel inspect` first; each deploy is a new immutable artifact.
- ** Assuming local `.env` matches production** — pull env with
  `vercel env pull` and diff.
