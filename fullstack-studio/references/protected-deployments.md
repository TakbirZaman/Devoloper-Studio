# Access protected Vercel deployments

Vercel Deployment Protection blocks preview (and optionally production)
URLs behind SSO or a password. Automations get a login page, 401, or 403.
Here is how to access protected deployments legitimately.

## Choose the access path

**HTTP requests (APIs, fetches, curl):** use `vercel curl`, which fetches a
short-lived access token via your logged-in CLI session and sends it as a
header:

```bash
vercel curl https://my-app-abc123.vercel.app/api/health
```

**Browser automation (Playwright, screenshots, e2e):** generate a
development OIDC token from the CLI and attach it as a request header in the
automation tool:

```bash
vercel token  # short-lived token for automation headers
```

Attach it as the protection bypass header configured for the deployment
(protection-bypass-for-automation, when enabled in project settings), or use
the "Protection Bypass for Automation" secret from project settings as the
`x-vercel-protection-bypass` header.

## Trusted Sources rules

If requests fail with `TRUSTED_SOURCES_ENVIRONMENT_MISMATCH` or similar:

- Trusted Sources (Skew Protection / trusted IPs) apply per environment;
  requests from CI or local machines must come from IPs allowed for **that**
  environment.
- Check the project's Trusted Source IPs settings and the environment the
  deployment belongs to (preview vs production) — the mismatch is usually
  testing a preview URL against production rules.

## Diagnose the response

| Response | Meaning | Fix |
|---|---|---|
| 307 → login page | protection active | use `vercel curl` or bypass header |
| 401 | missing/invalid bypass header | regenerate the bypass secret |
| 403 | bypass valid, role insufficient | check team membership/role |
| TRUSTED_SOURCES… | IP/environment mismatch | align trusted IPs with the environment |

## Avoid

- Never disable Deployment Protection to make an automation pass — that
  removes real access control from every deployment.
- Never print `VERCEL_OIDC_TOKEN` (or any token) into logs, CI output, or
  committed files.
- Never share bypass secrets in chat or tickets; rotate them if leaked.
