# Decision Log: Export expenses as CSV

The entries this run added to `sprint/decision-log.md`, copied unedited. Newest at the bottom.

```
Ticket: Export expenses as CSV
Question: Which intake lane does this belong in? (D1)
Decision: Maintenance
Decided by: Product Owner
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Scope of the export (Gaps G1 to G12, plus the assumption that no export exists today): who can export, where it starts, which expenses and statuses are included, columns, date and amount format, receipts, immediate or delayed delivery and any maximum, file name, empty result behavior, audit, platforms.
Decision: Users export their own expenses only. The export button is on the main expense list. The user picks a date range at export time, defaulting to this month. All statuses are included except deleted. Columns are Date, Description, Category, Amount, Currency, Notes, with no custom fields. Dates are YYYY-MM-DD, amounts have no currency symbols, and only the original amount is shown. Receipts are excluded. The file always downloads immediately, with no maximum number of expenses. The file is named expenses-<start>-to-<end>.csv. When the range has no expenses, the user is told after trying. Exports are not recorded for audit. Export works on mobile and desktop. No expense export exists today.
Decided by: Product Owner
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Which intake lane does this belong in? (D1)
Decision: Maintenance, confirmed. This completes the D1 sign off by both lane owners (Product Owner, recorded above, and Stakeholder / Project Manager).
Decided by: Stakeholder / Project Manager
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Can the export always download right away with no maximum number of expenses, on both desktop and mobile? (D2)
Decision: No maximum is not adopted. Exports of up to 10,000 expenses download right away. Above 10,000 expenses, nothing is exported and the user is told to pick a shorter date range. This replaces the "no maximum number of expenses" part of the Product Owner's scope decision recorded above; immediate download is unchanged.
Decided by: Tech Lead
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Does the Product Owner accept the 10,000 expense limit set in D2, and approve copy C1 to C8 as written in copy.md, including the instruction verb and how C7 states the limit? (D4)
Decision: Option B: the 10,000 expense limit is accepted, which closes the gap flagged at the earlier gate. Copy C1 to C8 is approved as written in copy.md. "Select" is approved as the instruction verb. C7 shows the number 10,000.
Decided by: Product Owner
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Can the export work on mobile, and can the system know the result before a file is sent? (D3)
Decision: Export works on mobile, meaning the phone web browser. The system knows the expense count before the download starts, so the "nothing in range" and "too many" messages show before any file is sent. Cancel stops the export and no file arrives later.
Decided by: Tech Lead
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Round 2 scope questions: which date the range uses, what the "this month" default covers, Currency column format, amount and refund format, row order, what mobile means, and whether a Status column is included.
Decision: The range uses the date on the expense. The "this month" default is the 1st of the current month through today. The Currency column is the three letter code (for example USD). Amounts are written like 1234.50, and refunds are written like -25.00. Rows are ordered oldest first. Mobile means the phone web browser only; there is no app. No Status column is included.
Decided by: Product Owner
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: Confirm or change standing assumptions (a) to (j) (Question 8): (a) no role is blocked from exporting their own expenses; (b) the user may choose future dates in the range; (c) the range includes both the start and end date; (d) filters applied to the expense list do not affect the export; (e) every currency shows two decimal places, for example 1500 JPY as 1500.00; (f) no required order among expenses on the same date; (g) an empty category or notes field is a blank cell; (h) the 10,000 limit counts only the user's own non deleted expenses in the range; (i) file name dates use YYYY-MM-DD; (j) the file is a general spreadsheet CSV, not shaped for a specific accounting or reimbursement tool.
Decision: All of (a) to (j) are confirmed as written. For (d), clarified: the export uses only the date range picked in the export dialog, any filters applied to the expense list are ignored, and the dialog helper text does not mention filters.
Decided by: Product Owner
Date: 2026-12-09
```

```
Ticket: Export expenses as CSV
Question: (Q9) If expenses change while an export is running, what does the file contain? (Q10) For the "this month" default range, which date counts as "today"?
Decision: (Q9) The file reflects expenses as they were when Download CSV was selected; later changes appear in the next export. (Q10) "Today" is the date the product already treats as today for that user (for example when prefilling a new expense date); if the product has no such convention, the device date is used.
Decided by: Product Owner
Date: 2026-12-09
```
