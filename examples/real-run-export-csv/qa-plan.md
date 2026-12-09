# Test Plan: Export expenses as CSV

**Scope:** A new Export My Expenses button on the main expense list that downloads the signed in user's own non deleted expenses for a chosen date range as a CSV, on desktop and in a phone's web browser.
**Lane:** Maintenance (confirmed by the Product Owner and the Stakeholder / Project Manager, 2026-12-09)
**Built from ticket version:** Requirements current as of 2026-12-09. Reflects all decisions through 2026-12-09.
**Assumptions / Gaps:**
- ⚠️ Assumption: "today" for every test below is 2026-12-09 unless a step says otherwise. Change the expected dates if you run on another day.
- ⚠️ Assumption: phone testing means current iOS Safari and current Android Chrome; desktop means current Chrome plus one of Safari, Firefox, or Edge.
- ⚠️ Assumption: "common spreadsheet apps" means Excel, Google Sheets, and Apple Numbers.
- ⚠️ Assumption: if the browser renames a repeat download (for example adds " (1)"), that is browser behavior, not a failure. The name the product offers and the name in the toast must still match Rule 23.
- ⚠️ Assumption: a description or note that starts with =, +, -, or @ must still appear as the typed text when the file is opened in a spreadsheet, because the AC says text appears "exactly as entered." If it shows a calculated value instead, log it as a failure and route the handling to the Tech Lead.
- ⚠️ Assumption: `{start_date}` and `{end_date}` in C2, C6, and C7 use the product's usual display date format. The examples below use "Dec 1, 2026" (the prototype's stand in); substitute the real format.
- ❓ Gap: the product's expense statuses, its "today" convention for a new expense, and what managers see on the list are unconfirmed (ticket Open Items). Fill these into the test data before running.

## Test Data (fake, set up before testing)

