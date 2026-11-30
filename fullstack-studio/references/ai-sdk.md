# Vercel AI SDK

Build AI features (chat, streaming, tool calling, agents) with the Vercel AI
SDK in Next.js App Router applications.

## Do not trust memory for APIs

The AI SDK's API surface changes significantly between major versions. Before
writing code, pull the current docs (Context7 when connected, else the
official AI SDK docs) for the version the project uses. Confirm the installed
version in `package.json` first.

## Choosing a model

Prefer the AI Gateway: one integration, any provider, no per-provider keys to
rotate. List available models, pick by capability and cost tier, and keep the
model identifier in configuration — not hardcoded — so it can change without
a code change.

## Streaming chat

- Route handler: call the model, return the stream. Never buffer the full
  response before sending.
- Client: consume the stream and render partial text as it arrives.
- Validate and rate-limit the route like any other endpoint; a chat endpoint
  is a public compute cost.
- Persist messages server-side where history matters; do not rely on the
  client to hold conversation state.

## Tool calling and agents

- Define tools with schemas (Zod); the schema is the contract the model sees.
- Keep tool implementations small and side-effect-aware: confirm destructive
  actions, cap loop iterations, and set a stop condition so an agent cannot
  run away.
- Log each tool call with inputs and outputs (minus sensitive values) — you
  will need it for debugging.

## After changes

Run the flow end to end against a real model before calling it done. A
streaming endpoint that compiles is not a streaming endpoint that works.
