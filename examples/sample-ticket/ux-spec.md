# UX Spec: Export expenses as CSV

**Spec for ticket version:** 2026-12-02
**Artifact type:** Interactive

## Scope
Touches the Expenses page header and adds one dialog. Nothing else on the page changes.

## User Flow
1. User selects **Export CSV** in the Expenses page header → dialog opens with focus on the start date.
2. User keeps or changes the dates → selects **Export CSV** in the dialog.
3. Export is prepared → file downloads, dialog closes, success toast appears, focus returns to the header button.

## Screens and States
| Screen | State | What the user sees | What they can do | Law of UX |
|---|---|---|---|---|
| Expenses header | Default | Secondary button "Export CSV" beside the primary "Add expense" | Open the dialog | Jakob's Law: export sits where other apps put it. Von Restorff: "Add expense" stays the one standout action |
| Export dialog | Default | Title, start date, end date (prefilled with this month), Cancel, primary Export CSV | Change dates, export, cancel | Tesler's Law: sensible default range so most users just click once. Hick's Law: two fields, two buttons |
| Export dialog | Invalid range | Field error under the end date or the future date; Export disabled until fixed | Fix the date | Errors next to the field (WCAG 3.3.1) |
| Export dialog | Loading | Export button shows a spinner and "Preparing", fields disabled | Wait or cancel | Doherty Threshold: feedback within 400ms |
| Export dialog | Empty | Inline message C2 above the buttons; dialog stays open | Change dates or cancel | Peak End: a clear next step instead of a blank file |
| Export dialog | Error | Inline message C5; dates kept; Export enabled | Try again | Recoverable errors |
| Expenses page | Success | Toast C4 for 6 seconds, dismissible | Continue | Peak End: clear finish |

Disabled and permission limited states: not applicable (every signed in user can export their own expenses).

## Validation
| Field | Rule (from ticket BR #) | When it shows | Copy slot |
|---|---|---|---|
| End date | Not before start date (BR 3) | On blur and on Export | Uses the design system's standard date error |
| Either date | Not in the future (BR 3) | On blur and on Export | Uses the design system's standard date error |

## Responsive Behavior
- Under 640px the dialog becomes a full width bottom sheet; date fields stack.
- Buttons are full width on mobile, Export on top (thumb reach, Fitts's Law).

## Accessibility Annotations
- Focus order: start date, end date, Cancel, Export CSV. Focus is trapped in the dialog while open; Escape closes it and returns focus to the header button.
- Labels: visible labels "Start date" and "End date"; dialog has an accessible name from its title.
- Announcements: C3 announced politely when export starts; C2, C5 and field errors announced when they appear; C4 toast is a polite live region and stays long enough to read (6s, dismissible, pauses on hover and focus).
- Contrast: secondary button border and text meet 3:1 and 4.5:1 against the header background.
- Target sizes: all buttons at least 44px tall.
- Reduced motion: no slide animation for the bottom sheet when reduced motion is on.

## Copy Slots
| C# | Where | Must communicate | Max length |
|---|---|---|---|
| C1 | Header button and dialog primary button | The action exports a CSV | 14 |
| C2 | Dialog, empty state | No expenses in the range; suggest changing it | 70 |
| C3 | Screen reader announcement | Export has started | 30 |
| C4 | Toast | Export finished and where to find it | 40 |
| C5 | Dialog, error state | It failed, the dates are kept, try again | 70 |

## Tradeoffs and Flags
⚠️ Assumption: the design system's date picker is already accessible; QA should confirm keyboard entry works.
Added C5 and the in progress announcement: the ticket draft had no feedback while the export runs, which would fail WCAG status messages (4.1.3).
