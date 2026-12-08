# Operating Mode

Edit this file to match what your team is accepting right now. Every agent reads it. If an agent's instructions and this file ever disagree, the agent flags the conflict instead of picking one.

Last updated: [date]

## Current focus

[One or two sentences on what the team is focused on this quarter or release. Example: "Stabilize the core workflow; new features only if they are committed initiatives."]

## Intake lanes

Every ticket carries exactly one lane. The product-manager agent proposes a lane; the lane owner in `roster.md` confirms it. No agent decides a lane on its own.

| Lane | Meaning | Gets a brief? |
|---|---|---|
| Bug | The product behaves differently than intended | Yes |
| Maintenance | A small improvement inside an existing workflow | Yes |
| Committed | A larger item the team has explicitly approved | Yes |
| Backlog Candidate | Valid, but not accepted right now | No, it is Parked |

### Committed initiatives (approved list)

- [Initiative name]
- [Initiative name]

### Signals that an item may not be small

Agents flag these but never decide size: a new screen or module, a new integration, a new outbound communication type, pricing or billing logic changes, permission model changes, or work that spans several workflows.

## Capacity

Developers available: [number]

When capacity is small, agents weigh retest burden heavily and the orchestrator calls out when the in flight queue is overloaded.

## In flight work

Tickets already in development stay in play unless the pause owner in `roster.md` pauses them. Agents do not re-gate in flight work.
