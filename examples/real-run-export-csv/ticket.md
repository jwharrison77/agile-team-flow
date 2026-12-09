Requirements current as of 2026-12-09. Reflects all decisions through 2026-12-09.

# Export expenses as CSV

**Type:** Enhancement
**Lane:** Maintenance (confirmed by the Product Owner and the Stakeholder / Project Manager on 2026-12-09)

## Summary
Add an export button to the main expense list. It lets a user download their own expenses for a date range they choose as a CSV file, on desktop and in a phone's web browser.

## Problem Statement
Users keep asking for a way to export their expenses as CSV. The product has no expense export in any format today (confirmed by the Product Owner, 2026-12-09).
- The Product Owner did not provide evidence for how often this is asked for or what users do with the file. The file is a general spreadsheet file (Product Owner, 2026-12-09).

## User Story
As a user who records expenses, I want to download my own expenses for a date range as a CSV file, so that I can use them in a spreadsheet or another tool.

## Business Rules

**Who and where**
1. Each user can export only their own expenses. The export never includes another person's expenses, even if the user can see other people's expenses elsewhere in the product.
2. The export starts from a button on the main expense list.
3. The export works on desktop and in a phone's web browser (confirmed feasible by the Tech Lead). The product has no mobile app, so there is no app version of this export.
4. Every user who can see the main expense list can use the export button. No role is blocked from exporting their own expenses.

**What goes in the file**
5. When the user starts an export, they choose a date range. The range defaults to this month (Rule 7). The user may choose dates in the future; nothing restricts them.
6. The file includes the user's expenses whose date on the expense (the same value shown in the Date column) falls inside the chosen range. The date the expense was created in the product does not matter.
7. The "this month" default runs from the 1st of the current month through today. "Today" is the date the product already treats as today for that user elsewhere (for example, the date it prefills on a new expense). If the product has no such convention, "today" is the date on the user's device. The current month is the month that contains that same "today".
   - ⚠️ Assumption: the prefilled dates are set when the export dialog opens and do not change while it stays open (for example, if the dialog is left open past midnight). The user can always change them.
8. The range includes both the start date and the end date.
9. Only the date range chosen in the export dialog decides which expenses go in the file. Any filters currently applied to the expense list, of any kind, are ignored by the export. The export dialog does not mention filters (approved C5 is unchanged).
10. The file includes expenses in every status except deleted. Deleted expenses never appear. The file has no Status column, so it does not show each expense's status; this is intended (Product Owner).
11. Receipts and attachments are not included in the file in any form.

**File layout**
12. The file has one header row followed by one row per expense.
13. The file has exactly these columns, in this order, with these header names: Date, Description, Category, Amount, Currency, Notes. No other columns appear, including custom fields and status.
14. Dates appear as YYYY-MM-DD (for example, 2026-12-09).
15. Amounts appear as numbers with no currency symbols.
16. Each expense shows its original amount and original currency only. There is no conversion to another currency.
17. The Currency column shows the three letter currency code, for example USD or EUR.
18. Amounts have exactly two decimal places, use a period as the decimal separator, and have no thousands separator, for example 1234.50. Refunds and other negative amounts start with a minus sign, for example -25.00. Two decimal places apply to every currency, including currencies that do not normally use them (for example, 1500 JPY appears as 1500.00).
19. Rows are ordered oldest first by the date on the expense. Expenses that share the same date may appear in any order among themselves; no particular order is required.
20. When an expense has no category or no notes, that cell is left blank.

**Delivery**
21. When the chosen range has 10,000 expenses or fewer, the file downloads right away. A file is never prepared in the background or delivered later.
22. When the chosen range has more than 10,000 expenses, nothing is exported and no file downloads. The user is told the limit is 10,000 and to choose a shorter date range (C7). This applies on desktop and in a phone's web browser. The 10,000 count covers only the expenses that would go in the file (the user's own, non deleted expenses in the chosen range). Deleted expenses and other people's expenses do not count.
23. The file is named expenses-[start date]-to-[end date].csv, with both dates as YYYY-MM-DD, for example expenses-2026-12-01-to-2026-12-31.csv. A single day range uses the same pattern with the same date twice, for example expenses-2026-12-09-to-2026-12-09.csv.
24. The export button is always available, including when the user has no expenses. If the chosen range contains no expenses, no file downloads and the user is told there is nothing to export in that range (C2).
25. If the export fails, no file downloads and the user is told it did not work and what to do next (C3).

**Records**
26. Exporting does not change any expense record.
27. Exports are not recorded in any audit or activity history.

**Timing, cancel, and confirmation**
28. The product knows how many expenses are in the chosen range before any file starts downloading. The nothing to export message (C2) and the too many expenses message (C7) appear instead of a file, never after a file has started downloading.
29. While an export is running, the user can cancel it. Cancelling stops the export, and no file downloads, then or later.
30. After a file downloads, the user sees an on screen confirmation that names the downloaded file (C8). The file name shown matches the real file name exactly.

