# Test Plan: Export expenses as CSV

**Scope:** Exporting active expenses for a date range from the Expenses page as a CSV.
**Lane:** Maintenance
**Built from ticket version:** 2026-12-03

## Run These First (most likely to break)
- A note with a comma, a double quote and a line break opens in one cell in Google Sheets and Excel
- Expenses on exactly the start date and end date are included
- A user whose profile time zone differs from their device sees the right dates
- Deleted expenses never appear

## Happy Path
| # | What to do | What should happen |
|---|---|---|
| 1 | On Expenses, select Export CSV | Dialog opens, focus on Start date, range is the 1st of this month through today |
| 2 | Select Export CSV in the dialog | "Preparing" shows, file `tally-expenses-2026-12-01-to-2026-12-08.csv` downloads, toast "Export ready. Check your downloads." appears, focus returns to the header button |
| 3 | Open the file | Columns: Date, Description, Category, Amount, Currency, Notes; one row per active expense in range |

## Edge Cases
| # | Scenario | What should happen |
|---|---|---|
| 1 | Range Nov 1 to Nov 30 with expenses of $12.50 on Nov 1 and $40.00 on Nov 30 | Both rows present; Amount column shows 12.5 or 12.50 and 40 or 40.00, no $ sign |
| 2 | End date before start date | Error under End date; export blocked |
| 3 | Tomorrow as end date | Error; export blocked |
| 4 | Range with no expenses | Message "No expenses between ... Try a different range."; nothing downloads; dialog stays open |
| 5 | Expense added 1 minute ago, dated today | Included |
| 6 | Range covering 3 years with 2,000 expenses | One file, all rows, no timeout message |
| 7 | Network off, then Export | Failure message shown; dates kept; Export works after reconnecting |
| 8 | Expense in EUR | Currency column shows EUR; amount has no symbol |

## Accessibility
| # | Check | Pass looks like |
|---|---|---|
| 1 | Complete the flow by keyboard only | Every control reachable, focus visible, Escape closes and returns focus |
| 2 | Screen reader (VoiceOver or NVDA) | Dialog name read; "Preparing your export" announced; errors and empty message announced |
| 3 | Zoom to 200% and 400% | Nothing clipped; dialog scrolls if needed |
| 4 | Reduced motion on, mobile width | Bottom sheet appears with no slide |
| 5 | Toast | Stays 6 seconds, pauses on focus, can be dismissed by keyboard |

## Regression Recheck
- Add expense button and Expenses list filters still work and keep their position

## Communications Check
No communications impact to test.

## Not Testable from UI
- Profile time zone different from device, requires a test account with a set time zone
- 2,000 expense range, requires seeded data

## Build Differences to Verify
- Prototype download is simulated; verify the real file in the built version

## Retest Burden
Low. Failures in CSV formatting or range logic need a targeted retest of the Run These First list only.
