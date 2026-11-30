# Vercel Workflow

Durable, resumable multi-step programs: steps that survive restarts, sleep
for hours or days, wait on external events, and retry independently.

## Documentation first

Workflow's API is versioned and moves fast. Pull the current docs (Context7
when connected, else the official Vercel Workflow docs) for the version in
the project before writing code, and match the version in `package.json`.

## Prefer step functions

Write each unit of work as a **step** (`step.run(...)`). Steps checkpoint
their results: on restart, completed steps don't re-execute. Code outside
steps re-runs from the top on every resume — keep it minimal and
side-effect-free. If a sandbox restriction bites, move the work into a step
before assuming the platform can't do it.

## Sandbox limitations

The workflow execution environment restricts direct network access and some
runtime APIs inside the function body — do external calls, DB access, and
SDK usage **inside steps**, where they're checkpointed and retried.

## Starting workflows and child workflows

- Trigger via the SDK from a route handler or webhook; the run is durable
  from the first step.
- Child workflows run independently — a parent waiting on a child should
  handle the child's failure explicitly.
- Return values must be serializable.

## Run size and concurrency

Split work when a single run would process unbounded items: paginate, batch,
and fan out child runs. Keep each run's duration and memory inside limits;
long lists become many runs, not one giant loop.

## Hooks: pause and resume on external events

- **Single event** — create a hook, sleep/wait on it, and the workflow
  resumes when the event is triggered (e.g. approval, external webhook).
- **Multiple events** — iterable hooks let a workflow wait for any/all of a
  set (fan-in from several sources).
- **Resuming from API routes** — expose a route that triggers the hook when
  the external system calls back (payment confirmed, document signed).

## Error handling

- Errors thrown from a step mark that step failed; configure retries with
  backoff per step.
- Permanent failures should be distinguished from transient ones — don't
  retry validation errors.
- Catch at the workflow level to route to dead-letter handling (log, alert,
  or a compensation step).

## Serialization

Everything crossing a step boundary (arguments, return values, hook
payloads) must be JSON-serializable: plain objects, arrays, primitives.
Dates become strings — convert deliberately. For custom classes, add
(to/from) plain-object serialization and validate it, or the run breaks at
the first resume.

## Streaming

Namespaced streams let a workflow emit progressive output (logs, partial
results) consumable by clients while the run continues. Namespace per
run/purpose so consumers can't read each other's streams.

## Debugging

- Verify the workflow endpoint is reachable (it must be publicly callable by
  the platform).
- Use the dashboard to see run history, step states, and retried steps.
- CLI inspection with `--json` for machine-readable output; check `--help`
  for full usage. For Vercel-deployed projects, specify the backend and
  project; you can also open the run in the dashboard from the CLI.
- Cancel a stuck run from the dashboard or CLI rather than redeploying to
  "fix" it.
