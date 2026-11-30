# Figma design work

Design systems live in Figma; code lives in the repo. This guide covers moving
in both directions without losing fidelity.

## Reading a Figma file

Use the Figma MCP when it is connected. If it is not, say so in one line and
ask for screenshots instead of guessing.

1. Resolve the file, then the page, then the **specific frames** — never work
   from a whole page of exploration frames.
2. Pull the tokens first: color variables, text styles, spacing constants, and
   corner radii. Map each one to the Tailwind config (or CSS variables) before
   writing a single component.
3. Read auto-layout direction, gaps, and padding as flex/grid with explicit
   values. Read variants and component properties as props.
4. Note every state the file defines: hover, pressed, focus, disabled, empty,
   error, loading. A state defined in Figma and missing in code is a bug.

## Design to code

- Translate component by component, starting from the smallest shared one.
- Keep Figma names and code names aligned (`PricingCard` in both), so review
  and future rounds can match them.
- When the design underspecifies something (a mobile layout, an error state,
  hover), state the assumption in one line, build the sensible default, and
  list the gaps at the end — do not invent a whole missing screen silently.
- Pixel values from the file win over taste, unless they break the spacing
  scale; flag the conflict instead of silently "fixing" it.

## Code to design

- Screenshots of built pages go back into the thread alongside the frame they
  implement, so differences are visible.
- When code changes a token (a color darkened for contrast), report the
  change so the Figma library can absorb it.

## Fonts

Figma uses the brand font when one is named. Otherwise match the code font
list from `SKILL.md`. Never silently swap the Figma brand font for a code
default.
