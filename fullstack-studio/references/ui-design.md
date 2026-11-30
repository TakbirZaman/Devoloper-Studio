# UI polish: un-making generated-looking screens

AI-built UI fails in recognizable ways: everything glows, every label has an
emoji, spacing is whatever was typed that day, and the copy shouts. Fixing it
is a redline pass across the whole screen, one layer at a time.

## Audit first

Render or screenshot the screen, then list every tell you find, with its
location. Common tells:

- Hue gradients and glow on surfaces, gradient text, colored shadows, blob
  washes behind content
- Emoji used as icons or decorating labels
- One-off spacing values that break the 4px rhythm (`mt-[13px]`, `py-[11px]`)
- Uniform card grids, every card the same width and shape
- Uppercase letter-spaced labels, badges like "New ✨", exclamation marks
- Animations that loop for no reason: pulses, breathing glows, floating
  elements, `hover:scale`
- More than two font weights, italic emphasis, negative tracking on small text
- Placeholder-looking data (`12345`, `Test User`) and unverifiable claims

Then decide how much to change: if the screen is mostly sound, fix only what
the audit found. If it is heavy with tells, run the full pass sequence.

## Pick a direction before editing

Write it from the product, not from trends, in five short lines: what the
product does and for whom; two or three concrete character words; the material
or place it belongs to; one or two moments allowed to be visually rich; one
small signature detail. Everything else stays quiet so the rich moment reads.

## The passes, in order

1. **Spacing** — 4px grid everywhere; same things the same size; space inside
   a group smaller than space between groups; nav the densest region; delete
   one-off values.
2. **Color** — one neutral ramp for surfaces, borders, and text; one accent
   marking the primary action or the number that matters; semantic colors only
   for meaning; hairline borders; no hue gradients, glows, or washes.
3. **Icons** — a single icon set, one size and stroke, in the color of their
   text role; drop icons that add nothing.
4. **Copy** — plain statements of what it does for whom; short labels; no
   exclamation marks, hype words, or unverifiable claims; sentence case.
5. **Type** — two weights, hierarchy from size and color; sentence case
   labels; tabular numbers in one format; tracking only on display sizes.
6. **Layout** — real app proportions (sidebar 240–280, fluid content); the
   primary action alone in the hero; long headlines left-aligned.
7. **Details** — nested radii (inner = outer − gap), quiet meta text, keycaps
   for shortcuts, one main chart drawn with care and everything data-adjacent
   smaller and different in kind.
8. **Visuals** — delete decorative filler; earn richness from the product
   itself: a careful chart, real content, one strong scene on landing heroes.
9. **Motion** — remove anything that loops without meaning; keep transitions
   that explain a change (color, a small press, a menu rising a few pixels);
   name transitions instead of `transition-all`; one entrance on load.

## Check

Re-render and compare against the audit list; anything still present gets
fixed. Verify at 390px wide and with keyboard focus visible.
