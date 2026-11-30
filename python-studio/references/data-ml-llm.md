# Data, ML, and LLM work

## Pandas and data pipelines

- Vectorize; avoid `iterrows` and row wise `apply`. Specify dtypes on read. Use `category` dtype for repeated strings.
- Large data: chunked reads, Parquet over CSV, DuckDB or Polars when pandas runs out of memory or time.
- Never mutate silently: avoid chained assignment, use `.loc`, copy deliberately.
- Validate at ingestion (`pandera` or Pydantic). Log row counts before and after each step.
- Pipelines: pure functions per step, idempotent outputs, reruns safe. Orchestrate with Prefect, Dagster, or Airflow only when scheduling and lineage justify it.
- Reproducibility: seed RNGs, pin versions, version datasets.

## ML

- Split before any fitting. Fit scalers/encoders on train only (no leakage). Use `Pipeline` + `ColumnTransformer`.
- Pick the metric from the business cost (precision/recall, PR-AUC for imbalance), establish a dumb baseline first.
- Cross validation appropriate to data (time series split for temporal data, group k-fold for grouped).
- Report uncertainty and error analysis, not a single number. Never invent benchmark figures.
- Serve models behind a thin API; load once at startup; version the artifact; log inputs and predictions for drift.

## LLM integration

- Use the provider SDK. Check current docs for model names and params, they change.
- Structured output: define a Pydantic schema, use native structured output or tool calling, validate, retry on failure.
- Keep prompts in versioned files, not scattered strings. Separate system, context, and user input. Treat retrieved text and user text as untrusted (prompt injection).
- Streaming for chat UIs. Timeouts, retries with backoff, and token/cost limits on every call. Cache where inputs repeat.
- RAG: chunk by structure, store metadata, hybrid search (BM25 + vectors) plus rerank, cite sources, evaluate retrieval separately from generation.
- Agents: small tool set, clear schemas, step limits, human approval for side effects, full trace logging.
- Evals: a fixed test set of real cases, scored automatically where possible, run on every prompt or model change.
- Secrets in env, never in prompts or logs. Redact PII before sending when required.
