# Example: one ticket, start to finish

This folder shows a complete run of Agile Team Flow on a made up product, **Tally**, a simple personal expense tracker. Everything here is sample data.

The request was one line:

```
/run-ticket Users keep asking for a way to export their expenses as CSV
```

## What happened, stage by stage

| # | Stage | Agent | What came out | File |
|---|---|---|---|---|
| 1 | Intake | Conductor | Created the ticket folder and saved the raw request | [`source.md`](source.md) |
| 2 | PM, draft | product-manager | First draft of the ticket, with 3 open decisions and 4 copy needs. Proposed lane: Maintenance | [`ticket.md`](ticket.md) |
| 3 | Blocked | Conductor | Asked the Product Owner all 3 questions in one message | |
| 4 | Answered | Product Owner | `/answer export-csv D1: date range, default this month  D2: Maintenance confirmed  D3: exclude deleted` | |
| 5 | PM, fold | product-manager | Folded the answers into the body, logged them in the Revision Log | [`ticket.md`](ticket.md) |
| 6 | UX | ux-ui | Flow, every state, accessibility notes, 5 copy slots | [`ux-spec.md`](ux-spec.md) |
| 7 | Copy | copywriter | Final wording; reused one approved snippet | [`copy.md`](copy.md) |
| 8 | PM, fold | product-manager | Approved copy pasted into the ticket | [`ticket.md`](ticket.md) |
| 9 | Gate | delivery-orchestrator | Checklist passed; wrote the Implementation Brief | [`brief.md`](brief.md) |
| 10 | Prototype | Conductor | Built a clickable prototype from the brief, noted one difference | [`build-notes.md`](build-notes.md) |
| 11 | QA Plan | qa | Risk first test plan, including accessibility and a retest note | [`qa-plan.md`](qa-plan.md) |
| 12 | Ready for Dev | Conductor | Summary shown, tracker write offered | [`state.json`](state.json) |

## Things worth noticing

- **It asked instead of guessing.** The original request never said what date range, which columns, or what happens to deleted expenses. The PM agent turned each gap into a `DECISION REQUIRED` item rather than picking an answer.
- **Answers landed in the ticket body.** After `/answer`, the decisions went into the Business Rules and the Revision Log, not into a side thread.
- **UX caught an accessibility gap.** The draft had the export start with no feedback. The UX spec added a live region announcement and a visible progress state (Doherty Threshold, WCAG status messages).
- **Copy reused what existed.** The error message reuses the approved "Save failed, input kept" pattern instead of inventing a new one.
- **The gate checked readiness, not quality of prose.** It confirmed every copy slot had approved text and no decisions were open before writing the brief.
- **QA looked for what breaks.** Commas inside notes, currency symbols and time zones at the edge of the range are tested first.

## Decision log entries from this run

```
Ticket: Export expenses as CSV
Question: Which expenses does an export include?
Decision: A user chosen date range, defaulting to the current month
Decided by: Product Owner
Date: 2026-12-02

Ticket: Export expenses as CSV
Question: Which lane does this fall in?
Decision: Maintenance (small improvement inside the existing Expenses workflow)
Decided by: Product Owner with Stakeholder
Date: 2026-12-02

Ticket: Export expenses as CSV
Question: Are deleted expenses included?
Decision: No. Only active expenses are exported
Decided by: Product Owner
Date: 2026-12-02
```