Two test accounts: **Test User A** (regular role) and **Test Manager M** (a role that can see Test User A's expenses on the list). Also **Test User B**, whose expenses Test Manager M can also see. Add one account per other role the product has.

Test User A's expenses (the "December set"):

| ID | Date on expense | Created in product | Description | Category | Amount | Currency | Notes | State |
|---|---|---|---|---|---|---|---|---|
| E1 | 2026-11-30 | 2026-11-30 | Taxi | Travel | 18.00 | USD | | Active |
| E2 | 2026-12-01 | 2026-12-01 | Hotel | Lodging | 1,234.5 | USD | Room 4, late checkout | Status 1 |
| E3 | 2026-12-09 | 2026-12-09 | Lunch at "Le Coin" | Meals | 89.99 | EUR | Two lines: `Client visit` then a line break then `Paid by card` | Status 2 |
| E4 | 2026-12-09 | 2026-12-09 | Refund: monitor | Equipment | -25.00 | USD | | Status 3 |
| E5 | 2026-12-15 | 2026-12-08 | Train ticket | Travel | 1500 | JPY | (none) | Any status |
| E6 | 2026-12-20 | 2026-12-08 | Café crème ☕ | (none) | 4.5 | EUR | Ñandú, Zürich | Any status |
| E7 | 2026-12-31 | 2026-12-08 | Parking | Travel | 12.00 | USD | | Any status |
| E8 | 2027-01-01 | 2026-12-08 | Conference deposit | Events | 300.00 | USD | | Active |
| E9 | 2026-12-05 | 2026-12-05 | Deleted snack | Meals | 7.00 | USD | | Deleted |
| E10 | 2026-11-15 | 2026-12-03 | Late entry, November | Office | 40.00 | USD | | Active |
| E11 | 2026-12-10 | 2026-11-20 | Early entry, December | Office | 60.00 | USD | | Active |
| E12 | 2026-12-12 | 2026-12-08 | =1+1 | Office | 10.00 | USD | @note | Active |

Spread Status 1, 2, 3 across every non deleted status the product has. Give E3 or E5 a receipt attachment. Test User B has one expense dated 2026-12-09 ("Other person lunch", 50.00 USD).

**Expected December file** (range 2026-12-01 to 2026-12-31), opened in a plain text editor:

```
Date,Description,Category,Amount,Currency,Notes
2026-12-01,Hotel,Lodging,1234.50,USD,"Room 4, late checkout"
2026-12-09,"Lunch at ""Le Coin""",Meals,89.99,EUR,"Client visit
Paid by card"
2026-12-09,Refund: monitor,Equipment,-25.00,USD,
2026-12-10,"Early entry, December",Office,60.00,USD,
2026-12-12,=1+1,Office,10.00,USD,@note
2026-12-15,Train ticket,Travel,1500.00,JPY,
2026-12-20,Café crème ☕,,4.50,EUR,"Ñandú, Zürich"
2026-12-31,Parking,Travel,12.00,USD,
```

8 data rows. The two 2026-12-09 rows may appear in either order. E1, E8, E9, E10, and Test User B's expense must not appear. Quoting style may differ slightly (for example every cell quoted); what matters is that the spreadsheet shows exactly the values above in the right columns.

## Run These First (most likely to break)

1. **Own expenses only for a manager.** As Test Manager M (list showing Test User A's and Test User B's expenses), export 2026-12-01 to 2026-12-31. The file contains only Test Manager M's own expenses. Not one row from Test User A or Test User B. This is a data exposure risk; stop and report immediately if it fails.
2. **10,000 / 10,001 boundary.** With exactly 10,000 of the user's own non deleted expenses in the range, the file downloads with 10,001 lines (header plus 10,000 rows). Add one more expense in range: selecting Download CSV shows C7 and no file appears in the browser's downloads list, not even a partial or 0 byte file.
3. **Limit counts only own, non deleted.** Range holding 9,995 of the user's own expenses, plus 10 deleted ones and 20 of another person's (10,025 total): file downloads with 9,995 rows, and C7 does not appear.
4. **Date boundaries and off by one.** The December file includes E2 (2026-12-01) and E7 (2026-12-31) and excludes E1 (2026-11-30) and E8 (2027-01-01). Repeat with the computer's time zone set to UTC-10 and again to UTC+13: same 8 rows, every date in the Date column unchanged from what the list shows.
5. **List filters ignored.** On the list, apply Category: Meals and a list date filter of 2026-11-01 to 2026-11-30. Export 2026-12-01 to 2026-12-31. The file is identical to the expected December file (8 rows, not just Meals, not November).
6. **Text that could break the layout.** Open the December file in Excel, Google Sheets, and Numbers. E3 notes stay in one cell (with the line break inside it), the quotes in E3's description show as typed, E2 notes "Room 4, late checkout" are one cell, E6 shows "Café crème ☕" and "Ñandú, Zürich" with no garbled characters, E12 shows the text "=1+1" (not 2) and "@note".
7. **Amount formatting.** In a plain text editor: 1234.50 (not 1,234.50 or 1234.5), 4.50, 1500.00 for JPY, -25.00 with a leading minus, no $ or € anywhere in the Amount column.
8. **Cancel leaves nothing behind.** Start an export of a large range (use the 10,000 expense data set so it takes a moment), select Cancel while "Exporting…" shows. Wait 2 minutes. No file appears in downloads, no C8 toast.
9. **Phone download actually lands.** On iOS Safari and Android Chrome, export the December range. The file is saved or offered by the browser, the name is expenses-2026-12-01-to-2026-12-31.csv (ending in .csv, not .txt), C8 names the same file, and the file opens with the expected 8 rows.

## Happy Path

| # | What to do | What should happen |
|---|---|---|
| H1 | Sign in as Test User A on desktop. Open the main expense list. | A secondary button labeled "Export My Expenses" sits in the list header, right side, next to the existing primary action and away from the filters. The existing primary action still stands out more. |
| H2 | Select Export My Expenses. | A dialog titled "Export My Expenses" opens with the helper text "Includes only your own expenses. The dates are set to this month. Change them to export a different range." Start Date shows 2026-12-01, End Date shows 2026-12-09 (in the browser's date format). Focus is on Start Date. |
| H3 | Without changing anything, select Download CSV. | The button briefly shows a spinner and "Exporting…". A file named expenses-2026-12-01-to-2026-12-09.csv downloads. The dialog closes. A toast reads "Expenses exported as expenses-2026-12-01-to-2026-12-09.csv". Focus is back on Export My Expenses. |
| H4 | Open that file in a text editor. | Header row exactly `Date,Description,Category,Amount,Currency,Notes`, then E2, E3, E4 rows only (3 rows, the two 2026-12-09 rows in either order). |
| H5 | Open the export again, set End Date to 2026-12-31, select Download CSV. | File expenses-2026-12-01-to-2026-12-31.csv downloads and matches the expected December file. Toast names that file. |
| H6 | Open the same file in Excel, Google Sheets, and Numbers. | Six columns, header on top, every value in its own cell, 8 data rows. |
| H7 | Compare each row with the expense as shown in the product. | Every date, description, category, amount, and currency code matches. The EUR and JPY rows show their original amounts, not converted. |
| H8 | Repeat H1 to H5 on iOS Safari and Android Chrome. | Same results. Button keeps its visible text label (never icon only, never in a menu). Date fields stack, Start above End. Cancel and Download CSV sit side by side, each half width. |
| H9 | Repeat H5 as every other role that can see the list. | Every role sees the button and gets a file with only their own expenses. |

## Edge Cases

| # | Scenario | What should happen |
|---|---|---|
| X1 | Single day: 2026-12-09 to 2026-12-09. | File expenses-2026-12-09-to-2026-12-09.csv with E3 and E4 only (2 rows). |
| X2 | Created date versus expense date: range 2026-11-01 to 2026-11-30. | File contains E1 (2026-11-30) and E10 (dated 2026-11-15, created in December). E11 (dated December, created in November) is absent. |
| X3 | Range in the future: 2027-01-01 to 2027-01-31. | Export runs, file contains E8 only. No date limit stops you picking 2027 dates. |
| X4 | Range with no expenses: 2025-01-01 to 2025-01-31. | No file downloads. Dialog stays open with both dates kept. Info message: "You have no expenses from Jan 1, 2025 to Jan 31, 2025, so no file was downloaded. Choose a different date range." Focus stays on Download CSV. |
| X5 | Brand new user with no expenses at all. | Button is visible and enabled on the list's existing empty state. Download CSV with the default range shows C2, no file. |
| X6 | End before start: Start 2026-12-10, End 2026-12-05, then select Download CSV. | No export runs. Below End Date: "End date can't be before the start date. Choose an end date on or after Dec 10, 2026." Field has a red border and error icon. Focus moves to End Date. Download CSV does not look disabled. |
| X7 | Fix X6 by setting End Date to 2026-12-10. | Error clears immediately. Download CSV works. |
| X8 | Clear Start Date, then tab away. Then clear End Date and tab away. | "Enter a start date to continue." below Start Date; "Enter an end date to continue." below End Date. Download CSV runs nothing and moves focus to Start Date (the first invalid field). |
| X9 | Change Start Date to 2026-12-20 while End Date is 2026-12-09. | Error appears below End Date (not Start Date). |
| X10 | Over 10,000: range with 10,001 own expenses. | No file. Warning message: "Exports can include up to 10,000 expenses. You have more than that from [start] to [end], so no file was downloaded. Choose a shorter date range." Dates kept, fields not marked as errors. |
| X11 | After X10, shorten the range to one with 10,000 or fewer. | Message clears when a date is edited. Download CSV gives a complete file. No need to close and reopen. |
| X12 | Export failure (forced, see Not Testable). | No file. Error message: "Couldn't export your expenses, so no file was downloaded. Select Download CSV to try again." Dates kept. Selecting Download CSV again retries and, once the failure is cleared, downloads the file. |
| X13 | Double click or rapidly tap Download CSV. | Exactly one file downloads, one toast. |
| X14 | Press Escape while "Exporting…" shows. | Same as Cancel: dialog closes, no file then or later, no toast, focus on Export My Expenses. |
| X15 | Cancel with no attempt, then reopen after changing dates. | Nothing downloads. Reopened dialog shows 2026-12-01 to 2026-12-09 again, not the edited dates. |
| X16 | Messages appear before any file. During X4 and X10, watch the browser's downloads indicator. | No download starts at any point, including a file that starts and then fails. |
| X17 | Receipts: export the range containing the expense with a receipt. | No receipt file, link, file name, or extra column anywhere in the CSV. Still exactly 6 columns. |
| X18 | Status column absent. | No Status column; all non deleted statuses (Status 1, 2, 3 in the set) appear as rows. |
| X19 | Snapshot: start a 10,000 row export; while "Exporting…" shows, on a second device edit E2's amount to 999.00, delete E7, and add a new expense dated 2026-12-02. | The file shows E2 as 1234.50, still includes E7, and does not include the new 2026-12-02 expense. A second export straight after shows 999.00, no E7, and includes the new expense. |
| X20 | Prefill on the 1st: set "today" to 2027-01-01 (see Not Testable). | Dialog prefills 2027-01-01 to 2027-01-01. |
| X21 | Leave the dialog open across midnight (2026-12-09 into 2026-12-10). | End Date still shows 2026-12-09 after midnight. |
| X22 | Prefilled End Date matches the product's "today": open a new expense form, note its prefilled date, then open the export dialog. | Export End Date equals the new expense's prefilled date. If the product prefills no date, End Date equals the device date. |
| X23 | Expense data unchanged: note E2's details and any "last edited" info, export, then reopen E2. | Nothing changed on E2 or any other exported expense. |

## Accessibility

| # | Check | Pass looks like |
|---|---|---|
| A1 | Keyboard only: Tab to Export My Expenses, press Enter. | Dialog opens; focus on Start Date. Tab order: Start Date, End Date, Cancel, Download CSV (then a close control, if the product's dialog has one). Tab never leaves the dialog while it is open. |
| A2 | Complete H3 and X6 by keyboard only, then Escape. | Every step works without a mouse. Escape closes the dialog and focus returns to Export My Expenses. |
| A3 | Visible focus on every control: button, both dates, Cancel, Download CSV, toast Dismiss. | A clearly visible focus ring each time, never hidden behind the toast or a sticky header. |
| A4 | Screen reader (VoiceOver on Mac and iPhone, NVDA or TalkBack): open the dialog. | Title "Export My Expenses" and the helper text are read. Date fields are read as "Start Date" and "End Date", required. The download icon is not read. |
| A5 | Screen reader: select Download CSV. | "Exporting your expenses" is announced once. The button is reported as busy. On success, "Expenses exported as expenses-....csv" is announced. |
| A6 | Screen reader: trigger C2, C7, C3 (X4, X10, X12). | Each message is announced once (not twice) and in full. C7 and C3 interrupt; C2 waits for a pause. |
| A7 | Screen reader: trigger X6 on submit. | Focus lands on End Date and the C6 message is read with it. Field reported as invalid. |
| A8 | Color is never the only signal. | Info, warning, error messages and field errors each have an icon and text, not just color. |
| A9 | Contrast (use a contrast checker on the built screen). | Body and message text at least 4.5:1 on its background; icons, field error borders, and focus ring at least 3:1. |
| A10 | Target size on phone. | Export My Expenses, Cancel, Download CSV, date fields, toast Dismiss each at least 44 by 44 px with space between. |
| A11 | Browser zoom 400% on desktop (about 320 px wide) and phone text size at 200%. | Button label not cut off or turned into an icon; dialog fields stack; buttons grow and wrap rather than truncate; messages fully readable without sideways scrolling. |
| A12 | Phone with on screen keyboard or date picker open. | The focused field and the message area stay visible; dialog scrolls as a whole. |
| A13 | Turn on Reduce Motion (OS setting). | Dialog and toast appear without sliding or fading; spinner does not spin; "Exporting…" text still shows. |
| A14 | Toast behavior. | Stays at least 5 seconds; stays while hovered or focused; Dismiss closes it; no other button in it. |

## Regression Recheck

- Main expense list filters, sorting, row content, and empty state look and behave as before, and any applied filters are still applied after an export or Cancel.
- The existing primary action in the list header (for example Add Expense) still works and is still the most prominent control.
- List loading and list error states: Export My Expenses stays visible and enabled while the list loads and when it fails to load.
- Expense records are unchanged after exporting (X23) and no export entry appears in any audit or activity history for the expense or the user.
- Existing toasts and dialogs elsewhere on the list still look and behave as before.
- Manager and admin views of the list still show the same people's expenses as before.

## Communications Check

No communications impact to test. One sanity check: after H5, Test User A's email inbox and in app notifications show nothing new related to the export.

## Not Testable from UI

- 10,000, 10,001, and 10,025 row ranges (items 2 and 3, X10, X11), requires bulk seeded fake expenses for one test user.
- Export failure (X12), requires a backend or network condition that makes the export fail on demand (for example dropping the connection after Download CSV in browser dev tools, if that produces C3).
- Snapshot behavior (X19), requires an export slow enough to edit on a second device while it runs; the 10,000 row set may be enough, otherwise a throttled network.
- Cancel with no later file (item 8, X14), requires the same slow export.
- Prefill on the 1st and across midnight (X20, X21), requires control over the device clock or the product's notion of today for the test user.
- Product "today" differing from device date (ticket AC on time zones), requires a test user whose product time zone differs from the device's, opened just after midnight on the 1st.
- No audit entry (Rule 27), requires access to the audit or activity history, or someone who can check it.
- Status coverage (X18), requires test expenses in every status the product has.

## Build Differences to Verify

The prototype at `prototypes/expense-csv-export/index.html` differs from the brief in these ways. Check the real build against the brief, not the prototype:
- **Today:** prototype uses the device date. The real build must use the product's existing "today" (X22) and only fall back to the device date if there is none.
- **No close control on the dialog:** if the real dialog has a close (X) control, it must behave like Cancel, including while exporting (no file later, focus returns to Export My Expenses), and sit last in tab order.
- **Display date format:** C2, C6, and C7 dates must use the product's usual display format, not "Dec 1, 2026" unless that is the product format.
- **Byte order mark and line endings (not in the brief):** in Excel, Google Sheets, and Numbers, the first header cell reads exactly "Date" with no stray characters before it, and accented letters and emoji display correctly. In a text editor, no blank row appears between data rows.
- **Toast timing:** prototype shows it for 6 seconds; the real build needs at least 5 seconds (A14).
- **Prototype message area:** the C7 and C3 alerts sit inside a polite live region, which can cause double or delayed announcements. Confirm each is announced once in the real build (A6).
- **Over 10,000 and failure** were simulated in the prototype, so the real counting and failure handling are untested until items 2 and 3, X10, X12 run against real data.

## Retest Burden

Moderate. Any fix to file generation (columns, formats, escaping, encoding) forces a rerun of H4 to H7, items 4 to 7, and X1 to X3 on desktop and both phone browsers. Any fix to counting, ownership, or deleted handling forces a rerun of items 1 to 3, X10, X11, X16, and X18. Dialog or copy fixes need only the affected rows plus A1 to A7.
