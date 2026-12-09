# Copy: Export expenses as CSV

Checked against the surfaces set in `ux-spec.md`. CSV column headers (Date, Description, Category, Amount, Currency, Notes) were set by the Product Owner and are not included here.

**Approval:** The Product Owner approved C1 to C8 as written on 2026-12-09 (D4). This includes "Select" as the instruction verb (C3) and the limit shown as 10,000 (C7). The two optional C5 variants (dates in the helper text, and "Includes expenses on both dates") were not adopted. The date range uses the date on the expense (round 2, Question 1), so C5 needs no extra sentence.

## C1: Export button label
- **Where:** Secondary button in the main expense list header, desktop and mobile, default state. Always a visible text label, on mobile too (never icon only). Shown to every role, including users with no expenses.
- **Reused snippet:** New
- **Limit:** 20 characters. This is 18.
- **Text:**
  > Export My Expenses
- **Why:** "My" tells managers and admins who can see other people's expenses that the export covers only their own. It is still accurate for users who only see their own expenses.
- **Note for ux-ui and dev:** The visible label is the accessible name. The download icon is decorative and hidden from screen readers.

## C5: Date range choice
- **Where:** Export dialog, opened from C1. Desktop and mobile. The title labels the dialog and the helper text describes it, so both are read when it opens.
- **Reused snippet:** New
- **Limit:** Title 30 characters (this is 18). Button labels 14 characters each (12 and 6).
- **Text:**
  - Title:
    > Export My Expenses
  - Helper text, below the title:
    > Includes only your own expenses. The dates are set to this month. Change them to export a different range.
  - Start field label:
    > Start Date
  - End field label:
    > End Date
  - Confirm button (downloads the file):
    > Download CSV
  - Cancel button:
    > Cancel
- **Why:** The title matches the button the user just selected. The helper text states the "own expenses" rule once, without mentioning other people, and says the default can be changed. "Download CSV" says exactly what happens next, because the file downloads right away (Rule 21). "Set to this month" stays accurate however the default range is defined, because the filled in dates show it.

## C2: Nothing to export in the chosen range
- **Where:** Info banner in the export dialog's message area, above the buttons, after the user selects "Download CSV" and the range has no expenses. No file downloads. The dialog stays open with the chosen dates kept. Announced politely. Clears when the user edits a date.
- **Reused snippet:** New
- **Limit:** About 140 characters with the dates filled in. This is about 125 with long form dates (for example "December 31, 2026").
- **Text:**
  > You have no expenses from {start_date} to {end_date}, so no file was downloaded. Choose a different date range.
- **Placeholders:**
  - `{start_date}`, `{end_date}`: the chosen range in the product's usual display date format. Fallback (use the whole sentence below if either is empty):
    > You have no expenses in this date range, so no file was downloaded. Choose a different date range.
