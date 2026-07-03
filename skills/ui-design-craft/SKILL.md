---
name: ui-design-craft
description: Use when designing or building any user-facing interface — website, landing page, web app, mobile app, dashboard, HTML prototype — or when asked to make something look good, modern, or professional. (RU: дизайн сайта, лендинг, интерфейс, сделай красиво, современный вид, макет приложения.)
---

# UI Design Craft

## Overview

Default model output converges to the same generic page: centered hero, three
feature cards, purple gradient. Distinctive design is a set of *decisions made
before markup*, then executed as a system.

**Iron law: no markup until mood and one distinctive move are chosen and named.**

## Phase 1 — Decide (before any code)

1. **Mood** — 3 adjectives for how it should feel (e.g., "engineered, calm,
   premium" vs "loud, playful, street"). Every later choice is tested against
   them.
2. **One distinctive move** — the thing a visitor remembers: typography-led
   layout, aggressive color blocking, editorial grid, oversized numerals,
   monochrome + one accent. One move, committed fully — not five moves at 20%.
3. **Reference altitude** — name 1–2 real-world sites/apps in the same mood;
   borrow their *level of restraint*, not their layout.

## Phase 2 — Build as a system

| System | Rule |
|---|---|
| Type | Max 2 families. A real scale (e.g., 14/16/20/28/40/64), not ad-hoc sizes. Body ≥16px, line-height 1.5–1.7. |
| Spacing | One unit (4 or 8px); every gap is a multiple. Whitespace is a feature, not waste. |
| Color | Background/foreground pairs with WCAG AA contrast (≥4.5:1 body text); one accent doing one job (action). Neutrals do the rest. |
| States | Design hover, focus-visible, disabled, loading, empty, and error states — an interface is its states. |
| Responsive | Wide content scrolls in its own container; body never scrolls horizontally; touch targets ≥44px. |
| Dark mode | Real palette pass (not inverted); test both themes before calling it done. |

## Cliché blacklist

Purple-gradient hero on white cards · emoji as icons · lorem ipsum in
deliverables · three-equal-cards feature row by default · stock-photo hero with
overlay text · border-radius + drop shadow on literally everything · centering
every section.

## Red flags

- You started typing HTML/JSX before naming the mood.
- The design would look the same for a law firm and a skate shop.
- Only the happy state exists; empty/error states are unstyled afterthoughts.
- Accent color appears in 10 places doing 5 jobs.
