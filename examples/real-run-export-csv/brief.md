# Implementation Brief: Export expenses as CSV

Built from `ticket.md` (requirements current as of 2026-12-09, all decisions through 2026-12-09) and `ux-spec.md` (same version). If this brief and `ticket.md` ever disagree, `ticket.md` wins.

## Feature
Export expenses as CSV

## Lane
Maintenance (confirmed by the Product Owner and the Stakeholder / Project Manager, 2026-12-09)

## Product Objective
Users keep asking for a way to export their expenses as CSV, and the product has no expense export in any format today. This adds an export button to the main expense list so a user can download their own expenses for a date range as a general spreadsheet CSV, on desktop and in a phone's web browser.

## Business Rules

**Who and where**
1. Each user can export only their own expenses. The export never includes another person's expenses, even if the user can see other people's expenses elsewhere in the product.
2. The export starts from a button on the main expense list.
3. The export works on desktop and in a phone's web browser. The product has no mobile app, so there is no app version of this export.
4. Every user who can see the main expense list can use the export button. No role is blocked from exporting their own expenses.

**What goes in the file**
5. When the user starts an export, they choose a date range. The range defaults to this month (Rule 7). The user may choose dates in the future; nothing restricts them.
6. The file includes the user's expenses whose date on the expense (the same value shown in the Date column) falls inside the chosen range. The date the expense was created in the product does not matter.
7. The "this month" default runs from the 1st of the current month through today. "Today" is the date the product already treats as today for that user elsewhere (for example, the date it prefills on a new expense). If the product has no such convention, "today" is the date on the user's device. The current month is the month that contains that same "today".
8. The range includes both the start date and the end date.
9. Only the date range chosen in the export dialog decides which expenses go in the file. Any filters currently applied to the expense list, of any kind, are ignored by the export. The export dialog does not mention filters.
10. The file includes expenses in every status except deleted. Deleted expenses never appear. The file has no Status column; this is intended.
11. Receipts and attachments are not included in the file in any form.

**File layout**
12. The file has one header row followed by one row per expense.
13. The file has exactly these columns, in this order, with these header names: Date, Description, Category, Amount, Currency, Notes. No other columns appear, including custom fields and status.
14. Dates appear as YYYY-MM-DD (for example, 2026-12-09).
15. Amounts appear as numbers with no currency symbols.
16. Each expense shows its original amount and original currency only. There is no conversion to another currency.
17. The Currency column shows the three letter currency code, for example USD or EUR.
18. Amounts have exactly two decimal places, use a period as the decimal separator, and have no thousands separator, for example 1234.50. Refunds and other negative amounts start with a minus sign, for example -25.00. Two decimal places apply to every currency, including currencies that do not normally use them (1500 JPY appears as 1500.00).
19. Rows are ordered oldest first by the date on the expense. Expenses that share the same date may appear in any order among themselves.
20. When an expense has no category or no notes, that cell is left blank.

**Delivery**
21. When the chosen range has 10,000 expenses or fewer, the file downloads right away. A file is never prepared in the background or delivered later.
22. When the chosen range has more than 10,000 expenses, nothing is exported and no file downloads. The user is told the limit is 10,000 and to choose a shorter date range (C7). This applies on desktop and in a phone's web browser. The 10,000 count covers only the expenses that would go in the file (the user's own, non deleted expenses in the chosen range).
23. The file is named expenses-[start date]-to-[end date].csv, with both dates as YYYY-MM-DD, for example expenses-2026-12-01-to-2026-12-31.csv. A single day range repeats the same date, for example expenses-2026-12-09-to-2026-12-09.csv.
24. The export button is always available, including when the user has no expenses. If the chosen range contains no expenses, no file downloads and the user is told there is nothing to export in that range (C2).
25. If the export fails, no file downloads and the user is told it did not work and what to do next (C3).

**Records**
26. Exporting does not change any expense record.
27. Exports are not recorded in any audit or activity history.

