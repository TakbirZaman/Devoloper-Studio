# Debugging

## Loop

1. **Reproduce.** Exact input, environment, versions. Minimal repro if possible. If you can't reproduce, gather logs and ask for the missing detail.
2. **Read the traceback bottom up.** The last frame in your code is usually the lead. Check the exception type and message literally.
3. **Isolate.** Bisect: recent commits (`git bisect`), config, dependencies, data. What changed?
4. **Hypothesize, then test one at a time.** Print/log the actual values, don't assume them. Use `breakpoint()`, `pdb`, `ipdb`, or the IDE debugger.
5. **Fix the root cause**, add a failing then passing regression test.
6. **Check siblings.** Same bug elsewhere?

## Frequent Python culprits

- `None` where an object was expected; missing key (`.get`); wrong type from JSON.
- Mutable default arguments; late binding closures in loops; shared module level state.
- Import errors: circular imports, shadowing stdlib (`random.py`), wrong venv, editable install missing.
- Timezone naive vs aware datetimes; float money.
- Async: blocking in loop, un-awaited coroutine, session used after close, `DetachedInstanceError`.
- Works locally not in prod: env vars missing, different Python or lib version, filesystem permissions, UTC vs local time, worker count (in memory state not shared), DB pool exhausted, proxy headers.
- Memory growth: unbounded caches, large lists instead of generators, leaking references (`tracemalloc`, `memray`, `objgraph`).
- Slow: profile first (`cProfile`, `py-spy`, `pyinstrument`), then fix the hotspot, usually I/O or queries.

## Production issues

Correlate by request ID, check error tracker (Sentry), recent deploys, DB slow query log, queue depth, resource limits. Mitigate first (rollback, feature flag), diagnose after.

## Output

Root cause in one sentence, evidence, the fix, the regression test, and how to prevent it.
