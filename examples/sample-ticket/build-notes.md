# Build Notes: Export expenses as CSV

Prototype: `prototypes/export-csv/index.html` (sample data only).

## Differences from the brief
1. The prototype fakes the download with a generated file in the browser. A real build would create the file from stored data; the column order, formatting and file name match the brief.

## Review gate (ux-standards)
- All required states reachable from a "Scenario" switcher in the prototype's corner (demo only, not part of the product).
- Keyboard path and focus return checked by hand.
- Contrast checked against the design system tokens.
