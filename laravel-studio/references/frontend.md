# Frontend overview

Match what the project already uses (check `composer.json` and `package.json`). If choosing:

| Situation | Pick | Read |
|---|---|---|
| Server rendered, forms, dashboards, PHP only team | Blade + Livewire | `livewire-inertia.md` |
| Rich SPA feel, team knows Vue or React | Inertia | `livewire-inertia.md` |
| Internal admin or back office, fast | Filament | `filament.md` |
| Separate SPA/mobile consuming an API | Sanctum + any frontend | `api-design.md` |
| Live updates | Reverb + Echo | `realtime.md` |

## Blade

- Components (`<x-button>`) over includes. Anonymous components for simple UI.
- `{{ }}` escapes. `{!! !!}` only on sanitized HTML.
- No queries or business logic in views. Pass ready data.
- `@csrf`, `@method`, `@can`, `@auth`, `@error`, `old()`.
- Pagination: `{{ $items->links() }}` with the right Tailwind view.

## Vite and assets

- `@vite([...])`, Tailwind via Vite, hashed builds in production.
- Build in CI (`npm ci && npm run build`), not on the server when possible.
- Don't commit `public/build` unless your deploy flow requires it.
- Images: optimize, lazy load, set width/height to avoid layout shift.

## Quality

Follow `ui-design.md` for typography, spacing, states, and accessibility.
