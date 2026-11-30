# Security pass

Run on anything touching auth, input, files, payments, or outbound requests. Report findings ranked by severity.

## Checklist

**Mass assignment.** Explicit `$fillable`, `$request->validated()`, never `$request->all()` or `$guarded = []`.

**Authorization / IDOR.** Every route and Livewire action checks a policy; queries scoped to the owner or tenant. Hidden buttons are not security.

**SQL injection.** Raw expressions (`DB::raw`, `whereRaw`, `orderByRaw`, `selectRaw`) must use bindings. Dynamic column names for sorting/filtering need an allowlist.

**XSS.** Blade `{{ }}` escapes; audit every `{!! !!}`. Sanitize rich text (HTMLPurifier). Careful with `v-html`/`dangerouslySetInnerHTML` in Inertia apps.

**CSRF.** Keep `VerifyCsrfToken` on web routes. Exceptions only for signed webhooks, with signature verification.

**Files.** Validate mime and size with rules, store with generated names (`store()`/`putFile`), private disk for sensitive files, serve via signed/temporary URLs. Never build paths from input (path traversal).

**SSRF.** Fetching user supplied URLs: allowlist hosts, block private ranges, timeouts, size caps.

**Secrets and config.** `.env` out of git and out of the web root. `APP_DEBUG=false`, strong `APP_KEY`, rotate if leaked. No secrets in logs. Run `config:cache` in prod. Debug tools (Telescope, Debugbar, Ignition/Pail routes) off or gated in production.

**Sessions and cookies.** `secure`, `http_only`, `same_site` set; HTTPS enforced (`URL::forceScheme`, trusted proxies configured correctly).

**Rate limiting.** Login, password reset, OTP, signup, expensive endpoints.

**Deserialization.** Don't `unserialize` untrusted data. Be careful with encrypted cookies and queued payloads from outside.

**Webhooks.** Verify signatures, replay protection, idempotency.

**Dependencies.** `composer audit` in CI, keep Laravel and packages patched, review abandoned packages.

**Headers.** HSTS, X-Content-Type-Options, frame protection, CSP where HTML is served.

**Logging.** No PII or tokens in logs; audit log for sensitive admin actions.

## Output format

`[severity] file:line, issue, exploit scenario, fix`. Critical and High first.
