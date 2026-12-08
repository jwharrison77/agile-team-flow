# Changelog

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
