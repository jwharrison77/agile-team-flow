# UX Spec: Export expenses as CSV

**Spec for ticket version:** Requirements current as of 2026-12-09. Reflects all decisions through 2026-12-09.
**Artifact type:** Interactive

All copy is referenced by ID (C1 to C8). It was approved by the Product Owner on 2026-12-09 (D4) and the approved text lives in the User Facing Copy section of `ticket.md`, which is the source to build from. This spec does not reword any of it and asks for no new copy.

## Scope

**Touched**
- Main expense list: one new secondary button (C1) in the list header.
- One new dialog, the export dialog: title and helper text, Start Date and End Date fields, one message area, Cancel and Download CSV (all C5, plus C2, C3, C4, C6, C7).
- One toast on the expense list after a successful download (C8), using the product's existing toast.

**Not touched**
- The expense list itself: its filters, sorting, empty state, and row content. The list's existing empty state gets no new copy.
- Any settings, history, or notification surface. Nothing is recorded or sent (Rules 21, 27).
- The file contents (columns, formats, row order, file name pattern). Rules 12 to 20 and 23 change the file, not the screens.
- Any mobile app. The product has none (Rule 3); "mobile" in this spec means a phone's web browser.

**Components reused** (⚠️ Assumption: `design-system.md` has no component inventory yet, so these are the neutral defaults it names, and the product is assumed to have them)
- Secondary button, primary button, modal dialog, native date input with visible label, inline field error, inline message banner (info, warning, danger), toast.
- Nothing new is invented. If the product has no inline banner, use its inline field error style with the matching icon at the dialog level.

## User Flow

1. User is on the main expense list and selects **Export My Expenses** (C1) → the export dialog opens; focus moves to Start Date.
2. Dialog shows the C5 title and helper text, and both dates prefilled from the 1st of the current month through today (Rule 7).
3. User keeps the dates or changes them → if End Date is before Start Date, or a field is empty, an inline field error shows (C6). No export runs while a date is invalid.
4. User selects **Download CSV** → within 100 ms the button switches to its in progress state (C4); date fields become read only; Cancel stays available.
5. The product counts the expenses in the range before any file is sent (Rule 28), so exactly one outcome happens:
   - **1 to 10,000 expenses** → the file downloads right away (Rule 21); the dialog closes; focus returns to Export My Expenses; toast C8 names the downloaded file (Rule 30).
   - **0 expenses** → no file; the dialog stays open with the dates kept; info message C2 shows (Rule 24).
   - **More than 10,000** → no file, not even a partial one; the dialog stays open with the dates kept; warning message C7 shows (Rule 22).
   - **Failure** → no file; the dialog stays open with the dates kept; error message C3 shows (Rule 25). Retry is selecting Download CSV again.