**Timing, cancel, and confirmation**
28. The product knows how many expenses are in the chosen range before any file starts downloading. C2 and C7 appear instead of a file, never after a file has started downloading.
29. While an export is running, the user can cancel it. Cancelling stops the export, and no file downloads, then or later.
30. After a file downloads, the user sees an on screen confirmation that names the downloaded file (C8). The file name shown matches the real file name exactly.

**Changes during an export**
31. The file reflects the user's expenses exactly as they were at the moment the user selected Download CSV. An expense added, edited, or deleted after that moment (on this device or another) is not reflected in that file; the change appears in the next export. An expense deleted after that moment still appears in that file as it was. An expense edited after that moment appears with its values from that moment.

## UX Requirements

### Surfaces
- Main expense list: one new secondary button (C1) in the list header, right side, next to the existing primary action and kept apart from the list filters.
- One new modal dialog: C5 title and helper text, Start Date and End Date fields, one message area above the buttons, Cancel and Download CSV (primary).
- One toast on the expense list after a successful download (C8), using the product's existing toast.
- Reuse existing components only: secondary button, primary button, modal dialog, native date input with visible label, inline field error, inline message banner (info, warning, danger), toast. If the product has no inline banner, use its inline field error style with the matching icon at the dialog level.

### Flow
1. User selects Export My Expenses (C1). The dialog opens and focus moves to Start Date.
2. Dialog shows C5 title and helper text, dates prefilled from the 1st of the current month through today (Rule 7).
3. If End Date is before Start Date, or a field is empty, an inline field error shows (C6). No export runs while a date is invalid.
4. User selects Download CSV. Within 100 ms the button switches to its in progress state (C4); date fields become read only; Cancel stays available.
5. The product counts the expenses before any file is sent (Rule 28). Exactly one outcome:
   - 1 to 10,000 expenses: file downloads; dialog closes; focus returns to Export My Expenses; toast C8 names the file.
   - 0 expenses: no file; dialog stays open with dates kept; info banner C2.
   - More than 10,000: no file, not even partial; dialog stays open with dates kept; warning banner C7.
   - Failure: no file; dialog stays open with dates kept; danger banner C3. Retry is Download CSV.
