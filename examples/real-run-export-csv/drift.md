# Drift check: Export expenses as CSV

Body aligned through 2026-12-09.

| Date | Author | Decision | Reflected in body? | Proposed body edit |
|---|---|---|---|---|
| 2026-12-09 | Product Owner | Question 9: the file reflects expenses as they were at the moment Download CSV was selected; later changes appear in the next export | Yes | New Rule 31 (with two ⚠️ assumptions: limit and empty checks use the same moment; each Download CSV uses a new moment); new AC group "Changes during an export"; Data and reporting check; Edge Cases; Question 9 removed |
| 2026-12-09 | Product Owner | Question 10: "today" is the date the product already treats as today for that user (as when prefilling a new expense date); if none exists, the device date | Yes | Rule 7 rewritten (with ⚠️ assumption: prefill fixed while dialog stays open); three new AC under Starting an export; UX / UI Considerations; Edge Cases; Question 10 removed; product context gap notes the convention must be checked |
| 2026-12-09 | Product Owner | Question 8 (a): no role is blocked from exporting their own expenses | Yes | Rule 4 and Permissions check now confirmed; new AC for every role; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (b): future dates allowed in the range | Yes | Rule 5 confirmed; new AC (range ending in the future, future dated expense included); Edge Cases; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (c): range includes start and end dates | Yes | Rule 8 confirmed; AC "pending" note removed; new single day AC; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (d): only the dialog date range applies; all list filters ignored; C5 does not mention filters, no copy change | Yes | Rule 9 rewritten; AC strengthened (filters including a date filter) and new AC (dialog does not mention filters); UX / UI Considerations; Edge Cases; Out of Scope; C5 note (wording unchanged); ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (e): two decimals for every currency (1500 JPY as 1500.00) | Yes | Rule 18 confirmed; new AC; Edge Cases; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (f): no required order among expenses on the same date | Yes | Rule 19 confirmed; row order AC notes any order on the same date; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (g): empty category or notes is a blank cell | Yes | Rule 20 confirmed; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (h): 10,000 limit counts only the user's own non deleted expenses in the range | Yes | Rule 22 confirmed; AC rewritten as a testable case; Edge Cases; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (i): file name dates use YYYY-MM-DD | Yes | Rule 23 confirmed with single day example; file name AC adds example; ⚠️ removed |
| 2026-12-09 | Product Owner | Question 8 (j): general spreadsheet CSV, not shaped for a specific tool | Yes | Integrations check and Problem Statement confirmed; ⚠️ removed; Question 8 removed from Open Items |
| 2026-12-09 | Product Owner | D4: accepts the 10,000 limit (replaces "no maximum") | Yes | Rules 21 and 22, AC (Delivery and states) |
| 2026-12-09 | Product Owner | D4: approves copy C1 to C8 exactly as written in copy.md | Yes | User Facing Copy now holds the final approved text in block quotes, including fallbacks and C6 required variants |
| 2026-12-09 | Product Owner | D4: approves "Select" as the instruction verb | Yes | User Facing Copy intro; C3 |
| 2026-12-09 | Product Owner | D4: C7 shows the number 10,000 | Yes | Rule 22, C7, AC |
| 2026-12-09 | Tech Lead | D3: export works on mobile (phone web browser) | Yes | Summary, Rule 3, AC (Starting an export, Delivery and states), UX / UI Considerations; D3 block removed |
| 2026-12-09 | Tech Lead | D3: count is known before download starts, so C2 and C7 show before any file | Yes | New Rule 28, AC |
| 2026-12-09 | Tech Lead | D3: Cancel stops the export and no file arrives later | Yes | New Rule 29, AC, Edge Cases |
| 2026-12-09 | Product Owner | Round 2, 1: range uses the date on the expense (same as Date column) | Yes | Rule 6, AC; Question 1 removed |
| 2026-12-09 | Product Owner | Round 2, 2: "this month" is the 1st of the current month through today | Yes | Rule 7, AC; Question 2 removed |
| 2026-12-09 | Product Owner | Round 2, 3: Currency column is the three letter code, for example USD | Yes | Rule 17, AC, Data check; Question 3 removed |
| 2026-12-09 | Product Owner | Round 2, 4: two decimals, period, no thousands separator (1234.50); refunds negative (-25.00) | Yes | Rule 18, AC, Edge Cases; Question 4 removed |
| 2026-12-09 | Product Owner | Round 2, 5: rows oldest first | Yes | Rule 19, AC; Question 5 removed |
| 2026-12-09 | Product Owner | Round 2, 6: mobile means phone web browser only; there is no app | Yes | Rule 3, Out of Scope; Question 6 removed |
| 2026-12-09 | Product Owner | Round 2, 7: no Status column, intended | Yes | Rules 10 and 13, AC, Data check, Out of Scope; Question 7 removed |
| 2026-12-09 | Stakeholder / Project Manager | D1: lane Maintenance cosigned, fully confirmed | Yes | Lane line, Revision Log |
| 2026-12-09 | Tech Lead | D2: up to 10,000 expenses download right away; above that nothing is exported and the user is told to pick a shorter range. Replaces "no maximum" | Yes, accepted by Product Owner under D4 | Rules 21 and 22, AC (Delivery and states), Notifications check, UX / UI states, Edge Cases, C7 |
| 2026-12-09 | Product Owner | D1: lane Maintenance | Yes | Lane line, Revision Log |
| 2026-12-09 | Product Owner | 1: own expenses only | Yes | Rule 1, Permissions check, AC |
| 2026-12-09 | Product Owner | 2: button on main expense list | Yes | Rule 2, AC |
| 2026-12-09 | Product Owner | 3: date range at export, default this month | Yes | Rules 5 to 9, AC |
| 2026-12-09 | Product Owner | 4: everything except deleted | Yes | Rule 10, AC |
| 2026-12-09 | Product Owner | 5: Date, Description, Category, Amount, Currency, Notes; no custom fields | Yes | Rule 13, AC, Out of Scope |
| 2026-12-09 | Product Owner | 6: YYYY-MM-DD, no currency symbols, original amount only | Yes | Rules 14 to 18, AC |
| 2026-12-09 | Product Owner | 7: receipts left out | Yes | Rule 11, AC, Out of Scope |
| 2026-12-09 | Product Owner | 8: always immediate download, no maximum | Superseded by D2 (Tech Lead), accepted under D4 | Immediate download kept (Rule 21); "no maximum" replaced by the 10,000 limit (Rule 22) |
| 2026-12-09 | Product Owner | 9: expenses-start-to-end.csv | Yes | Rule 23, AC |
| 2026-12-09 | Product Owner | 10: let them try, then say nothing in range | Yes | Rule 24, AC, C2 |
| 2026-12-09 | Product Owner | 11: no audit | Yes | Rule 27, Data and reporting check, Out of Scope |
| 2026-12-09 | Product Owner | 12: mobile and desktop | Yes, feasibility confirmed under D3 | Rule 3, AC |
| 2026-12-09 | Product Owner | 13: skipped, no evidence | Yes | Problem Statement |
| 2026-12-09 | Product Owner | 14: no existing export | Yes | Problem Statement |

Not drift, but stale downstream: `ux-spec.md` still marks (a) to (j) as "pending" (for example Permission limited row, the future dates note, and the Tradeoffs and Flags list). Every confirmation matches the behavior already specced, so no screen or copy change is needed; only the "pending" wording is out of date. `ux-spec.md` Tradeoffs and Flags also still says `copy.md` is a draft pending D4; that note is itself stale, since `copy.md` now records D4 approval. Earlier notes about D3, round 2, and the mobile app branch are cleared. `ux-spec.md` Tradeoffs and Flags still lists Questions 9 and 10 as open; both are now answered. The spec itself already states that either answer leaves layout, states, and copy unchanged, so only that wording is stale.