6. From any non success outcome, the user edits a date (the message clears) and selects Download CSV again. No restart needed.
7. **Cancel while the export is running** (Cancel, Escape, or the dialog's close control) → the export stops, no file downloads then or later (Rule 29), the dialog closes, and focus returns to Export My Expenses. No toast shows.
8. **Cancel before or after an attempt** → the dialog closes, nothing downloads, focus returns to Export My Expenses. The next time the dialog opens it is prefilled with this month again (Rules 5 and 7).

## Screens and States

### Screen 1: Main expense list

| State | What the user sees | What they can do | Law of UX |
|---|---|---|---|
| Default | Secondary button with a decorative download icon and the visible C1 label, in the list header on the right, next to the existing primary action (⚠️ Assumption: the header has one, such as an add expense button). Kept apart from the list filters. | Select it to open the export dialog. | Von Restorff: secondary style so the existing primary action stays the one thing that stands out. Proximity: grouped with page level actions, not filters, so it does not suggest list filters shape the file (Rule 9). Jakob's Law: export actions conventionally sit at the top right of a list. |
| Empty (no expenses at all) | The list's existing empty state, unchanged. Export My Expenses stays visible and enabled (Rule 24). | Open the dialog; selecting Download CSV gives C2. | Jakob's Law: controls do not appear and disappear with data. |
| Loading (list still loading) | Button visible and enabled; it does not depend on list data. | Open the dialog. | Doherty Threshold: no waiting on unrelated data. |
| Error (list failed to load) | The list's existing error state. Button stays enabled; any export failure appears as C3 inside the dialog. | Open the dialog. | Cognitive Load: one place for export errors. |
| Success | After a download: toast C8 in the product's usual toast position; focus is back on Export My Expenses. | Continue on the list, or export again. | Peak End Rule: a clear finish that names the file. |
| Disabled | Never disabled (Rule 24). | | |
| Permission limited | Managers and admins who can see other people's expenses see the same button. "My" in C1 and the C5 helper text set the own expenses expectation (Rule 1). No role is blocked (Rule 4). | Export their own expenses only. | Cognitive Load: the label sets the expectation before they select it. |

### Screen 2: Export dialog

| State | What the user sees | What they can do | Law of UX |
|---|---|---|---|
| Default (choosing a range) | Modal with the C5 title and helper text. Start Date and End Date (C5 labels), side by side on desktop, prefilled from the 1st of this month through today. Empty message area above the buttons. Cancel and Download CSV (primary) at the bottom right. | Change dates, Download CSV, Cancel, Escape. | Tesler's Law: the default range is filled in, so most users only press one button. Hick's Law: one primary action, two fields, nothing else. Jakob's Law: native date inputs open the platform's own picker. |
| Invalid range | C6 directly below End Date when it is before Start Date, or the matching C6 required variant below whichever field is empty. Error icon, danger border, `aria-invalid`. Fields stay editable. | Fix the date; the error clears as soon as the range is valid. Selecting Download CSV while invalid runs nothing and moves focus to the first invalid field. | Cognitive Load: the error sits on the field to fix. Proximity. |
| Loading (export in progress) | Download CSV shows a spinner and the C4 short version. The button is `aria-disabled` and ignores further presses, so no duplicate exports. Date fields read only. Cancel enabled. | Wait, or Cancel to stop the export (Rule 29). | Doherty Threshold: feedback within 100 ms of the press. Fitts's Law: Cancel stays in the same place, next to the button just pressed. |
| Empty range (0 expenses) | Info banner C2 in the message area, info icon, neutral styling (nothing went wrong). Dates kept. Appears instead of a file, never after one starts (Rule 28). | Change dates (banner clears), Download CSV again, Cancel. | Cognitive Load: dates are kept so the user only adjusts. |
| Over 10,000 | Warning banner C7 in the same message area, warning icon and color. Dates kept. Fields are not marked invalid, because the dates themselves are fine. Appears instead of a file, never after one starts (Rule 28). | Shorten the range (banner clears), Download CSV again, Cancel. | Similarity: C2, C7, and C3 always appear in the same place in the same shape. Cognitive Load: no restart. |
| Error (export failed) | Danger banner C3 in the same message area, error icon, danger color. Dates kept. No separate retry button. | Download CSV again, change dates, Cancel. | Hick's Law: one way to retry, the action they already used. |
| Success | Dialog closes as the file downloads. Toast C8 shows on the list (Screen 1, Success). | | Peak End Rule. |
| Disabled | Only the in progress lock above. Download CSV is never visually disabled for invalid dates, because a disabled button cannot be focused and does not say why. | | Accessibility floor (Understandable, Operable). |
| Permission limited | Same as default. The C5 helper text states that only the user's own expenses are included, without mentioning other people. | | Cognitive Load. |

### Success confirmation (C8)

Required, because a screen reader user who heard C4 otherwise hears nothing when the dialog closes, phone browser download indicators are easy to miss, and naming the file tells users what to look for. Constraints:
- Uses the existing toast component with a polite announcement.
- Shows only after the file has been handed to the browser.
- The `{file_name}` value is the exact downloaded file name (Rule 30); the fallback is used in full only if the name is unavailable.
- Stays visible at least 5 seconds, pauses while hovered or focused, has a dismiss control, and carries no action button.

## Validation

| Field | Rule (from ticket BR #) | When it shows | Copy slot |
|---|---|---|---|
| Start Date | Required: a range needs a start (Rule 5) | On blur if empty, and on Download CSV if empty | C6 required variant (start) |
| End Date | Required (Rule 5) | On blur if empty, and on Download CSV if empty | C6 required variant (end) |
| End Date | On or after Start Date. Equal dates are a valid single day range (Rules 8 and 23) | When both fields have values and End Date is earlier, checked on blur of either field and on Download CSV. If a Start Date change makes the range invalid, the error appears on End Date. Clears as soon as the range is valid. | C6 |
| Range size | More than 10,000 expenses in the file (Rule 22) | Result after Download CSV, before any file (Rule 28) | C7 |
| Range content | 0 expenses (Rule 24) | Result after Download CSV, before any file (Rule 28) | C2 |

No validation on future dates: the inputs set no maximum (Rule 5).

## Responsive Behavior

Breakpoint: ⚠️ Assumption 640 px, since `design-system.md` defines none. Desktop and phone web browser use the same component and the same states (Rule 3, AC "every state behaves the same").

**Desktop (640 px and up)**
- Export button in the list header, right side, label and icon visible.
- Dialog centered, max width about 480 px. Date fields side by side. Buttons right aligned: Cancel, then Download CSV.

**Phone web browser (below 640 px)**
- Export button stays in the list header with its visible label. If the header row is too narrow, it wraps to its own row under the page title. It never collapses to icon only or moves into an overflow menu (C1 placement note in the ticket).
- Same dialog, full width with 16 px side margins. Date fields stack (Start Date above End Date). Buttons stay in one row, each half width, in the same DOM order as desktop, so focus order is identical at every size.
- Native date inputs so the phone shows its own picker (Jakob's Law).
- No sticky footer: the dialog body scrolls as one, so the on screen keyboard or picker never hides the focused field or the message area.
- The file is handed to the phone's browser, which saves or offers it in its usual way. C8 confirms without saying where the file went.

**Zoom and text size:** at 400% zoom (320 px wide) the phone layout applies; at 200% text size buttons grow in height and wrap their row rather than truncating labels. Banner text wraps; nothing is clipped.

## Accessibility Annotations

- **Focus order:**
  - List: Export My Expenses sits in normal tab order with the other header actions.
  - Opening the dialog moves focus to Start Date. Tab order inside: Start Date, End Date, Cancel, Download CSV, then the existing close control if the modal has one, matching visual order. Focus is contained in the open dialog; Escape, Cancel, and close always exit, including while the export is running.
  - Download CSV with an invalid date: focus moves to the first invalid field.
  - Empty, over 10,000, and failure outcomes: focus stays on Download CSV; the message is announced.
  - Success, Cancel (at any point), Escape, close: the dialog closes and focus returns to Export My Expenses.
- **Labels and accessible names:**
  - Export button: the visible C1 text is the accessible name; the icon is `aria-hidden`.
  - Dialog: `role="dialog"`, `aria-modal="true"`, `aria-labelledby` the C5 title, `aria-describedby` the C5 helper text, so the own expenses rule is read on open.
  - Date fields: visible `<label>` each (C5), native `<input type="date">`, `required`.
  - Field errors: `aria-invalid="true"` and `aria-describedby` pointing to the C6 text.
  - Banners: icon `aria-hidden`; the text carries the meaning, so color is never the only signal.
  - In progress button: `aria-disabled="true"` and `aria-busy="true"`; it keeps focus.
- **Announcements (live regions):**
  - One message area inside the dialog, present and empty from the moment the dialog opens, so insertions are announced.
  - C4: polite status. Visible text is the C4 short version; the announced text is the C4 full version.
  - C2: polite status.
  - C7 and C3: assertive (`role="alert"`), since the user must act.
  - C6: announced once when it appears on blur; on Download CSV, moving focus to the field reads it through `aria-describedby`.
  - C8: polite, through the toast component.
  - Cancel during an export: no announcement; the dialog closing and focus returning to Export My Expenses is the feedback. No new copy needed.
  - Banners clear silently when the user edits a date.
- **Contrast notes:**
  - Secondary button text Primary #4F46E5 on Surface #FFFFFF passes 4.5:1. White text on the Primary button passes 4.5:1.
  - Banner and field error text use Text #0F172A on a tint light enough to keep 4.5:1; status icons and the 4 px status edge reach 3:1 against the tint. Warning #B45309 and Danger #B91C1C pass on white; confirm against the final tint.
  - Focus ring at least 3:1 against Surface and Background.
- **Target sizes:** Export My Expenses, Download CSV, Cancel, close, toast dismiss, and the date inputs are at least 44 by 44 px (design system minimum), with at least 8 px between adjacent targets.
- **Reduced motion:** with `prefers-reduced-motion`, the dialog and toast appear without slide or fade and the spinner becomes a static busy icon; the C4 text carries the state either way.

## Copy Slots

All approved (D4). Build from the User Facing Copy section of `ticket.md`, including fallbacks and the C6 required variants. No new slots.

| C# | Where | Must communicate | Max length |
|---|---|---|---|
| C1 | Secondary button, list header, desktop and phone web browser | Starts an export of the user's own expenses | 20 characters |
| C5 | Dialog title, helper text, Start Date and End Date labels, Download CSV, Cancel | What the dialog does; only own expenses; dates are set to this month and can be changed; the primary button downloads the file now | Title 30, button labels 14 each |
| C4 | Short version inside Download CSV; full version announced only | The export is running | Short 12 characters |
| C2 | Info banner, dialog message area | No expenses in this range, no file, choose different dates | About 140 with dates |
| C7 | Warning banner, dialog message area | The 10,000 limit, no file, choose a shorter range | About 180 with dates |
| C3 | Danger banner, dialog message area | Export failed, no file, retry with Download CSV | About 100 |
| C6 | Inline error under End Date; required variants under the empty field | What is wrong with the date and how to fix it | About 90 |
| C8 | Toast on the expense list after a successful download | The export finished, with the exact file name; no location, no later promise | About 100 with the file name |

## Tradeoffs and Flags

**Confirmed rules this spec relies on.** These are now rules in the ticket, and the spec already matches them:
- Every role that sees the list gets the export button (Rule 4).
- Future dates are allowed, so the date inputs set no maximum (Rule 5).
- The range includes both dates, so a single day range is valid (Rules 8 and 23).
- Only the dialog date range decides the file. List filters are ignored, and the dialog does not mention them (Rule 9). The button sits with page actions, away from the filters, so it does not suggest filters shape the file.
- The 10,000 limit counts only the user's own, non deleted expenses in the range (Rule 22). C7 shows the same way regardless.
- The file name pattern (Rule 23) is what C8 shows.
- "Today" for the prefilled dates is the product's existing today for that user, else the device date, and the current month is the month containing that today (Rule 7). This sets the prefilled End Date, and on the 1st of a month the prefilled Start Date (User Flow step 2, dialog Default state). Layout, states, and approved copy are unchanged; C5 says "set to this month", which stays true.
- The prefilled dates are set when the dialog opens and do not change while it stays open, for example past midnight (Rule 7, carried in the ticket as ⚠️ Assumption). The user can always change them, so no extra state or announcement is needed.
- The file reflects expenses as of the moment Download CSV is selected (Rule 31). This affects file contents only; the Loading state needs no change and no copy is added about later edits.

⚠️ Assumption: the product has a secondary button, modal dialog, native date input, inline banner, and toast (no component inventory in `design-system.md`).
⚠️ Assumption: 640 px breakpoint.
⚠️ Assumption: the list header has an existing primary action, and the export button sits next to it as secondary.

❓ Gap: No product screens or component references in this repo, so placement in the list header and the toast position could not be checked against the real product.
