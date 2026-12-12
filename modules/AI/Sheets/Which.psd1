@{
    Command  = 'Show-AiWhich'
    Alias    = 'aiwhich'
    Synopsis = 'Which tool when: Cursor, Claude surfaces, Tripo (Paul''s lanes)'
    Group    = 'CHEAT-SHEETS'
    Order    = 60
    Index    = 'Show-AiCommands'
    Title    = 'AI - WHICH TOOL WHEN'
    Prompt   = ''

    Sections = @(
        @{
            Title  = 'ONE LINE EACH'
            Rows   = @'
Claude Code :: Main builder - multi-file builds, Rust, face, big moves. aicode
Grok Build / Cursor :: Review, quick tweaks, board tidy, people-facing docs. aicursor
Claude Desktop :: Chat + local files + Code-in-app + connectors. aidesktop
Claude Web :: Browser thinking and Projects; not the P:\ builder. aiweb
Tripo Pro :: 3D assets only - text/image to mesh for games. aitripo
Paul :: Conductor - picks Doing, approves drops, playtests, kill switch.
'@
        }
        @{
            Title  = 'PICK BY JOB'
            Rows   = @'
New feature on a card :: Claude Code builds; Cursor reviews after the gate.
Tiny fix while watching :: Cursor (quick hands).
Rewrite a card / AGENTS.md :: Cursor (people-facing) or Claude Code if mid-build.
Research / wording only :: Claude Web or Desktop - then make a board card.
3D prop / character :: Tripo -> Blender/Godot; coding agents do not sculpt.
Board moves :: Any agent via jeeves MCP / jeeves.exe - board is truth.
Plan before a multi-step build :: plan-review skill (prompt card; wait for go).
Context / harness / orchestration :: aiops (one sheet for all three).
'@
        }
        @{
            Title  = 'RULES THAT APPLY TO EVERY AGENT'
            Rows   = @'
Card first :: No build without a Doing card on that project's board.
Propose -> approve :: Big writes wait for Paul.
Local git :: No push unless Paul says so for that project.
One agent per file :: Avoid two writers on the same paths at once.
New idea :: New card - do not grow the current card sideways.
Secrets :: Stay out of chats and sheets; use local secure stores.
Handoff :: DONE | WHERE | NEXT | DONT on the card when you close.
'@
        }
        @{
            Title  = 'WHERE THE LONGER NOTES LIVE'
            Rows   = @'
P:\Jeeves\brain\pages\who-does-what.md :: Lane detail (Cursor vs Claude Code vs Paul).
Jeeves J-0093 :: Self-updating AI cheatsheet (long game); this module is the TerminalPro cut.
Project AGENTS.md :: Card loop + review gate for that repo.
~/.claude\skills\ :: Shared job skills. ~/.cursor\skills\ :: personal Grok Build skills.
'@
        }
    )
}
