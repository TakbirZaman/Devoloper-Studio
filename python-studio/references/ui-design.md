# UI design rules

Apply whenever you ship a page, dashboard, admin, or template, in Jinja, Django, HTMX, or Streamlit.

If the `fullstack-studio` skill is installed, also read its `references/landing-page-design.md` for marketing pages and `references/unslop.md` for UI that looks AI made. Those win on conflict.

## Rules

- One typeface per project. No italics, nothing heavier than bold. Good defaults: Geist, Manrope, Poppins. Avoid Inter, Roboto, Arial as the "designed" choice.
- Use a spacing and type scale (Tailwind's or an 4/8px grid). No random pixel values.
- Consistent radius; nested radius = outer minus gap.
- Flat surfaces, subtle borders. No decorative gradients, glows, or emoji as icons.
- Icons from one set (Phosphor, Solar, Iconamoon, or Lucide).
- Copy: plain, specific, no filler. No fake testimonials, stats, logos, or prices. Use marked placeholders like `{{price}}`.
- Every interactive element has hover, active, focus, disabled, loading states. Every data view has empty and error states.
- Contrast 4.5:1 body text, 3:1 large text and UI parts. Visible focus rings. Labels tied to inputs. Keyboard reachable.
- Tables and lists: sticky headers when long, pagination, sensible column widths, right aligned numbers.
- Responsive: check at 390px wide before calling it done. No horizontal page scroll.
- Forms: inline validation messages, preserve input on error, disable the submit while loading.

## Check

Open the page in a real browser (Playwright MCP if connected), at desktop and 390px, tab through it, trigger an error state.