6. From any non success outcome, editing a date clears the message; selecting Download CSV again works without restarting.
7. Cancel while running (Cancel, Escape, or the dialog's close control): export stops, no file then or later, dialog closes, focus returns to Export My Expenses, no toast.
8. Cancel before or after an attempt: dialog closes, nothing downloads, focus returns to Export My Expenses. Next open is prefilled with this month again.

### States

**Main expense list**
| State | Behavior |
|---|---|
| Default | Secondary button with decorative download icon and visible C1 label |
| Empty (no expenses) | Existing empty state unchanged; button visible and enabled; Download CSV gives C2 |
| Loading | Button visible and enabled; does not depend on list data |
| Error (list failed) | Existing error state; button enabled; export failures appear as C3 in the dialog |
| Success | Toast C8; focus on Export My Expenses |
| Disabled | Never disabled |
| Permission limited | Managers and admins see the same button; exports their own expenses only |

**Export dialog**
| State | Behavior |
|---|---|
| Default | C5 title and helper, dates side by side on desktop, empty message area, Cancel and Download CSV bottom right |
| Invalid range | C6 below End Date when before Start Date, or the C6 required variant below the empty field; error icon, danger border, `aria-invalid`; clears as soon as valid; Download CSV while invalid runs nothing and moves focus to the first invalid field |
| Loading | Spinner and C4 short text in Download CSV; button `aria-disabled` and `aria-busy`, ignores further presses; dates read only; Cancel enabled |
| Empty range | Info banner C2, info icon, neutral styling; dates kept |
| Over 10,000 | Warning banner C7, warning icon and color; dates kept; fields not marked invalid |
| Error | Danger banner C3, error icon; dates kept; no separate retry button |
| Success | Dialog closes as the file downloads; toast C8 on the list |
| Disabled | Only the in progress lock. Download CSV is never visually disabled for invalid dates |
| Permission limited | Same as default |

C2, C7, and C3 always appear in the same message area in the same shape.

**Success toast (C8):** existing toast with polite announcement; shows only after the file has been handed to the browser; `{file_name}` is the exact downloaded name, fallback used in full only if unavailable; visible at least 5 seconds, pauses on hover or focus, has a dismiss control, no action button.

### Validation
| Field | Rule | When | Copy |
|---|---|---|---|
| Start Date | Required | On blur if empty, and on Download CSV | C6 required variant (start) |
| End Date | Required | On blur if empty, and on Download CSV | C6 required variant (end) |
| End Date | On or after Start Date; equal dates are valid | Both have values and End is earlier, on blur of either field and on Download CSV; a Start Date change that makes the range invalid shows the error on End Date | C6 |
| Range size | More than 10,000 | After Download CSV, before any file | C7 |
| Range content | 0 expenses | After Download CSV, before any file | C2 |

No maximum on the date inputs (future dates allowed).

### Responsive
- Desktop (640 px and up): button in list header, right side, label and icon visible. Dialog centered, max width about 480 px, dates side by side, buttons right aligned (Cancel, then Download CSV).
- Phone web browser (below 640 px): button keeps its visible label; wraps to its own row under the page title if the header is too narrow; never icon only, never in an overflow menu. Dialog full width with 16 px side margins; dates stack (Start above End); buttons in one row, each half width, same DOM order as desktop. Native date inputs. No sticky footer; dialog body scrolls as one so the keyboard or picker never hides the focused field or message area. The file is handed to the browser; C8 does not say where it went.
- At 400% zoom (320 px wide) the phone layout applies. At 200% text size buttons grow and wrap rather than truncate. Nothing clips.

### Accessibility (WCAG 2.2 AA)
- **Focus order:** Export My Expenses is in normal tab order with header actions. Opening the dialog focuses Start Date. Inside: Start Date, End Date, Cancel, Download CSV, then the existing close control if any. Focus is contained in the open dialog; Escape, Cancel, and close always exit, including while running. Invalid submit moves focus to the first invalid field. Empty, over 10,000, and failure outcomes keep focus on Download CSV. Success, Cancel, Escape, and close return focus to Export My Expenses.
- **Names and roles:** C1 visible text is the accessible name; icon `aria-hidden`. Dialog `role="dialog"`, `aria-modal="true"`, `aria-labelledby` the C5 title, `aria-describedby` the C5 helper text. Date fields: visible `<label>`, native `<input type="date">`, `required`. Field errors: `aria-invalid="true"` and `aria-describedby` to the C6 text. Banner icons `aria-hidden`; text carries meaning. In progress button `aria-disabled="true"` and `aria-busy="true"`, keeps focus.
- **Live regions:** one message area in the dialog, present and empty from open. C4: polite, visible text is the short version, announced text is the full version. C2: polite. C7 and C3: assertive (`role="alert"`). C6: announced once on blur; on submit, focus to the field reads it via `aria-describedby`. C8: polite via toast. Cancel during export: no announcement. Banners clear silently when a date is edited.
- **Contrast:** secondary button text Primary #4F46E5 on Surface #FFFFFF; white on Primary. Banner and field error text Text #0F172A on a tint that keeps 4.5:1; icons and the 4 px status edge at least 3:1 against the tint; confirm Warning #B45309 and Danger #B91C1C against the final tint. Focus ring at least 3:1 against Surface and Background.
- **Targets:** Export My Expenses, Download CSV, Cancel, close, toast dismiss, and date inputs at least 44 by 44 px, at least 8 px apart.
- **Reduced motion:** dialog and toast appear without slide or fade; spinner becomes a static busy icon; C4 text carries the state.

## Approved Copy
Approved by the Product Owner on 2026-12-09 (D4). Use exactly as written. Placeholders are in braces; each fallback is used in full when a placeholder value is not available. `{start_date}` and `{end_date}` use the product's usual display date format. `{file_name}` is the exact downloaded file name per Rule 23. Write 10,000 with the product's usual number separators. CSV column headers (Rule 13) are not copy items.

**C1: Export button label** (secondary button, list header, desktop and phone web browser; always a visible text label)
> Export My Expenses

**C5: Date range dialog**

Title:
> Export My Expenses

Helper text, below the title:
> Includes only your own expenses. The dates are set to this month. Change them to export a different range.

Start field label:
> Start Date

End field label:
> End Date

Confirm button:
> Download CSV

Cancel button:
> Cancel

**C4: Export in progress**

Short version, visible inside Download CSV next to a spinner (single ellipsis character):
> Exporting…

Full version, announced to screen readers only, never shown:
> Exporting your expenses

**C2: Nothing to export in the chosen range** (info banner)
> You have no expenses from {start_date} to {end_date}, so no file was downloaded. Choose a different date range.

Fallback:
> You have no expenses in this date range, so no file was downloaded. Choose a different date range.

**C7: Too many expenses in the chosen range** (warning banner)
> Exports can include up to 10,000 expenses. You have more than that from {start_date} to {end_date}, so no file was downloaded. Choose a shorter date range.

Fallback:
> Exports can include up to 10,000 expenses. You have more than that in this date range, so no file was downloaded. Choose a shorter date range.

**C3: Export failed** (danger banner; retry is Download CSV)
> Couldn't export your expenses, so no file was downloaded. Select Download CSV to try again.

**C6: Invalid date range** (inline error below End Date)
> End date can't be before the start date. Choose an end date on or after {start_date}.

Fallback:
> End date can't be before the start date. Choose a later end date.

Required variants, below whichever date field is empty:
> Enter a start date to continue.

> Enter an end date to continue.

**C8: Export finished** (toast on the main expense list; no action button)
> Expenses exported as {file_name}

Fallback:
> Expenses exported

## Edge Cases
- User has no expenses at all, or none in the chosen range.
- Chosen range has exactly 10,000 expenses (downloads) or 10,001 (nothing exported).
- Chosen range has more than 10,000 expenses in total, but 10,000 or fewer once deleted expenses and other people's expenses are left out (downloads).
- Single day range (start and end on the same date).
- End date chosen before start date, or a date field cleared.
- Range that includes future dates (allowed).
- Expense list has filters applied when the user starts an export (ignored).
- Expense whose date on the expense differs from the date it was created in the product.
- Several expenses on the same date (any order among them).
- Expenses in more than one currency in the same file, including currencies that do not normally use two decimals (two decimals always).
- Refunds or negative amounts.
- Descriptions or notes containing commas, quotes, line breaks, emoji, or non English characters.
- User cancels while the export is running.
- Expense added, edited, or deleted on another device after the user selects Download CSV (file reflects the moment Download CSV was selected).
- User opens the export dialog around midnight, or on the 1st of a month, when the device date and the product's date differ.
- Export dialog left open past midnight (prefilled dates do not change).
- Manager or admin whose list includes other people's expenses.

## Acceptance Criteria

**Starting an export**
- [ ] On the main expense list, on desktop, a user sees an export button.
- [ ] On the main expense list, in a phone's web browser, a user sees an export button and can complete an export, ending with the file downloaded to the phone by the browser.
- [ ] Every role that can see the main expense list sees the export button and can export their own expenses.
- [ ] Selecting the export button asks the user for a date range, already filled in from the 1st of the current month through today.
- [ ] The prefilled end date matches the date the product prefills on a new expense for the same user at the same moment. If the product has no such prefill convention, the prefilled end date matches the date on the user's device.
- [ ] When the user's device date and the product's date differ (for example, just after midnight on the 1st of a month in the user's time zone), the prefilled start and end dates follow the "today" in Rule 7, and the start date is the 1st of the month containing that "today".
- [ ] When the export dialog is left open past midnight, the prefilled dates do not change on their own.
- [ ] A user with no expenses at all still sees the export button.
- [ ] A user can choose a range that ends in the future, and the export runs.

**What is included**
- [ ] The file contains every one of the user's non deleted expenses whose date on the expense is in the chosen range, and no expenses outside it.
- [ ] An expense whose date on the expense is inside the range, but which was created in the product outside the range, appears in the file. An expense whose date on the expense is outside the range, but which was created inside the range, does not.
- [ ] An expense on the start date and an expense on the end date of the range both appear in the file.
- [ ] A single day range (same start and end date) exports the expenses on that date.
- [ ] An expense dated in the future that falls inside the chosen range appears in the file.
- [ ] A deleted expense in the chosen range does not appear in the file.
- [ ] Expenses in every non deleted status in the chosen range appear in the file.
- [ ] A user who can see other people's expenses in the product gets only their own expenses in the file.
- [ ] With filters applied to the expense list (including a date filter that differs from the chosen range), the file contains exactly the same expenses as it would with no filters applied, for the same chosen range.
- [ ] The export dialog does not mention list filters.
- [ ] The file contains nothing about receipts or attachments.

**File layout**
- [ ] The file opens in common spreadsheet apps with each column in its own cell and the header row on top.
- [ ] The header row reads exactly: Date, Description, Category, Amount, Currency, Notes, in that order, with no extra columns (no Status column).
- [ ] Each date appears as YYYY-MM-DD.
- [ ] Rows appear oldest first by the date on the expense. Expenses on the same date may appear in any order among themselves.
- [ ] Each amount has exactly two decimal places, a period as the decimal separator, no thousands separator, and no currency symbol (for example, an expense of 1,234.5 appears as 1234.50), and matches the original amount the product shows for that expense.
- [ ] An amount in a currency that does not normally use decimals still shows two decimal places (for example, 1500 JPY appears as 1500.00).
- [ ] A refund or negative amount appears with a leading minus sign (for example, -25.00).
- [ ] The Currency column shows the three letter code for each expense's original currency (for example, USD).
- [ ] An expense recorded in a currency other than the user's usual one shows its original amount and original currency code, unconverted.
- [ ] Every row's values match what the product shows for that expense.
- [ ] Descriptions and notes containing commas, quotation marks, line breaks, emoji, or non English characters (for example accented letters) appear exactly as entered, without breaking the row or column layout.
- [ ] An expense with no category or no notes shows a blank cell in that column.
- [ ] The downloaded file is named expenses-[start date]-to-[end date].csv with both dates as YYYY-MM-DD (for example, a range of 1 to 31 December 2026 gives expenses-2026-12-01-to-2026-12-31.csv). A single day range repeats the same date.

**Delivery and states**
- [ ] When the chosen range has 10,000 expenses or fewer, the file downloads right away after the user selects Download CSV. Nothing is sent by email or notification.
- [ ] While the export is running, the user can see that it is in progress (C4).
- [ ] Cancelling while the export is running stops it: no file downloads, and no file arrives later.
- [ ] After a successful download, the user sees a confirmation naming the downloaded file (C8), and the name shown matches the downloaded file exactly.
- [ ] When the chosen range contains no expenses, no file downloads and the user sees the nothing to export message (C2).
- [ ] If the export fails, no file downloads and the user sees the export failed message (C3).
- [ ] When the end date is before the start date, or a date is empty, the user sees the matching date message (C6) and no export runs.
- [ ] When the chosen range has exactly 10,000 expenses, a complete file with all 10,000 expenses downloads right away.
- [ ] When the chosen range has 10,001 or more expenses, no file downloads (not even a partial one) and the user sees the too many expenses message showing the number 10,000 (C7).
- [ ] The nothing to export and too many expenses messages appear without any file starting to download first.
- [ ] After seeing the too many expenses message, a user who chooses a shorter range with 10,000 expenses or fewer gets a complete file without starting over.
- [ ] When the chosen range holds more than 10,000 expenses in total but 10,000 or fewer of the user's own non deleted expenses, the file downloads with those expenses and the too many expenses message does not appear.
- [ ] Every state above behaves the same on desktop and in a phone's web browser.
- [ ] No expense record changes as a result of exporting.

**Changes during an export**
- [ ] An expense added in the chosen range (on another device) after the user selects Download CSV is not in that file, and is in the next export of the same range.
- [ ] An expense edited (on another device) after the user selects Download CSV appears in that file with its values from before the edit, and with its new values in the next export.
- [ ] An expense deleted (on another device) after the user selects Download CSV still appears in that file, and is absent from the next export.
- [ ] The nothing to export and too many expenses messages are based on the user's expenses at the moment Download CSV was selected.
- [ ] Selecting Download CSV again after a message or failure uses the user's expenses as they are at that new moment.

## Impact Checks
- **Notifications and communications:** No impact. The file either downloads right away or is not produced at all. No email, SMS, push, or in app notification is sent, and nothing is delivered later. All messages, including C8, are on screen only.
- **Permissions:** Export is limited to the user's own expenses for every role. A manager or admin who can see other people's expenses on the list still exports only their own. No role is blocked. No change to who can see or edit expenses.
- **Data and reporting:** No stored data changes and no audit record is kept. Expense data (dates, descriptions, categories, amounts, currency codes, notes) leaves the product in a file the user controls. Deleted expenses and status are never exported. Each file is a point in time copy as of the moment Download CSV was selected; a downloaded file does not update later.
- **Integrations:** No impact. The file is a general CSV for spreadsheet use, not shaped for a specific accounting or reimbursement tool.

## Integration Notes
The output is a general spreadsheet CSV only. No connection to any accounting, reimbursement, or other third party tool.

## Do Not Change
- No expense record changes as a result of exporting (Rule 26).
- Nothing is written to any audit or activity history (Rule 27).
- The expense list itself: its filters, sorting, empty state, and row content. The export does not read list filters, and the list's existing empty state gets no new copy.
- Any settings, history, or notification surface.

Out of scope: other file formats (Excel, PDF); scheduled or recurring exports; exporting receipts or attachments; importing from CSV; direct sync with accounting or third party tools; exporting other people's expenses; custom fields; a Status column; currency conversion; audit recording of exports; applying list filters to the export; a mobile app.

## Assumptions and Gaps Carried Forward
Per the Product Owner's standing instruction, these have sensible defaults and do not block the build. Build to the default; record any difference in `build-notes.md`.

- ⚠️ Assumption: the prefilled dates are set when the export dialog opens and do not change while it stays open (for example past midnight). The user can always change them. (Ticket, Rule 7)
- ⚠️ Assumption: the 10,000 limit and the nothing to export check count expenses as they were at the moment Download CSV was selected, so the message always agrees with what the file would contain. (Ticket, Rule 31)
- ⚠️ Assumption: each time the user selects Download CSV, including a retry after C2, C3, or C7, that new moment is used. (Ticket, Rule 31)
- ⚠️ Assumption: the product has a secondary button, modal dialog, native date input, inline banner, and toast; `design-system.md` has no component inventory yet. (UX spec)
- ⚠️ Assumption: responsive breakpoint is 640 px; `design-system.md` defines none. (UX spec)
- ⚠️ Assumption: the list header has an existing primary action, and the export button sits next to it as secondary. (UX spec)
- ❓ Gap: no product screens, component references, or product context exist in this repo. Existing behavior (expense statuses, Description and Category fields, what the list shows each role, the list's filters, existing toast and dialog patterns, toast position, and whether the product already has a "today" convention such as prefilling a new expense's date) could not be checked. Rule 7 defines the behavior either way. The ticket asks that someone click through the main expense list as a regular user and as a manager or admin, including applying list filters, before development starts.

## Open Decisions
None.

## Definition of Done
- [ ] Every acceptance criterion passes
- [ ] WCAG 2.2 AA checks from the UX spec pass (focus order, names and roles, live regions, contrast, 44 by 44 px targets, reduced motion, 400% zoom and 200% text)
- [ ] All required states exist on the list and in the dialog, on desktop and in a phone's web browser
- [ ] All copy matches the Approved Copy section character for character, including fallbacks and C6 required variants
- [ ] File layout matches Rules 12 to 20 and the file name matches Rule 23, verified by opening the file in common spreadsheet apps
- [ ] 10,000 and 10,001 boundaries behave as specified, with no partial file
- [ ] Cancel during an export leaves no file, then or later
- [ ] No expense record changes and no audit entry is written
- [ ] Any difference from this brief is listed in `build-notes.md`

**STATUS:** READY FOR BUILD
