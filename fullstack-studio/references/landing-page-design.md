# Landing page design

A landing page has one job: move a specific visitor to one action. Every
section either builds toward that action or gets cut.

## Structure that works

In this order, dropping sections that don't apply:

1. **Hero** — one promise, one proof point, one primary CTA (plus at most one
   secondary). The visual shows the product producing a result, not an
   abstract illustration.
2. **Social proof** — real logos or a short quote with a name and a number.
3. **How it works** — three steps maximum, each one sentence plus the UI
   detail that proves it.
4. **Features** — as outcomes. "Ship on Friday" not "supports CI/CD".
5. **Pricing** — usually three tiers with the intended tier visually anchored
   in the middle. Show the annual toggle when discounts exist.
6. **Objection handling / FAQ** — the questions that actually stop a purchase.
7. **Final CTA** — repeat the exact promise and button from the hero.

## Copy rules

- Name the job the product does in the headline. If the headline could sit on
  a competitor's site, it is not done.
- Outcomes over mechanisms in every section heading.
- Numbers come from the user. Never invent metrics, prices, testimonials, or
  customer logos — mark them `{{price}}`, `{{metric}}`, `{{customer quote}}`
  and say so in the response.
- No hype vocabulary ("revolutionary", "supercharge", "game-changing"). If a
  claim can't be verified, it gets a placeholder or gets cut.

## Visual system

- One typeface per project, at most two weights. Hierarchy from size and
  color, not from weight jumps.
- Everything on a 4px spacing grid; use only the project's type and radius
  scales. An inner radius equals the outer radius minus the gap between them.
- Surfaces stay flat. If a gradient appears anywhere, it is the hero heading
  and nothing else.
- One accent color, spent on the primary action and the one metric that
  matters. Everything else is neutral.
- Icons come from a single set (Phosphor, Solar, and Iconamoon are good
  picks), one size, one stroke weight, colored like their text.
- Body contrast at 4.5:1 minimum; large text and UI parts at 3:1.

## Interaction and states

- One primary and at most one secondary action per view.
- Every button and input has hover, focus-visible, loading, disabled, empty,
  and error states before the page is called done.
- Navigation stays quiet: logo, the minimum links, one button.

## Checks before done

- Render at 390px wide. Nothing below 11px, no horizontal scroll, the CTA
  reachable without pinch-zoom.
- Headlines wrap without hyphens or a single orphaned word.
- The page reads with images blocked — alt text and copy carry it alone.
