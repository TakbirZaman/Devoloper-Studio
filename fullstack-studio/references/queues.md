# Vercel Queues

Managed message queues with retries for background work.

## Queues or Workflows?

| Need | Use |
|---|---|
| Fire-and-forget jobs, fan-out, retries | Queues |
| Multi-step state machines with sleeps, waits on external events | Workflow |
| Just "run something after the response" | `waitUntil` / `after()` — no queue needed |

Adding a queue for a single follow-up API call is over-engineering; adding a
hand-rolled retry loop where a queue's built-in retries exist is
under-engineering.

## Quickstart (Next.js App Router)

1. Create a queue (CLI or dashboard) and export a producer from a lib module.
2. Send messages from route handlers or server actions — after the response
   path is safe, since sends are durable.
3. Register a consumer (a route handler or dedicated consumer endpoint) and
   deploy; the platform delivers messages with automatic retries.
4. Make handlers **idempotent** — at-least-once delivery means duplicates
   happen.

## Send options

- Set a delivery delay for scheduled work instead of sleeping.
- Batch small independent items into one message when they share processing,
  but keep retry isolation: one failing item shouldn't fail its whole batch
  unless the handler handles partial failure.

## Consumer options and retries

- Configure max deliveries and backoff; after the final attempt the message
  goes to a dead-letter path — monitor it.
- Distinguish transient errors (throw → retry) from permanent ones
  (acknowledge/complete → don't retry) so poison messages don't burn 10
  attempts.

## Other runtimes and frameworks

Queues work from any runtime that can call the HTTP API — Next.js, other
Node frameworks, Python. Keep producer/consumer message schemas in one shared
module and validate on both sides.

## Common pitfalls

- Non-idempotent consumers double-charging or double-sending on redelivery.
- Missing dead-letter monitoring — failures surface days later.
- Putting large payloads in messages; store the data and send a reference.
- Long-running work in a consumer without checking duration limits.
