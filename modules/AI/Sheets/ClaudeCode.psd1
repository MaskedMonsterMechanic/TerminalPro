@{
    Command  = 'Show-AiClaudeCode'
    Alias    = 'aicode'
    Synopsis = 'Claude Code: install, CLI daily use, builder lane, best practices'
    Group    = 'CHEAT-SHEETS'
    Order    = 40
    Index    = 'Show-AiCommands'
    Title    = 'AI - CLAUDE CODE'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'WHAT IT IS (AS OF 2026-12-12)'
            Rows   = @'
Claude Code :: Terminal (and Desktop) coding agent. Main builder on Paul's lane.
Paul's plan :: Claude Pro (or Max/Ultra/Team) - Free does not include standard Code access.
Surfaces :: Native CLI (claude), Desktop in-app Code, VS Code / JetBrains extensions.
Note: Sign-in uses the same Anthropic / claude.ai account as Web and Desktop.
'@
        }
        @{
            Title  = 'INSTALL (WINDOWS)'
            Rows   = @'
irm https://claude.ai/install.ps1 | iex :: Native install (recommended). No Node. Auto-updates.
curl ... install.cmd (CMD) :: curl -fsSL https://claude.ai/install.cmd -o install.cmd && install.cmd && del install.cmd
winget install -e --id Anthropic.ClaudeCode :: WinGet route (no auto-update; winget upgrade later).
claude --version :: New terminal after install; prints version (Claude Code).
Git for Windows :: Optional; enables Bash tool. Else Code uses the PowerShell tool.
Note: Native install needs no Administrator. WSL 2 if the project is Linux-native / sandboxed.
'@
        }
        @{
            Title  = 'NPM ROUTE (IF YOU PREFER NODE)'
            Rows   = @'
Node 22+ :: Required for the npm global install path.
npm install -g @anthropic-ai/claude-code@latest :: Global CLI package.
npm 12 allow-scripts :: May need allow-scripts=@anthropic-ai/claude-code or the Windows binary stays broken.
claude --version :: Same check after install.
'@
        }
        @{
            Title  = 'DAILY USE (SHELL)'
            Rows   = @'
cd project; claude :: Interactive session in the project folder.
claude "fix the build" :: Start with an initial prompt.
claude -p "explain this" :: One-shot then exit (pipe-friendly).
claude -c :: Continue the most recent chat in this directory.
claude -r :: Resume a previous conversation (picker).
'@
        }
        @{
            Title  = 'DAILY USE (IN SESSION)'
            Rows   = @'
/help :: Commands and skills. Type / to list; Tab completes; Up = history.
/clear :: Fresh conversation (resume later with /resume).
/desktop :: Continue this CLI session inside Claude Desktop.
Shift+Tab :: Cycle permission modes (what runs without asking).
@path\to\file :: Attach a file instead of describing it.
/code-review :: Builder review gate before handing to Cursor.
plan-review :: Skill: prompt card first; wait for Paul's go.
Note: Context auto-compacts on long sessions; still prefer /clear between unrelated jobs.
'@
        }
        @{
            Title  = 'BEST PRACTICES (OFFICIAL + LANES)'
            Rows   = @'
CLAUDE.md short :: Only what the code cannot teach (verify commands, odd constraints).
Specific prompts :: Name file, symptom, and what "done" looks like.
Give a check :: Tests / lint / a command Claude can run before claiming done.
@ and pipes :: Hand over files, screenshots, or cat log | claude -p "..."
Hooks / deny :: Deterministic "always/never" (not soft CLAUDE.md wishes).
One card :: Only the Doing card; new ideas -> new cards.
Handoff :: Rewrite card DONE | WHERE | NEXT | DONT; one CHANGELOG line; move card.
Note: Git local only; any push needs Paul's explicit OK.
'@
        }
        @{
            Title  = 'SKILLS AND CONTEXT'
            Rows   = @'
AGENTS.md :: Project brief; here CLAUDE.md is exactly @AGENTS.md.
.claude\skills\ :: Project skills (<=7 stamped by jeeves sync on Paul's setup).
~/.claude\skills\ :: Shared job skills (plan-review, update-master, shelf-review, ...).
MCP :: Jeeves board and peers - write through tools; do not hand-edit the board.
'@
        }
    )
}
