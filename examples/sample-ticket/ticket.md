Requirements current as of 2026-12-03. Reflects all decisions through 2026-12-03.

# Export expenses as CSV

**Type:** Enhancement
**Lane:** Maintenance (confirmed by Product Owner with Stakeholder on 2026-12-02)

## Summary
Let users download their expenses for a chosen date range as a CSV file they can open in a spreadsheet.

## User Story
As a Tally user, I want to export my expenses for a date range as a CSV, so that I can do my budgeting or taxes in a spreadsheet.

## Business Rules
1. The Expenses page has an Export action available to every signed in user.
2. The user picks a start date and an end date. The default range is the first day of the current month through today.
3. The end date cannot be before the start date, and neither date can be in the future.
4. The export includes only active expenses whose date falls within the range, inclusive of both ends. Deleted expenses are never included.
5. The file includes one row per expense with these columns, in this order: Date, Description, Category, Amount, Currency, Notes.
6. Dates are written as YYYY-MM-DD in the user's own time zone. Amounts are plain numbers with a period as the decimal separator and no currency symbol.
7. Text containing commas, quotes or line breaks is written so that spreadsheet apps open it correctly in a single cell.
8. The file is named `tally-expenses-<start>-to-<end>.csv`.
9. If no expenses fall in the range, no file is created and the user sees the empty range message.
10. If the export fails, the user's chosen dates are kept and they can try again.

## Acceptance Criteria
- [ ] From the Expenses page, a user can open Export, keep the default range, and download a CSV of this month's expenses.
- [ ] Changing the range exports only expenses within the new range, including expenses on the start and end dates.
- [ ] A range with an end date before the start date, or a future date, cannot be exported and shows a message next to the field.
- [ ] Deleted expenses never appear in the file.
- [ ] A note containing a comma, a quote and a line break opens in one cell in Google Sheets and Excel.
- [ ] A range with no expenses shows the empty range message and downloads nothing.
- [ ] A failed export keeps the chosen dates and shows the failure message.
- [ ] The whole flow works by keyboard and with a screen reader (see UX spec).

## Impact Checks
- **Notifications and communications:** No impact identified.
- **Permissions:** No impact identified. Users can only export their own expenses, matching what they can already see.
- **Data and reporting:** Read only. No data is changed. The export reflects current values, including edits made after an expense was created.
- **Integrations:** No impact identified.

## User Facing Copy
- **C1, Export button:**
  > Export CSV
- **C2, Empty range message:**
  > No expenses between {start} and {end}. Try a different range.
- **C3, In progress announcement:**
  > Preparing your export
- **C4, Success toast:**
  > Export ready. Check your downloads.
- **C5, Failure message:**
  > Couldn't create the export. Your dates are still here. Try again.

## Edge Cases
- An expense dated today, created a minute before the export, is included.
- A user who travels sees dates in their current profile time zone, not the device's.
- Very large ranges (several years) still export in one file.

## Out of Scope
- Other formats (Excel, PDF)
- Scheduled or emailed exports
- Exporting categories or budgets

## Revision Log
2026-12-03 | User Facing Copy | Added approved copy C1 to C5; C5 added by UX for the failure state | Decided by Product Owner
2026-12-02 | Business Rules 2, 4; Lane | Date range with current month default; deleted expenses excluded; Maintenance lane confirmed | Decided by Product Owner with Stakeholder