- **Why:** Says what happened (nothing to export, no file), why ("you have no expenses", which also covers a manager who sees other people's expenses in that range), and what to do next. It is not worded as an error because nothing went wrong, which matches the neutral info styling.

## C7: Too many expenses in the chosen range
- **Where:** Warning banner in the export dialog's message area (same place as C2), after the user selects "Download CSV" and the chosen range has more than 10,000 of the user's expenses (Rule 22). No file downloads. The dialog stays open with the chosen dates kept. Announced as an alert. Clears when the user edits a date.
- **Reused snippet:** New. Follows the same structure as C2.
- **Limit:** About 180 characters with the dates filled in. This is about 170 with long form dates.
- **Text:**
  > Exports can include up to 10,000 expenses. You have more than that from {start_date} to {end_date}, so no file was downloaded. Choose a shorter date range.
- **Placeholders:**
  - `{start_date}`, `{end_date}`: the chosen range in the product's usual display date format. Fallback (use the whole text below if either is empty):
    > Exports can include up to 10,000 expenses. You have more than that in this date range, so no file was downloaded. Choose a shorter date range.
- **Why:** States the limit so the user knows how much to shorten the range, says nothing was downloaded, and gives the one fix that works. It does not say "try again" because retrying the same range cannot help. "You have" keeps the own expenses framing from C2.
- **Note for dev:** Write 10,000 with the product's usual number separators.

## C3: Export failed
- **Where:** Danger banner in the export dialog's message area (same place as C2 and C7), after the user selects "Download CSV" and the export fails. No file downloads. The dialog stays open with the chosen dates kept. Announced as an alert. There is no separate retry button; the user retries with "Download CSV".
- **Reused snippet:** Adapted from "Save failed, input kept". Keeps its "Couldn't {action}" opening. The closing "Try again." is replaced with a sentence that names the button, because this banner has no retry button of its own.
- **Limit:** About 100 characters. This is 91.
- **Text:**
  > Couldn't export your expenses, so no file was downloaded. Select Download CSV to try again.
- **Why:** Says what failed, confirms no partial file was saved, and points to the one way to retry. Retrying can help here because the failure is not caused by anything the user entered. A range over the 10,000 expense limit is not a failure and never shows this message; it shows C7, where retrying would not help.

## C4: Export in progress
- **Where:** While the file is being prepared, after "Download CSV" is selected. Short version is the visible text inside the "Download CSV" button, next to a spinner. Full version is announced only, through a polite status message, and is never shown.
- **Reused snippet:** New
- **Limit:** Short version 12 characters (this is 10). Full version: none.
- **Text:**
  - Short version, inside the button:
    > Exporting…
  - Full version, announced only:
    > Exporting your expenses
- **Why:** Short, present tense, and plain. It says nothing about waiting or being notified later, because the file always downloads right away (Rule 21).
- **Note for dev:** The short version uses a single ellipsis character. If three periods are used instead it is 12 characters, still within the limit. The announced version has no ellipsis because some screen readers read it aloud as "dot dot dot".

## C6: Invalid date range
- **Where:** Inline field error directly below End Date when the end date is before the start date. The required variants sit below whichever field is empty. Announced when it appears. "Download CSV" stays enabled, but selecting it while a date is invalid sends nothing and moves focus to the first invalid field.
- **Reused snippet:** New (main message). "Required field, name the way out" reused as is for the required variants.
- **Limit:** About 90 characters. This is about 90 with a long form date, 85 with a short one.
- **Text:**
  > End date can't be before the start date. Choose an end date on or after {start_date}.
- **Placeholders:** `{start_date}`: the chosen start date in the product's usual display date format. Fallback:
  > End date can't be before the start date. Choose a later end date.
- **Why:** Names the field, says what is wrong, and gives the fix. It sits on the end date because that is the field most likely to change.
- **Required variants (a date field is cleared):**
  > Enter a start date to continue.
  > Enter an end date to continue.

## C8: Export finished
- **Where:** Toast on the main expense list after the file downloads and the export dialog closes. Uses the product's existing toast. The same text is announced politely through the toast component. No action button.
- **Reused snippet:** New
- **Limit:** About 100 characters including the file name. This is 58 with a typical file name.
- **Text:**
  > Expenses exported as {file_name}
- **Placeholders:**
  - `{file_name}`: the exact name of the downloaded file per Rule 23, for example expenses-2026-12-01-to-2026-12-31.csv. It must match the real file name character for character. Fallback, if the name is not available:
    > Expenses exported
- **Why:** Short past tense, as toasts are. "Exported" is true however the device handles the file, so it never claims where the file was saved, and it promises nothing later. Naming the file tells users what to look for in their downloads.

## Proposed glossary entries
```
Term or Concept: Export
Preferred: "Export" for the feature and the button that starts it (Export My Expenses) and for the finished result (Expenses exported); "Download" for the action that saves the file (Download CSV)
Avoid: "Save as CSV" or "Generate report" (they suggest something is stored in the product or a different feature); "saved to" or "in your Downloads folder" (the product cannot know where the file went)
Context: Expense export button, date range choice, related messages, success toast
```
```
Term or Concept: Own expenses
Preferred: "my expenses" on controls, "your own expenses" in helper text
Avoid: "personal expenses" (sounds like non work spending); mentioning other people or roles in customer facing copy
Context: Any control or message about exporting expenses
```
```
Term or Concept: Select (instruction verb)
Preferred: "Select" when copy tells the user to use a button, for example "Select Download CSV to try again"
Avoid: "Click" or "Tap" (each is wrong on one kind of device)
Context: Any message that names a control the user should use
```

The Product Owner approved "Select" as the verb for this ticket's copy (D4). Adding it to the glossary for all copy still needs the Product Owner's approval.

## Proposed snippets
- **Name:** Nothing in the chosen range
- **Use Case:** A user asks for data in a date range and there is none, so nothing is produced
- **Text:**
  > You have no {things} from {start_date} to {end_date}, so no file was downloaded. Choose a different date range.

- **Name:** Too many in the chosen range
- **Use Case:** A user asks for data in a date range that is over a size limit, so nothing is produced
- **Text:**
  > Exports can include up to {limit} {things}. You have more than that from {start_date} to {end_date}, so no file was downloaded. Choose a shorter date range.

- **Name:** End date before start date
- **Use Case:** Inline error on any date range input when the end date is earlier than the start date
- **Text:**
  > End date can't be before the start date. Choose an end date on or after {start_date}.

- **Name:** Export failed, retry with the same button
- **Use Case:** An export or download fails inside a dialog that has no separate retry button
- **Text:**
  > Couldn't export your {things}, so no file was downloaded. Select {button} to try again.

- **Name:** Export finished, name the file
- **Use Case:** Toast after a file download starts, when the product cannot know where the file was saved
- **Text:**
  > {Things} exported as {file_name}
