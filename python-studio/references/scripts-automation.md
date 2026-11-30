# Scripts, CLIs, scraping, automation

## CLIs

- `typer` (or `click`, `argparse` for zero deps). Subcommands, `--help` text, exit codes (0 ok, non zero on failure), stderr for errors, stdout for results.
- Make scripts importable: logic in functions, `if __name__ == "__main__": main()`.
- Dry run flag for anything destructive. Idempotent where possible.
- Config via env or a file, not hardcoded paths. `pathlib` throughout.

## HTTP clients

`httpx` with explicit timeouts, retries with backoff (`tenacity`), connection reuse, status checks (`raise_for_status`). Respect rate limits and `Retry-After`.

## Scraping

1. Check for an official API or a JSON endpoint first.
2. Respect `robots.txt`, terms of service, and rate limits. Identify with an honest User-Agent. Don't scrape personal data you have no right to.
3. Static HTML: `httpx` + `selectolax` or `BeautifulSoup`. JS rendered: Playwright.
4. Selectors by stable attributes, not brittle positional paths. Handle missing elements without crashing.
5. Cache raw responses, parse separately so parser fixes don't re-fetch.
6. Persist progress so a crash resumes.

## Scheduling

System cron or systemd timers for simple jobs, GitHub Actions schedules for repo tied jobs, Celery beat or Airflow for pipelines. Log start, end, counts, and failures. Alert on failure, not only success.

## Automation glue

Webhook receivers: verify signatures, return 2xx fast, enqueue the work, dedupe by event ID. Work with n8n or Zapier by exposing clean HTTP endpoints with auth and idempotency keys.

## Files and data

Stream large files, don't `read()` whole. Use `csv`/`pandas`/`openpyxl` correctly with encodings (`utf-8-sig` for Excel CSV). Write atomically (temp file then rename).
