# Debugging

Work a bug systematically: reproduce, isolate, diagnose, fix, prevent.
Jumping straight to edits usually fixes symptoms, not causes.

## The loop

1. **Reproduce** — define expected vs. actual behavior, exact steps, and
   scope: when did it start, who is affected, which environments.
2. **Isolate** — narrow to the component, service, or code path. Check what
   changed recently: deploys, config, dependency bumps, migrations.
3. **Diagnose** — form hypotheses and test them one at a time. Trace the code
   path end to end. Name the root cause, not the symptom.
4. **Fix** — smallest change that addresses the root cause. Consider side
   effects and edge cases.
5. **Prevent** — a regression test that fails without the fix, plus any guard
   (validation, alert, type tightening) that catches the class of bug.

## What helps

- The exact error text or stack trace — verbatim, not paraphrased.
- Reproduction steps, and whether it is intermittent.
- What changed recently: deploys, dependency updates, config.
- Environment framing: "works in staging, breaks in prod", "only large
  payloads", "only for user X".

When monitoring or log integrations are available, pull logs and error rates
around the incident time and correlate with recent deploys. Say so when they
are not available and reason from the provided evidence instead.

## Output format

```markdown
## Debug report: <summary>

### Reproduction
Expected / actual / steps

### Root cause
Why the bug occurs.

### Fix
Code or config changes.

### Prevention
Tests and guards to add.
```
