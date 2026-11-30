# Code review

Review a diff or PR with a structured lens: security first, then correctness,
performance, maintainability.

## Input

A PR URL, a diff, or file paths. With nothing specific, ask what to review.
When source control integration is available, pull the diff and CI status
automatically; otherwise review what is pasted.

## Review dimensions

**Security** — injection (SQL, XSS, CSRF), authorization gaps (IDOR), secrets
in code, unsafe deserialization, path traversal, SSRF, weak session handling.
Anything touching auth, input, files, payments, or outbound requests gets the
closest look.

**Correctness** — edge cases (empty, null, overflow), race conditions, error
handling and propagation, off-by-one, type safety, transaction boundaries.

**Performance** — N+1 queries, unbounded queries, missing indexes, O(n²) in
hot paths, unnecessary allocations, resource leaks, missing pagination.

**Maintainability** — naming, single responsibility, duplication, test
coverage of new behavior, documentation of non-obvious logic.

## Output format

```markdown
## Code Review: <title or file>

### Summary
1-2 sentences on what changed and overall quality.

### Critical issues
| # | File | Line | Issue | Severity |

### Suggestions
| # | File | Line | Suggestion | Category |

### What looks good
- Positive observations

### Verdict
Approve / Request changes / Needs discussion
```

Every finding includes a concrete fix or code example. Be direct about why
something is wrong. Ask the author for context when intent is unclear instead
of guessing.
