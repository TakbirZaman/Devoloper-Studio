# Async and concurrency

## Pick the model

| Workload | Use |
|---|---|
| Many network waits (HTTP, DB, queues) | `asyncio` |
| Blocking libs you can't replace | threads (`asyncio.to_thread`, `ThreadPoolExecutor`) |
| CPU heavy (parsing, ML, image) | processes (`ProcessPoolExecutor`, `multiprocessing`), or a job queue |
| Scale across cores for web | multiple worker processes, not threads |

The GIL means threads don't speed up pure Python CPU work.

## asyncio rules

- Never block the loop: no `time.sleep`, `requests`, sync DB, big `json.loads`/file reads. Use `asyncio.sleep`, `httpx.AsyncClient`, async drivers, or `await asyncio.to_thread(fn)`.
- Fan out with `asyncio.TaskGroup` (structured, cancels siblings on error) rather than bare `create_task`. Keep references to tasks you create.
- Bound concurrency with `asyncio.Semaphore` when calling external APIs.
- Timeouts everywhere: `async with asyncio.timeout(5):` and client-level timeouts.
- Don't swallow `asyncio.CancelledError`. Re-raise it after cleanup.
- Reuse clients (one `httpx.AsyncClient` per app via lifespan), not one per request.
- `asyncio.gather(..., return_exceptions=True)` only when you handle each result.

## Shared state

- Prefer message passing (queues) to shared mutable state.
- Threads: `threading.Lock`, `queue.Queue`. Async: `asyncio.Lock`, `asyncio.Queue`.
- Multi-process: nothing in memory is shared. Use Redis or the DB.

## Debugging hangs

`PYTHONASYNCIODEBUG=1`, `loop.slow_callback_duration`, `py-spy dump --pid`, `faulthandler.dump_traceback_later`. Look for a blocking call or a task never awaited ("coroutine was never awaited" warning).
