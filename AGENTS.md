# TerminalPro

<!-- standard:card-loop -->
## Card loop
Doing = the card Paul picked; nothing lands there by itself. Cards live on board `terminalpro` (jeeves MCP tools with `board: "terminalpro"`, or `P:\Jeeves\nerves\jeeves.exe --board terminalpro …`). The card is the brief and the handoff (DONE · WHERE · NEXT · DON'T).

**Builder (Claude):** 1 Check in: your card in Doing, then this file. 2 Ask: unclear points in one batch, each with a best guess. 3 Plan in plain words; wait for Paul's go. 4 Build this card only; new ideas become new cards. 5 Self-test. 6 Review gate (see Rules); fix, then show Paul once. 7 Report: rewrite the card (`jeeves_edit`) so it reads true now; other projects' needs go on their boards; one dated line in `docs\CHANGELOG.md`. 8 Close: move the card (done, or backlog with what's left). New card = new session.

**Reviewer (Cursor):** 1 Check in: the review card or handoff, then this file. 2 Review against the sources, read-only first. 3 Fix only clear small mistakes; bigger → a card or a point in the report. 4 Report: fixed, left, verdicts. 5 Close: rewrite the card (`jeeves_edit`); move it if done.
<!-- /standard:card-loop -->

## What this is
Windows Terminal kit with portable PowerShell 7, four profiles, start page, cheat-sheet library, and admin/network tools that return real objects. One folder in, one command out. Near first public release (v0.1.0).
Board: terminalpro

## Where things live
- `modules\`, `modules.psd1`, `profile\`, `scripts\`, `terminal\`, `tests\`, `tools\` — product (never move)
- `install.ps1`, `uninstall.ps1`, `LICENSE`, `README.md` — stay at root
- `docs\` — LOG.md (build log), plans, CHANGELOG.md
- `notes\` — reference notes (e.g. PowerShell-Master.md)
- `P:\Jeeves\boards\terminalpro\` — cards (truth)
- `P:\Archive\TerminalPro\` — retired MASTER

## Who does what
- Claude builds modules/tools. Cursor reviews, tweaks, tidies. Paul picks the Doing card and says go.

## Rules
- Review gate here: code → `/code-review` then Cursor; secrets → `/security-review`; cards/docs → Cursor sanity; multi-step → `plan-review`; publishing outward → all that apply + Paul's OK.
- Git local only; any push needs Paul's explicit OK.
- Board is truth. No new MASTER or canvas.
- Rewrite, don't append. Never move product modules/scripts listed above.

## Skills
Skills:
More: `docs\` · `README.md` · `notes\`.
