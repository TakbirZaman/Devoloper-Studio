# Vercel Functions

Serverless functions: runtimes, limits, streaming, and long-running work.

## Prefer the Node.js runtime over Edge

Default to Node.js. Reasons people reach for Edge — and what to do instead:

| Reason for Edge | Node.js equivalent |
|---|---|
| "Faster cold starts" | Fluid compute keeps instances warm; measure first |
| "Need middleware" | Next.js middleware runs on Edge regardless; handlers don't need to |
| "Smaller bundles" | Node.js handles typical API bundles fine |

What Edge actually costs you: no full Node APIs, limited package
compatibility, different caching behavior, and a separate mental model.
Migrating an existing Edge function back: change the runtime export to
Node.js, verify package compatibility, and re-test streaming.

## Function types / runtimes

- **Node.js (default)** — full npm ecosystem, fastest iteration; the choice
  for most endpoints.
- **Bun** — fast startup, Bun APIs; fine for simple endpoints.
- **Python** — FastAPI/Flask deploy as Python functions.
- **Rust / Go (community)** — for specialized performance needs.
- **Container images (Docker)** — custom environments beyond the managed
  runtimes.
- **Edge (legacy)** — not recommended for new work.
- **Choosing:** default Node.js; deviate only with a concrete reason the
  default fails.

## Fluid compute

Fluid keeps function instances active and shares capacity across requests:

- **Instance sizes** — memory selection also scales CPU; raise memory for
  CPU-bound work, not just big payloads.
- **Settings precedence** — `vercel.json` > dashboard project settings >
  defaults. Check both places when limits behave unexpectedly.
- **Background processing with `waitUntil`** — after the response, `waitUntil`
  keeps the instance alive to finish work (send the email, write the audit
  log). It has its own duration allowance — check current limits.
- **Next.js `after()`** — the Next.js-native equivalent; prefer it in Next
  apps for readability.
- **Graceful shutdown** — on request cancellation (client disconnect), stop
  expensive work promptly; check for aborted requests in long handlers.

## Duration and long-running functions

- **Limits** — default maxDuration is short (seconds, plan-dependent);
  raise per function with `export const maxDuration = N` (Next.js) or
  `vercel.json` functions config. Maximums depend on plan — check current
  docs rather than trusting memory.
- **Setting `maxDuration`** — set it on the function that needs it, not
  project-wide; every raised limit is also a cost/risk ceiling.
- **Extended durations (beta)** — very long executions (tens of minutes)
  may be available on certain plans; for anything longer or always-on, use
  Workflow, Queues, or a dedicated always-on service instead of a request
  handler.
- **Keeping a long request alive** — stream progress to the client; an idle
  connection risks timeout/client disconnect before completion.

## Streaming

Node.js runtime supports streaming responses (SSE, chunked). For chat or
long generation, stream — don't buffer. Set appropriate headers
(`Content-Type: text/event-stream`, no buffering) and flush early.

## WebSocket handling

Managed functions are request-scoped; persistent WebSocket servers belong
on an always-on platform outside Functions. For Next.js, WebSocket-based
realtime is typically handled by a separate service or third-party realtime
providers.
