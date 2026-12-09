# Changelog

## 0.1.1

Fixes from the first real test run.

- product-manager: asks at most 5 blocking questions per round, gives options and a recommended answer for each, records every other gap as a ⚠️ Assumption with a named default, and opens only one round per stage
- ux-ui and copywriter: ask only about what blocks their work; anything else becomes a ⚠️ Assumption
- delivery-orchestrator: ⚠️ Assumptions no longer fail the Gate (only open 🚨 DECISION REQUIRED items do), and every assumption is carried into the brief
- Conductor (`CLAUDE.md`): shows at most 5 questions at once and sends any extras back to the agent to become assumptions
- `/team-check`: unfilled template placeholders are reported as "Expected (template placeholder)" under "Fill these in when you adopt the kit" and no longer affect the verdict
- qa: plan mode tests that spreadsheet files (CSV or Excel) do not run values starting with =, +, - or @ as formulas
- New example: a real, unedited run in `examples/real-run-export-csv/`, linked from the README next to the annotated walkthrough

## 0.1.0 (first public release)

- Five Claude Code subagents: product-manager, ux-ui, copywriter, delivery-orchestrator, qa
- Conductor rules in `CLAUDE.md` with stages, routing, and confirm then execute for external writes
- Default behavior: build requests start as tickets unless you say to skip the flow
- UserPromptSubmit hook that keeps the main session on the flow
- Shared UX standards (Laws of UX, WCAG 2.2 AA, required states, review gate), always loaded
- Commands: `/run-ticket`, `/answer`, `/status`, `/pause`, `/resume`, `/board`, `/team-check`
- Templates for HANDOFF, state, enhancement and bug tickets, UX spec, copy, brief, and test plan
- Private Sprint Board built from ticket state (Node, no dependencies)
- Worked example ticket in `examples/sample-ticket/`
