# Recording the demo GIF

The README shows `docs/demo/demo.gif`. Aim for 30 to 45 seconds, under 10 MB so GitHub renders it inline.

## Shot list

1. **Hook (3s):** the repo open in VS Code, Claude Code panel visible.
2. **Ask (5s):** type `/run-ticket Users keep asking for a way to export their expenses as CSV`.
3. **It pushes back (8s):** the PM agent returns 3 `DECISION REQUIRED` questions in one message. Pause here; this is the money shot.
4. **Answer (5s):** type `/answer export-csv D1: date range, default this month  D2: Maintenance confirmed  D3: exclude deleted`.
5. **The flow runs (10s):** speed up through UX, Copy, Gate, QA. Let the one line stage updates show.
6. **Payoff (6s):** open `sprint/tickets/draft-export-csv/` showing ticket, spec, copy, brief and test plan; then `/board` with the Sprint Board in a browser.

Cut all waiting. Speed up anything slower than about a second per stage.

## Option A: screen recorder (easiest, shows VS Code)

- **Mac:** [Kap](https://getkap.co) records a region and exports GIF directly.
- **Windows:** [ScreenToGif](https://www.screentogif.com) records and lets you delete or speed up frames.

Record the real run at normal speed, then trim and speed up in the editor.

## Option B: scripted terminal recording

[VHS](https://github.com/charmbracelet/vhs) records a terminal from a script, so you can rerun it after changes. Install it (`brew install vhs`), then from the repo root:

```
vhs docs/demo/demo.tape
```

Claude Code's response time varies, so adjust the `Sleep` lines in `demo.tape` after a first run. This shows the terminal version of Claude Code rather than the VS Code panel.

## After recording

Save it as `docs/demo/demo.gif`, then uncomment the demo image line near the top of the README.
