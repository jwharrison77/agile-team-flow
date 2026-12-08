# VHS script for the README demo. Run from the repo root: vhs docs/demo/demo.tape
# Claude Code timing varies: tune the Sleep values after your first run.

Output docs/demo/demo.gif

Set Shell "bash"
Set FontSize 16
Set Width 1280
Set Height 760
Set Padding 24
Set TypingSpeed 35ms

Type "claude"
Enter
Sleep 5s

Type "/run-ticket Users keep asking for a way to export their expenses as CSV"
Enter
Sleep 45s

Type "/answer export-csv D1: date range, default this month  D2: Maintenance confirmed  D3: exclude deleted"
Enter
Sleep 120s

Type "/status"
Enter
Sleep 10s
