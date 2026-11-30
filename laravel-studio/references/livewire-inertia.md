# Livewire and Inertia

Check the installed major versions and read current docs; syntax and attributes differ between versions.

## Livewire

**Mental model:** a PHP class with public state, rendered server side, updated through AJAX. Public properties and action methods are callable from the browser, so treat them like request input.

- **Authorize and validate inside every action method.** Mounting authorization alone isn't enough.
- Lock identifiers (`#[Locked]`) and never trust a public property for permissions or ownership. Re-fetch the model by ID and authorize it.
- Keep large data out of public properties (they serialize to the page). Use computed properties (`#[Computed]`) and pagination (`WithPagination`).
- `wire:model` is deferred by default in recent versions; use `.live` (with `.debounce`) only where needed. Check the current default for your version.
- Loops need `wire:key`. Loading states with `wire:loading`. Confirm destructive actions.
- File uploads: `WithFileUploads`, validate type and size, move to a real disk.
- Small, focused components; communicate with events (`dispatch`, `#[On]`), not parent reach.
- Forms: Livewire form objects for validation and reuse.
- Tests: `Livewire::test(Component::class)->set(...)->call(...)->assertHasErrors(...)`.
- Slow? Check payload size, number of round trips, N+1 in `render()`, and `wire:poll` frequency.

## Inertia (Vue or React)

- Controllers return `Inertia::render('Page', [props])`. Props are visible in page source: **never pass secrets or whole models**. Use Resources/arrays with only needed fields.
- Heavy props: lazy/deferred or optional props so the first paint is fast.
- Shared props in `HandleInertiaRequests`: minimal (auth user basics, flash, permissions flags).
- Forms: the `useForm` helper; validation errors arrive automatically from Laravel.
- Authorize on the server for every action; send boolean `can` flags to the UI only for display.
- Links: use Inertia `<Link>` so navigation stays SPA style; named routes via Ziggy if used.
- SSR only if SEO needs it; otherwise skip.
- Asset versioning is handled by Vite; make sure deploys rebuild assets.
- Tests: `assertInertia(fn (Assert $page) => $page->component('Orders/Index')->has('orders', 3))`.

## Choosing between them

Livewire: PHP team, forms and dashboards, less JS tooling. Inertia: team already strong in Vue/React, rich client interactions, reusable component libraries.
