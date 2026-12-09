# Build Notes: Export expenses as CSV

Prototype: `prototypes/expense-csv-export/index.html` (single file, no dependencies). Built from `brief.md` on 2026-12-09. Fake sample data only.

## How to preview
Open the file in a browser, or serve the folder (`python3 -m http.server` in `prototypes/expense-csv-export/`) and open the local address. The grey "Prototype controls" bar is not part of the product. It switches the viewer (regular user or manager) and forces the next export outcome (normal, over 10,000, failure, slow for testing Cancel).

## Differences from the brief
- **"Today":** the prototype has no product convention, so it uses the device date (the Rule 7 fallback).
- **Over 10,000 and failure:** simulated with the prototype controls. The sample data has about 15 of the user's expenses.
- **No dialog close control:** the dialog has Cancel and Escape only. The brief lists a close control only "if any" exists in the product.
- **Display date format:** placeholders `{start_date}` and `{end_date}` use "Dec 1, 2026" as a stand in for the product's usual display format.
- **File encoding:** the CSV starts with a UTF-8 byte order mark so spreadsheet apps show accented letters and emoji correctly. Rows end with CRLF. Not specified in the brief; flag for dev.
- **List:** the expense list, its filters, the status pills and the Add Expense button are stand ins for the real product. Add Expense does nothing beyond a toast.
- **Toast:** visible 6 seconds, pauses on hover or focus, has a Dismiss control.

## Verified in a browser (desktop 1200 px and phone 375 px)
- Dialog opens with focus on Start Date, prefilled from the 1st of the month through today.
- A list filter (Category: Meals) was applied and the file still had every one of the user's expenses in range (Rule 9).
- File named `expenses-<start>-to-<end>.csv`; header row and column order exact; oldest first; two decimals including JPY (14720.00); refund -25.00; blank category cell; commas, quotes, line breaks, emoji and accented letters escaped correctly.
- Deleted expense, other people's expenses, and a future dated expense outside the range were left out.
- Success closes the dialog, returns focus to Export My Expenses, and shows C8 naming the exact file.
- C6 shows on end before start, and submit moves focus to End Date.
- C2, C7 and C3 show in the dialog message area with the dates kept; no file downloads.
- Cancel during a slow export: no file then or later, dialog closes, focus returns to the export button, no toast.
- Phone width: fields stack, buttons half width in one row, banner fits without clipping.

## UX standards review gate
- [x] User's goal and next action are obvious (one secondary entry point, one primary action in the dialog)
- [x] Decisions trace to Laws of UX (per ux-spec.md: Jakob's, Hick's, Fitts's, Doherty, Peak End)
- [x] Accessibility floor: semantic dialog with label and description, visible labels, `aria-invalid` and described errors, live regions (C2 polite, C7 and C3 alert, C4 polite, C8 polite), 44 px targets, visible focus ring, reduced motion respected, icons paired with text
- [x] Required states: default, empty, loading, error, success, disabled (in progress lock only), permission limited (manager view)
- [x] Reuses standard components only (buttons, native dialog, native date input, banner, toast)
- [x] Smallest change that solves the ticket; no scope added

## Fix after QA review (2026-12-09)
- The dialog message area now sets its politeness (polite for C2, assertive for C7 and C3) before inserting the message, instead of nesting `role="alert"` inside a polite live region. Each message is announced once.
