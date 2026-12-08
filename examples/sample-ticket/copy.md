# Copy: Export expenses as CSV

## C1: Export button
- **Where:** Expenses header and dialog primary button
- **Reused snippet:** New
- **Limit:** 14
- **Text:**
  > Export CSV
- **Why:** Names the format so users know what they'll get; Title Case per glossary.

## C2: Empty range
- **Where:** Export dialog, empty state
- **Reused snippet:** New
- **Limit:** 70
- **Text:**
  > No expenses between {start} and {end}. Try a different range.
- **Placeholders:** `{start}`, `{end}`: always present (required fields)
- **Why:** Says what happened and the next step.

## C3: In progress announcement
- **Where:** Live region, screen readers only
- **Reused snippet:** New
- **Text:**
  > Preparing your export

## C4: Success toast
- **Where:** Toast on the Expenses page
- **Reused snippet:** New
- **Limit:** 40
- **Text:**
  > Export ready. Check your downloads.

## C5: Failure
- **Where:** Export dialog, error state
- **Reused snippet:** "Save failed, input kept" (adapted)
- **Limit:** 70
- **Text:**
  > Couldn't create the export. Your dates are still here. Try again.
- **Why:** Matches the approved pattern so errors read the same across the app.

## Proposed snippets
- **Name:** Empty result, suggest a change
- **Use Case:** A filter or range returns nothing and the user can adjust it
- **Text:**
  > No {things} between {start} and {end}. Try a different range.