**Changes during an export**
31. The file reflects the user's expenses exactly as they were at the moment the user selected Download CSV. An expense added, edited, or deleted after that moment (on this device or another) is not reflected in that file; the change appears in the next export. An expense deleted after that moment still appears in that file as it was. An expense edited after that moment appears with its values from that moment.
   - ⚠️ Assumption: the 10,000 limit (Rule 22) and the nothing to export check (Rule 24) count the expenses as they were at that same moment, so the message the user sees always agrees with what the file would contain.
   - ⚠️ Assumption: each time the user selects Download CSV (including a retry after C2, C3, or C7), that new moment is used.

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
- **Notifications and communications:** No impact identified. The file either downloads right away (Rule 21) or is not produced at all (Rules 22, 24, 25, 29). No email, SMS, push, or in app notification is sent, and nothing is delivered later. All messages, including the success confirmation (C8), are shown on screen only.
- **Permissions:** Export is limited to the user's own expenses for every role (Rule 1). A manager or admin who can see other people's expenses on the list still exports only their own. No role is blocked from exporting (Rule 4). No change to who can see or edit expenses.
- **Data and reporting:** No stored data changes and no audit record is kept (Rules 26 and 27). Expense data (dates, descriptions, categories, amounts, currency codes, notes) leaves the product in a file the user controls. Deleted expenses are never exported. Status is not exported (Rule 10). Each file is a point in time copy as of the moment Download CSV was selected (Rule 31); a file the user already downloaded does not update when expenses change later.
- **Integrations:** No impact identified. The file is a general CSV for spreadsheet use, not a format built for a specific accounting or reimbursement tool (Product Owner, 2026-12-09).

## UX / UI Considerations
- New export button on the main expense list, on desktop and in a phone's web browser, shown to every role that sees the list.
- New date range choice shown when the user starts an export, prefilled from the 1st of the current month through today, where "today" follows Rule 7. No limit on future dates. Rules 7 and 31 change prefilled values and file contents only; no screen, state, or copy change.
- The export does not read or reflect list filters, and the dialog does not mention them.
- States to cover: default, choosing a range, invalid range, export in progress (with cancel), success (file downloaded, confirmation shown), nothing to export in the chosen range, too many expenses in the chosen range (over 10,000), and error.
- The nothing to export, too many expenses, and error states leave the user able to change the range and try again without starting over.
- Where a user can see other people's expenses on the list, the export must not suggest that those expenses will be included.

## Edge Cases
- User has no expenses at all, or none in the chosen range.
- Chosen range has exactly 10,000 expenses (downloads) or 10,001 (nothing exported).
- Chosen range has more than 10,000 expenses in total, but 10,000 or fewer once deleted expenses and other people's expenses are left out (downloads, Rule 22).
- Single day range (start and end on the same date).
- End date chosen before start date, or a date field cleared.
- Range that includes future dates (allowed, Rule 5).
- Expense list has filters applied when the user starts an export (ignored, Rule 9).
- Expense whose date on the expense differs from the date it was created in the product.
- Several expenses on the same date (any order among them, Rule 19).
- Expenses in more than one currency in the same file, including currencies that do not normally use two decimals (two decimals always, Rule 18).
- Refunds or negative amounts.
- Descriptions or notes containing commas, quotes, line breaks, emoji, or non English characters.
- User cancels while the export is running.
- Expense added, edited, or deleted on another device after the user selects Download CSV (file reflects the moment Download CSV was selected, Rule 31).
- User opens the export dialog around midnight, or on the 1st of a month, when the device date and the product's date differ (Rule 7).
- Export dialog left open past midnight (prefilled dates do not change, Rule 7).
- Manager or admin whose list includes other people's expenses.

## Out of Scope
- Other file formats (Excel, PDF)
- Scheduled or recurring exports
- Exporting receipts or attachments in any form
- Importing expenses from CSV
- Direct sync with accounting or other third party tools
- Exporting other people's expenses
- Custom fields
- A Status column
- Currency conversion
- Recording exports in an audit or activity history
- Applying expense list filters to the export
- A mobile app (the product has none)

## User Facing Copy
Approved by the Product Owner on 2026-12-09 (D4), exactly as written by the copywriter. Placeholders are in braces; each fallback is used in full when a placeholder value is not available. Where a message tells the user to use a button, it uses the verb "Select" (approved). Column header names in Rule 13 were set by the Product Owner and are not copy items.

**C1: Export button label** (secondary button in the main expense list header, desktop and phone web browser; always a visible text label, never icon only)
> Export My Expenses

**C5: Date range dialog**

Title:

> Export My Expenses

Helper text, below the title (does not mention list filters, confirmed by the Product Owner on 2026-12-09):

> Includes only your own expenses. The dates are set to this month. Change them to export a different range.

Start field label:

> Start Date

End field label:

> End Date

