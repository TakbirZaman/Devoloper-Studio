# Agents and LLM frameworks

Complements `data-ml-llm.md`. Start from the simplest thing that works: a single LLM call, then a fixed workflow of calls, then an agent loop only when the path can't be predetermined.

## Pick the shape

| Need | Shape |
|---|---|
| Extract/classify/summarize | one call with structured output |
| Known multi step process | workflow: chained calls with code in between |
| Open ended task with tools | agent loop with a step budget |
| Multiple specialists | orchestrator + sub agents only if one agent measurably fails |

## Framework choice

Plain SDK + your own loop is often enough and easiest to debug. Frameworks (Pydantic AI, LangGraph, LlamaIndex, OpenAI Agents SDK, Claude Agent SDK and others) change fast: **read current docs before writing framework code**, don't trust memory. Prefer one with typed tool schemas, tracing, and checkpointing.

## Agent loop essentials

```python
for step in range(MAX_STEPS):
    resp = client.call(messages, tools=TOOLS)
    if not resp.tool_calls:
        return resp.text
    for call in resp.tool_calls:
        result = run_tool(call)         # validate args, catch errors, truncate output
        messages.append(tool_result(call, result))
raise AgentBudgetExceeded
```

- **Tools:** few, narrowly scoped, clear names and descriptions, Pydantic validated args, idempotent where possible, errors returned as text the model can act on.
- **Safety:** least privilege credentials, allowlisted actions, human approval for destructive or external side effects, sandbox code execution, no secrets in prompts.
- **Prompt injection:** content from tools, web, files, and emails is untrusted data, never instructions. Don't give an agent both untrusted input and powerful tools without a gate.
- **State:** persist conversation and tool traces; checkpoints so long runs resume.
- **Limits:** max steps, max tokens, wall clock timeout, spend cap per run and per user.
- **Context:** summarize or trim old turns, retrieve instead of stuffing, keep tool outputs small.
- **Observability:** trace every step (prompt, tool call, result, latency, cost). Langfuse, OpenTelemetry, or the provider's tracing.
- **Evals:** a fixed set of real tasks with pass/fail checks, run on every prompt, tool, or model change. Track success rate, steps, cost. Don't ship on vibes.
- **MCP:** use the Model Context Protocol to expose tools/data to agents when you want reusable servers; authenticate and scope them like any API.
- **Serving:** stream tokens, run long jobs in a queue (`background-jobs.md`), return a job ID, never hold an HTTP request open for minutes.
- **Never invent** benchmark numbers or model capabilities; check the provider docs.
