# Frontends for Python apps

Match what the project uses. If choosing:

| Situation | Pick |
|---|---|
| Server rendered pages with light interactivity | Jinja2 or Django templates + **HTMX** (+ Alpine.js for small client state) |
| Data app, internal dashboard, quick prototype | Streamlit, Gradio (ML demos), NiceGUI, or Reflex |
| Full SPA / mobile | separate React/Vue/Next frontend consuming the API (see `fastapi.md`, `django.md`) |

## Templates (Jinja2/Django)

- Autoescape on. `|safe` / `mark_safe` only on sanitized content.
- No queries or business logic in templates. Pass ready data from the view.
- Template inheritance with a base layout; partials for HTMX fragments.

## HTMX

- Return HTML fragments from endpoints (`hx-get`, `hx-post`, `hx-target`, `hx-swap`).
- CSRF token on non GET requests (`hx-headers` with the token).
- Detect `HX-Request` header to return a fragment vs a full page.
- Use `hx-indicator` for loading states, handle errors with `htmx:responseError` or an error fragment.
- Auth and authorization still enforced on every endpoint; hiding a button isn't security.

## Streamlit and similar

- Reruns the script on every interaction: cache expensive work (`st.cache_data`, `st.cache_resource`), keep state in `st.session_state`.
- Don't put secrets in code; use the framework's secrets mechanism or env.
- Fine for internal tools. For public, multi user, or auth heavy products move to a real web stack.

## UI quality

Follow `ui-design.md` for typography, spacing, states, and accessibility.
