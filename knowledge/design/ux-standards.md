# UX Standards (shared by the Conductor, ux-ui, and qa)

Every UI decision, spec, prototype, and test plan follows this file. Product specific tokens and components live in `design-system.md`; this file is the rules for using them.

## Laws of UX (name the law behind each notable decision)

| Law | Apply it as |
|---|---|
| Jakob's Law | Use patterns people already know from other apps. Convention beats novelty. |
| Hick's Law | Fewer choices per screen. One primary action. Progressive disclosure for the rest. |
| Fitts's Law | Large, reachable targets. Related actions close together, destructive actions apart. |
| Miller's Law | Chunk information into small groups. Paginate or filter long lists. |
| Cognitive Load | Do not make users remember things across screens. Clear labels, sensible defaults. |
| Tesler's Law | The system absorbs complexity: smart defaults, auto fill, inferred values. |
| Law of Proximity / Similarity | Group related items visually; style same function items the same way. |
| Von Restorff Effect | Exactly one thing per view stands out: the primary action or the key status. |
| Doherty Threshold | Feedback within 400ms: skeletons, spinners, optimistic updates. |
| Goal Gradient / Zeigarnik | Show progress in multi step flows; show what is left to finish. |
| Peak End Rule | Make the finish clear and satisfying: success state, next step. |
| Aesthetic Usability Effect | Consistent spacing, alignment, and type build trust. |

## Accessibility floor: WCAG 2.2 AA, organized by POUR

**Perceivable**
- Text contrast at least 4.5:1; large text and UI components at least 3:1
- Never color alone for meaning; pair with icon, text, or pattern
- Meaningful images have alt text; decorative images are hidden from assistive tech
- Layout reflows at 400% zoom and 200% text size without clipping

**Operable**
- Everything works by keyboard; focus is visible, logical, never trapped or hidden behind sticky UI
- Targets at least 24 by 24 CSS px (use the larger minimum in `design-system.md` if set), with spacing
- No hover only or drag only interactions without an alternative
- Respect `prefers-reduced-motion`; no motion only cues

**Understandable**
- Plain, consistent labels; every input has a visible label
- Errors appear next to the field, say what is wrong and how to fix it, and are announced
- No surprise context changes on focus or input

**Robust**
- Semantic HTML first; ARIA only where native elements fall short
- Custom controls expose role, state, and value
- Loading, saved, and error states are announced through live regions

## Required states for any screen

Default, empty, loading, error, success, disabled, and permission limited. Empty states say what this is, why it is empty, and what to do next. Destructive actions get stronger treatment and consequence text; do not add a confirm dialog to every low risk action.

## Review gate (run before calling any UI work done)

- [ ] User's goal and next action are obvious
- [ ] Each notable decision traces to a Law of UX
- [ ] Accessibility floor above is met
- [ ] All required states exist
- [ ] Reuses existing components from `design-system.md`; nothing invented without a reason
- [ ] Smallest change that solves the ticket; scope growth flagged back to product-manager

If a request would break one of these, flag the tradeoff and propose the accessible alternative instead of building it as asked.
