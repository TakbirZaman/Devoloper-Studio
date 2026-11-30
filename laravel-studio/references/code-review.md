# Laravel code review

Read the whole diff, then the surrounding code. Review in this order, stop at blockers.

## Checklist

1. **Correctness.** Matches the requirement? Edge cases: empty, null, duplicate, concurrent, timezone, soft deleted, large inputs.
2. **Authorization.** Policy or gate on every action, queries scoped to owner/tenant, new routes behind the right middleware.
3. **Validation.** Form Request, `validated()` only, rules cover type, size, existence (`exists`), uniqueness (ignoring self on update).
4. **Security.** See `security.md`: mass assignment, raw queries, `{!! !!}`, file handling, SSRF, secrets, `env()` outside config.
5. **Data.** N+1, missing indexes, unbounded queries, missing transactions, `afterCommit` for dispatches, migration safety (locks, reversibility, edited deployed migration).
6. **Queues.** Idempotent, tries/backoff/timeout set, serialized payload small, failure handling.
7. **Errors.** Swallowed exceptions, wrong status codes, leaking internals, `dd`/`dump` left in.
8. **Design.** Fat controllers or models, logic in views, duplicated code, premature abstraction, unused code, framework features reinvented.
9. **Tests.** Cover success, validation failure, forbidden, and edge paths. Tests would fail if the code were wrong.
10. **Style.** Pint formatting, naming, enums over strings, return types, comments that explain why.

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

Be direct, explain why, give the fix in code when short. Don't nitpick what Pint or PHPStan already catch.
