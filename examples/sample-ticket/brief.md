# Implementation Brief: Export expenses as CSV

## Feature
Export expenses as CSV

## Lane
Maintenance

## Product Objective
Users regularly ask to get their expenses into a spreadsheet for budgeting and taxes. A CSV export of a chosen date range meets that need without building reports inside Tally.

## Business Rules
1. Export action on the Expenses page, available to every signed in user.
2. Start and end date; default is the first of the current month through today.
3. End date not before start date; no future dates.
4. Only active expenses dated within the range, both ends inclusive. Deleted expenses never included.
5. Columns in order: Date, Description, Category, Amount, Currency, Notes.
6. Dates as YYYY-MM-DD in the user's profile time zone; amounts as plain numbers, period decimal, no symbol.
7. Commas, quotes and line breaks in text open correctly in one spreadsheet cell.
8. File name `tally-expenses-<start>-to-<end>.csv`.
9. No expenses in range: no file, show C2.
10. Failure: keep dates, show C5, allow retry.

## UX Requirements
- Secondary "Export CSV" button in the Expenses header; dialog with two date fields, Cancel and Export CSV.
- States: default, invalid range, loading, empty, error, success toast.
- Under 640px: full width bottom sheet, stacked fields, full width buttons with Export on top.
- Accessibility: focus moves into the dialog and returns to the header button on close; Escape closes; visible labels; C3, C2, C5 and field errors announced; toast is a polite live region, 6 seconds, dismissible, pauses on hover and focus; 44px targets; no sheet animation with reduced motion.

## Approved Copy
- C1: > Export CSV
- C2: > No expenses between {start} and {end}. Try a different range.
- C3: > Preparing your export
- C4: > Export ready. Check your downloads.
- C5: > Couldn't create the export. Your dates are still here. Try again.

## Edge Cases
- Expense created moments before export is included.
- Dates follow the profile time zone, not the device.
- Multi year ranges export in one file.

## Acceptance Criteria
See ticket; all eight criteria carried forward unchanged.

## Impact Checks
Read only. No notifications, permission, or integration impact.

## Open Decisions
None.

## Definition of Done
- [ ] Every acceptance criterion passes
- [ ] WCAG 2.2 AA checks from the UX spec pass
- [ ] A file with tricky text opens correctly in Google Sheets and Excel

**STATUS:** READY FOR BUILD
