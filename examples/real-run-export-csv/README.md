# Real run: Export expenses as CSV

This is a real, unedited run of the kit from one `/run-ticket` request:

> Users keep asking for a way to export their expenses as CSV

One person answered as Product Owner, Stakeholder, and Tech Lead. No tracker was connected, so `ticket.md` is the final ticket. All data in the prototype is fake sample data.

For a shorter, annotated walkthrough, see [`../sample-ticket/`](../sample-ticket/).

## Stages, in order

| Stage | Agent | File produced |
|---|---|---|
| Intake | Conductor | `source.md` (the request as typed), `state.json` |
| PM draft | product-manager | `ticket.md` |
| Answers folded | product-manager | `ticket.md` updated, `drift.md` |
| Copy | copywriter | `copy.md` |
| UX | ux-ui | `ux-spec.md` |
| Decisions recorded | delivery-orchestrator | `decision-log.md` |
| Gate | delivery-orchestrator | `brief.md` |
| Prototype | Conductor | `prototype/index.html`, `build-notes.md` |
| QA Plan | qa | `qa-plan.md` |
| Ready for Dev | Conductor | `state.json` history shows every step |

The answer rounds, folds, and copy updates repeated several times before the Gate passed. `state.json > history` lists each one with its time.

## Open the prototype

Double-click `prototype/index.html`. It opens in your browser with no setup. The grey bar at the top is a prototype control, not part of the product: it switches the viewer and forces outcomes such as "over 10,000 expenses" or "export fails".
