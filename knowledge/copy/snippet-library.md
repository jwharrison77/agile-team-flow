# Snippet Library

Reusable, approved user facing language. The copywriter checks here first and reuses before drafting new copy. New snippets are added only after the Product Owner approves them from "Proposed snippets" in a ticket's `copy.md`. The copywriter agent never edits this file directly.

Format:

```
## [Snippet name]
- **Use Case:** [when this applies]
- **Text:**
  > [copy, with {placeholders}]
- **Source:** [ticket title]
- **Approved by:** [name, date]
```

## Starter snippets (generic, edit freely)

## Save failed, input kept
- **Use Case:** A save fails and the user's input is preserved
- **Text:**
  > Couldn't save the {thing}. Your changes are still here. Try again.
- **Source:** Starter
- **Approved by:** [pending]

## Required field, name the way out
- **Use Case:** Inline validation when a required field is empty and save is blocked
- **Text:**
  > Enter a {thing} to continue.
- **Source:** Starter
- **Approved by:** [pending]

## Character limit announcements
- **Use Case:** Screen reader live region for a text input with a limit
- **Text:**
  > {remaining} characters left
  > {limit} character limit reached
- **Source:** Starter
- **Approved by:** [pending]
