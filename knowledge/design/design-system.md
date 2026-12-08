# Design System

Replace the placeholders with your product's real tokens and patterns. The ux-ui agent and the prototype build both follow this file. Until it is filled in, they use the neutral defaults below and flag ⚠️ Assumption.

## Tokens

| Token | Value | Notes |
|---|---|---|
| Primary | #4F46E5 | Buttons, links, active states (passes 4.5:1 on white) |
| Primary hover | #4338CA | |
| Background | #F8FAFC | |
| Surface | #FFFFFF | Cards, modals |
| Text | #0F172A | Body |
| Text muted | #475569 | Secondary text (passes 4.5:1 on white) |
| Border | #CBD5E1 | |
| Success / Warning / Danger | #15803D / #B45309 / #B91C1C | Always paired with an icon or label, never color alone |

## Typography

- Headings: [font], body: [font]. Default: system UI stack.
- Base size 16px, line height 1.5.

## Spacing and shape

- 4px base grid. Radius 8px on cards and inputs, 999px on pills.

## Interaction

- Minimum target: 44 by 44 px (stricter than WCAG 2.2 AA's 24px, chosen for touch).
- Visible focus ring on every interactive element.
- Destructive actions get stronger treatment and clear consequence text; do not confirm every low risk action.
- Empty states say what this is, why it is empty, and what to do next.
- Respect `prefers-reduced-motion`.

## Components in use

List the components your product already has (buttons, modals, tables, toasts, form fields) and link to examples. The ux-ui agent reuses these before inventing anything.
