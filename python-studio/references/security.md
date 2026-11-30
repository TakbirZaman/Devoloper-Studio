# Security pass

Run on anything touching auth, user input, files, payments, or outbound requests. Report findings ranked by severity.

## Checklist

**Injection.** SQL via string formatting, shell via `subprocess(..., shell=True)` or `os.system` with input, template injection (Jinja `from_string`), `eval`/`exec`, `yaml.load` (use `safe_load`), `pickle`/`marshal` on untrusted data, `xml` entity expansion (use `defusedxml`).

**Access control.** IDOR, missing ownership checks, admin routes without role checks, mass assignment (accepting extra fields into models; use explicit schemas).

**SSRF.** Any server side fetch of a user supplied URL: allowlist hosts, block private/link-local ranges and redirects to them, set timeouts and size limits.

**Files.** Validate type by content, not name. Random server side filenames. Size caps. Never serve user uploads from a path built from input (path traversal: `Path.resolve()` then check it is inside the base dir). Store outside the web root or in object storage.

**Secrets.** None in code, git history, logs, or error messages. Use `secrets` module for tokens, not `random`. Rotate anything that leaked.

**Transport and headers.** HTTPS only, HSTS, secure cookies, CSP where HTML is served, strict CORS.

**DoS.** Rate limits, request body limits, pagination caps, regex backtracking (avoid nested quantifiers on input), timeouts on every outbound call.

**Dependencies.** `pip-audit`, pinned lockfile, no abandoned packages, watch for typosquats.

**Errors and logs.** No tracebacks to clients, no PII or tokens in logs.

**Web.** XSS (autoescape on, no `mark_safe`/`|safe` on input), CSRF on cookie auth, clickjacking headers.

## Output format

`[severity] file:line, issue, exploit scenario, fix`. Critical and High first.