Confirm button (downloads the file):

> Download CSV

Cancel button:

> Cancel

**C4: Export in progress**

Short version, visible inside the Download CSV button next to a spinner:

> Exporting…

Full version, announced to screen readers only, never shown:

> Exporting your expenses

**C2: Nothing to export in the chosen range** (info message in the dialog; no file downloads; dates are kept)
> You have no expenses from {start_date} to {end_date}, so no file was downloaded. Choose a different date range.

Fallback:
> You have no expenses in this date range, so no file was downloaded. Choose a different date range.

**C7: Too many expenses in the chosen range** (warning message in the dialog; no file downloads; dates are kept; shows the number 10,000)
> Exports can include up to 10,000 expenses. You have more than that from {start_date} to {end_date}, so no file was downloaded. Choose a shorter date range.

Fallback:
> Exports can include up to 10,000 expenses. You have more than that in this date range, so no file was downloaded. Choose a shorter date range.

**C3: Export failed** (error message in the dialog; no file downloads; dates are kept; retry is Download CSV)
> Couldn't export your expenses, so no file was downloaded. Select Download CSV to try again.

**C6: Invalid date range** (inline error below End Date when the end date is before the start date)
> End date can't be before the start date. Choose an end date on or after {start_date}.

Fallback:
> End date can't be before the start date. Choose a later end date.

Required variants, below whichever date field is empty:
> Enter a start date to continue.

> Enter an end date to continue.

**C8: Export finished** (toast on the main expense list after the file downloads; no action button)
> Expenses exported as {file_name}

Fallback:
> Expenses exported

`{start_date}` and `{end_date}` use the product's usual display date format. `{file_name}` is the exact downloaded file name per Rule 23.

## Open Items

❓ Gap: Product context is unfilled in pipeline.config.json and there is no prior ticket or product documentation in this repo. Existing behavior (expense statuses, the Description and Category fields, what the main expense list shows each role, the list's filters, the existing toast and dialog patterns, and whether the product already has a "today" convention such as prefilling a new expense's date, which Rule 7 relies on) could not be confirmed against the product. Rule 7 defines the behavior either way, so this does not block development. Someone should click through the main expense list as a regular user and as a manager or admin, including applying list filters, before development starts.

## Revision Log
2026-12-09 | Business Rules (7, new 31), Acceptance Criteria (Starting an export, new Changes during an export), Impact Checks (Data and reporting), UX / UI Considerations, Edge Cases, Open Items | Folded Question 9 (file reflects expenses at the moment Download CSV is selected; later changes appear in the next export) and Question 10 ("today" is the product's existing today for that user, else the device date); removed Questions 9 and 10; added three assumptions (prefill fixed while dialog open, limit and empty checks use the same moment, each Download CSV uses a new moment) | Decided by Product Owner
2026-12-09 | Problem Statement, Business Rules (4, 5, 8, 9, 18, 19, 20, 22, 23), Acceptance Criteria, Impact Checks (Permissions, Integrations), UX / UI Considerations, Edge Cases, Out of Scope, User Facing Copy (C5 note only, no wording change), Open Items | Confirmed working assumptions (a) to (j) as rules; (d) clarified: only the dialog date range applies, all list filters ignored, C5 does not mention filters; removed Question 8; added AC for roles, future dates, single day range, filters, two decimals for every currency, limit counting, file name format; raised Questions 9 and 10 | Decided by Product Owner
2026-12-09 | Summary, Business Rules (3, 5 to 7, 10, 13, 17 to 19, 22, 24, 25, new 28 to 30), Acceptance Criteria, Impact Checks, UX / UI Considerations, Edge Cases, Out of Scope, User Facing Copy, Open Items | Folded D3 (mobile means phone web browser, count known before download, Cancel stops the export), D4 (10,000 limit accepted, copy C1 to C8 approved and pasted, "Select" approved, C7 shows 10,000), and round 2 answers 1 to 7; removed D3 block and answered gaps; listed remaining assumptions for confirmation | Decided by Product Owner (D4, round 2), Tech Lead (D3)
2026-12-09 | Lane, Business Rules (21, 22), Acceptance Criteria, Impact Checks, UX / UI Considerations, Edge Cases, User Facing Copy, Open Items | Lane cosigned; replaced "no maximum" with a 10,000 expense limit and a choose a shorter range message (C7); removed D2 | Decided by Product Owner and Stakeholder / Project Manager (D1), Tech Lead (D2)
2026-12-09 | Header, Lane, Summary, Problem Statement, User Story, Business Rules, Acceptance Criteria, Impact Checks, UX / UI Considerations, Edge Cases, Out of Scope, Open Items | Folded Product Owner answers 1 to 14 and lane confirmation; added D2 and D3 for Tech Lead feasibility and 7 follow up questions | Decided by Product Owner
2026-12-09 | All | Initial draft from one line request; lane proposed, most rules open | Drafted by product-manager, no decisions yet
