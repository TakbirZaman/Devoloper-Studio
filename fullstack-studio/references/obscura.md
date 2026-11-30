# Obscura (headless browsing)

Obscura is a local headless browser CLI for fetching real pages, rendering
JavaScript, capturing screenshots, and driving CDP — the "prove it in a real
browser" step for web work.

## Build variants

Build/refresh the local binary per its repository instructions before first
use. Verify it runs with a version check; if it is missing, say so in one
line and fall back to plain HTTP fetches or Playwright MCP, clearly labeled
as the fallback.

## Fetch, evaluate, and capture

- **Fetch with rendering** — for pages where content arrives via JS, fetch
  after render rather than scraping raw HTML.
- **Evaluate** — run JS in the page context when a value must be computed
  client-side (session tokens, computed layout values).
- **Screenshots** — capture full-page and viewport shots to verify visual
  behavior; compare before/after states in UI work.
- **Viewport discipline** — set the real viewport (e.g. 390px mobile) before
  judging layout.

## Drive CDP

For flows the high-level commands can't express (network interception,
headers, geolocation, auth scenarios), open a CDP session and script the
protocol directly. Close sessions cleanly; leaked sessions keep browsers
alive.

## Stealth browsing

Stealth mode exists for accessing content you are authorized to see when
automation is otherwise blocked. Use it responsibly: respect terms of
service, robots.txt, rate limits, and applicable law. Never use it to evade
authentication, scrape personal data without permission, or circumvent
access controls you are not entitled to bypass.

## Set expectations accurately

Report what was actually done: "rendered in headless Chromium at 390px and
captured screenshots" vs "fetched raw HTML". Never claim a browser check that
did not run.
