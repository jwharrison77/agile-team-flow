# Contributing

Thanks for helping make Agile Team Flow better. This project is a process as much as a codebase, so the most useful contributions are often about how the team works, not just the files.

## Good ways to help

- **Report a misfire.** An agent skipped a stage, guessed instead of asking, or ignored a rule. Open a bug with the prompt you used and what happened.
- **Share a process template.** An operating mode, roster and lane setup that works for a kind of team (agency, two person startup, open source maintainer, Scrum lite).
- **Improve an agent.** Tighter instructions, a missing check, a clearer HANDOFF.
- **Add an example.** A worked ticket in `examples/` for a different kind of change (a bug, a no UI change, a parked request).

## Ground rules

1. **Agents surface decisions; they don't make them.** Changes that let an agent decide scope, priority, lane or feasibility on its own won't be merged.
2. **Keep the HANDOFF format stable.** The Conductor routes on it. If you need a new field, add it to `templates/handoff.md` and the routing rules in `CLAUDE.md` in the same change.
3. **Accessibility stays in the definition of done.** WCAG 2.2 AA checks are not optional.
4. **Keep agents lean.** Each agent only loads the files listed under its "Load first." Don't add global reads.
5. **Follow the house style** in `knowledge/team/house-style.md`, including no em or en dashes.
6. **No real customer data** anywhere, including examples.

## Making a change

1. Fork the repo and create a branch.
2. Make your change, then run `/team-check` in a fresh Claude Code session from the repo root.
3. If you changed an agent or the routing, run one ticket end to end with `/run-ticket` and note in your PR what happened.
4. Open a pull request describing what changed and why.
