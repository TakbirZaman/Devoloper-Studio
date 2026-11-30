# UI design rules

Apply to any Blade page, Livewire view, Inertia page, or Filament customization.

If the `fullstack-studio` skill is installed, also read its `references/landing-page-design.md` for marketing pages and `references/unslop.md` for UI that looks AI made. Those win on conflict.

## Rules

- One typeface per project. No italics, nothing heavier than bold. Good defaults: Geist, Manrope, Poppins. Avoid Inter, Roboto, Arial as the "designed" choice.
- Tailwind spacing, type, and radius scales only. Nested radius = outer minus gap.
- Flat surfaces, subtle borders. No decorative gradients, glows, or emoji as icons.
- Icons from one set (Phosphor, Solar, Iconamoon, or Heroicons/Lucide).
- Copy: plain, specific, no filler. No fake testimonials, stats, logos, or prices. Use marked placeholders like `{{price}}`.
- Every interactive element has hover, active, focus, disabled, loading states. Every data view has empty and error states.
- Contrast 4.5:1 body text, 3:1 large text and UI parts. Visible focus rings. Labels tied to inputs. Keyboard reachable.
- Forms: inline validation, preserve old input (`old()`), disable submit while loading, show server errors near the field.
- Tables: pagination, sticky headers when long, right aligned numbers, empty state.
- Responsive: check at 390px wide before calling it done. No horizontal page scroll.

## Check

Open the page in a real browser (Playwright MCP, Dusk, or Pest browser tests), at desktop and 390px, tab through it, trigger a validation error.
