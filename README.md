# Agile Team Flow

**A virtual Agile team for Claude Code.** Five specialist agents (Product Manager, UX/UI, Copywriter, Delivery Orchestrator, QA) take an idea from rough notes to a dev ready brief and test plan. You stay the Product Owner and make every real decision.

> AI writes specs fast. It also fills every gap with a confident guess. Agile Team Flow is built around the opposite habit: agents surface open questions, route them to the person who owns the call, and refuse to move a ticket forward until it is actually ready.

<!-- Demo GIF: record it with docs/demo/RECORDING.md, then uncomment the next line -->
<!-- ![Demo: an idea going through the Agile Team Flow pipeline](docs/demo/demo.gif) -->

## Who it's for

- **Solo PMs** who want a second brain that pushes back on vague requirements
- **Developers and vibe coders** tired of agents building the wrong thing from a fuzzy prompt
- **Small teams** with no real process yet, or a process that needs retooling

## What makes it different

Plenty of tools draft a PRD, and plenty turn a spec into code. This kit owns the step in between, where real teams usually break down:

| | What it does |
|---|---|
| 🚨 **Decisions, not guesses** | Open questions become `DECISION REQUIRED` items with an owner. Nothing gets silently assumed. |
| 📄 **One source of truth** | Every answer is folded back into the ticket body, with a revision log and a drift check. No decisions buried in comments. |
| 🚦 **A real readiness gate** | A checklist decides whether a ticket is ready to build. Yes or no, with what's missing. |
| ♿ **Quality built in** | Laws of UX, WCAG 2.2 AA, impact checks, and testability review run on every ticket, not as an afterthought. |
| 🔒 **Confirm then execute** | Nothing is written to your tracker or published without your explicit OK. |

It works alongside your other tools. Export the finished brief to Linear, Jira, GitHub Issues or ClickUp, or hand it straight to your coding agent.

## How it works

```mermaid
flowchart LR
    A["/run-ticket"] --> PM[Product Manager]
    PM -->|has UI| UX[UX/UI]
    PM -->|no UI| G
    UX --> G[Delivery Orchestrator<br/>readiness gate]
    PM -. copy needed .-> C[Copywriter]
    UX -. copy needed .-> C
    C -. fold into ticket .-> PM
    PM -. open questions .-> B{{Blocked:<br/>waiting on you}}
    B -->|/answer| PM
    G -->|pass| P[Prototype]
    P --> QA[QA test plan]
    QA --> R([Ready for Dev])
    PM -. not in scope .-> K[(Parked)]
```

The main Claude Code session acts as the **Conductor**. It routes work between agents, keeps each ticket's state, asks you questions in one batch, and owns every external write. Each agent ends its work with a structured HANDOFF block, so nothing gets lost between roles.

| Agent | Owns | Never decides |
|---|---|---|
| Product Manager | What the system must do: business rules, acceptance criteria, impact checks | How it's built, size, scope |
| UX/UI | Flows, states, layout, accessibility | Business rules, final wording |
| Copywriter | Microcopy, errors, empty states, release notes | What the message must say |
| Delivery Orchestrator | Whether it's ready, plus the Implementation Brief | Scope, design, feasibility |
| QA | Risk first test plans, testability review, bug triage | Fixes, priority |

👉 See two full runs: the annotated walkthrough in [`examples/sample-ticket/`](examples/sample-ticket/), one feature request taken from rough idea to test plan, and a real, unedited run in [`examples/real-run-export-csv/`](examples/real-run-export-csv/).

## Quick start

**Requirements:** [Claude Code](https://code.claude.com) and Node 18+ (for the Sprint Board).

1. Click **Use this template** at the top of this repo (or copy these files into the root of an existing repo). `CLAUDE.md` and `.claude/` must sit at the repo root, not in a subfolder.
2. Open the repo in VS Code (or any terminal) and start Claude Code from that folder. If it was already running, restart it so it loads the agents.
3. Run `/team-check` to confirm everything is wired up.
4. Fill in the placeholders it lists: your lanes and focus (`knowledge/team/operating-mode.md`), who decides what (`knowledge/team/roster.md`), and your design tokens (`knowledge/design/design-system.md`).
5. Try it:

```
/run-ticket Users keep asking for a way to export their data as CSV
```

## Commands

| Command | What it does |
|---|---|
| `/run-ticket <idea, notes, or ticket>` | Start a ticket, or continue one by title |
| `/answer <ticket> D1: ... D2: ...` | Answer open decisions; they get folded in and the pipeline resumes |
| `/status [ticket]` | What's where, and what's waiting on whom |
| `/pause` and `/resume` | Take a ticket out of the flow and back in |
| `/board` | Build a private Sprint Board (HTML) from ticket state |
| `/team-check` | Verify the setup |

You don't need the commands for everyday use. Just ask for a feature normally and the Conductor starts it as a ticket. Say "skip the flow" when you only want a quick fix.

## What's in the box

| Path | Purpose |
|---|---|
| `CLAUDE.md` | Conductor rules, stages, routing |
| `.claude/agents/` | The five agent definitions |
| `.claude/commands/` | Slash commands |
| `.claude/settings.json` | A hook that keeps the Conductor on the flow |
| `knowledge/team/` | Operating mode, roster, house style, how the team works |
| `knowledge/design/` | UX standards (Laws of UX, WCAG 2.2 AA) and your design system |
| `knowledge/copy/` | Voice and tone glossary, snippet library |
| `templates/` | Formats for the HANDOFF, ticket, spec, copy, brief and test plan |
| `sprint/` | Your ticket workspaces and decision log |
| `examples/` | A fully worked sample ticket |

## Make it yours

- **Change a role:** edit its file in `.claude/agents/`. Keep the HANDOFF block intact; routing depends on it.
- **Change your lanes:** edit `knowledge/team/operating-mode.md` and the Lane line in `templates/handoff.md`.
- **Connect a tracker:** add its MCP server to Claude Code and set `tracker.type` in `pipeline.config.json`. Without one, `ticket.md` is the finished artifact.
- **Add knowledge:** list the file under an agent's "Load first" section. Agents only read what they're told to, which keeps each one lean.

## FAQ

**Does it work without a tracker?** Yes. Tickets live as markdown in `sprint/tickets/`. Copy them anywhere.

**Will it write code?** Only at the Prototype stage, from an approved brief. The point is to know what to build before anything gets built.

**Is it heavy for tiny changes?** A bug with no UI skips UX, and you can skip the prototype on anything. Say "skip the flow" for a true one liner.

**Can I use it with other coding agents?** The agents are Claude Code subagents. The tickets, briefs and test plans it produces are plain markdown any tool can read.

## Contributing

Ideas, bug reports and new process templates are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
