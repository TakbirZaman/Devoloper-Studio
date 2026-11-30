# Python code review

Read the whole diff, then the surrounding code. Review in this order, stop at blockers.

## Checklist

1. **Correctness.** Does it do what the ticket says? Edge cases: empty, None, huge, duplicate, concurrent, timezone, unicode.
2. **Security.** See `security.md`. Injection, IDOR, SSRF, secrets, unsafe deserialization.
3. **Data.** N+1, missing indexes, unbounded queries, missing transactions, migrations that lock big tables, non reversible changes.
4. **Errors.** Bare `except`, swallowed exceptions, wrong status codes, resource leaks (files, connections), missing timeouts.
5. **Async/concurrency.** Blocking calls in async, shared mutable state, race conditions, un-awaited coroutines.
6. **Types and API.** Public functions annotated, Pydantic at boundaries, mutable default args, breaking changes to public interfaces.
7. **Tests.** Behavior covered, failure paths, not just happy path. Tests would actually fail if the code were wrong.
8. **Design.** Business logic in handlers, circular imports, duplicated logic, over engineering, dead code.
9. **Style.** Naming, size, comments that explain why. Defer to ruff for formatting.

## Output

```
## Summary
one or two lines, verdict: approve / request changes

## Blockers
- file:line: problem. Why it matters. Suggested fix.

## Should fix
## Nits
## Good
```

Be direct, explain why, suggest the fix in code when short. Don't nitpick what the linter catches.
