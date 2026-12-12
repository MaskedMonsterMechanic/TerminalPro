@{
    Command  = 'Show-AiCursor'
    Alias    = 'aicursor'
    Synopsis = 'Cursor / Grok Build: install, Agents Window, TUI, daily use'
    Group    = 'CHEAT-SHEETS'
    Order    = 10
    Index    = 'Show-AiCommands'
    Title    = 'AI - CURSOR / GROK BUILD'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'WHAT IT IS (AS OF 2026-12-12)'
            Rows   = @'
Cursor desktop :: Renamed to Grok Build (Agents Window). Same app under the hood.
Grok Build TUI :: Terminal agent: command grok (agent kept as an alias).
Paul's plan :: Cursor Pro / All Inclusive (legacy plan continues; X Subscription optional).
Note: Download page may still say Cursor. Installer files and winget id stay Anysphere.Cursor.
Note: Disk paths still use Cursor names: %LOCALAPPDATA%\Programs\cursor, %APPDATA%\Cursor, ~/.cursor
'@
        }
        @{
            Title  = 'INSTALL - AGENTS WINDOW (DESKTOP)'
            Rows   = @'
https://cursor.com/download :: Official download (User or System x64 / ARM64).
winget install -e --id Anysphere.Cursor :: Same product via winget (id unchanged after rename).
Windows (x64) (User) :: No admin. Lands in %LOCALAPPDATA%\Programs\cursor. Prefer this.
Windows (x64) (System) :: Admin. Lands in C:\Program Files\cursor. Shared machines only.
Note: Stay on one scope. User + System side by side = dual install, broken updater, wasted TEMP.
Note: If Cursor is already installed, use the SAME scope to update in place and keep chats/settings.
'@
        }
        @{
            Title  = 'INSTALL - TUI (TERMINAL AGENT)'
            Rows   = @'
irm https://x.ai/cli/unified/install.ps1 | iex :: Windows PowerShell: installs grok on PATH (stable).
curl -fsSL https://x.ai/cli/unified/install.sh | bash :: macOS / Linux / WSL (not needed on native Windows).
grok --version :: New terminal after install; version starting with 2. means the new CLI.
grok update :: Update interactive + headless builds.
Note: Agents Window and TUI install separately. Same account; sign in on first launch.
'@
        }
        @{
            Title  = 'DAILY USE (TUI)'
            Rows   = @'
cd project; grok :: Start in the project folder.
@src\file.rs Explain this :: Point at a file with @ then ask.
Shift+Tab :: Cycle modes (e.g. Plan edits Markdown until you approve).
/usage :: Credit usage in the session.
Ctrl+R :: Resume session. Ctrl+W new worktree. Ctrl+Q quit.
grok -p "Explain this repo" :: Headless one-shot (scripts / CI).
grok login --device-auth :: Sign in on SSH / no browser.
Note: MCP: grok mcp list / grok mcp doctor; config often under ~/.grok/config.toml
'@
        }
        @{
            Title  = 'DAILY USE (AGENTS WINDOW)'
            Rows   = @'
File > Open Folder :: Open the project root (e.g. P:\TerminalPro).
Agent / Composer :: Build and edit; follow AGENTS.md and the Doing card.
Plan mode :: Multi-step plans before big writes; Paul approves.
@file or @folder :: Attach context instead of pasting walls of text.
New chat / clear :: Between tasks - long sessions burn tokens on re-reads.
Bugbot / Security Review :: Subagents when Paul asks (/review skill).
Note: Reviewer lane: read-only first; small fixes only; bigger -> a card.
'@
        }
        @{
            Title  = 'RULES AND SKILLS (USAGE SKILLS)'
            Rows   = @'
AGENTS.md :: Project brief every session (root; keep short).
.cursor\rules\*.mdc :: Persistent rules (globs / alwaysApply) - create-rule skill.
~/.cursor\skills\ or .cursor\skills\ :: Agent Skills (SKILL.md) - create-skill skill.
~/.cursor\skills-cursor\ :: Built-in Grok Build skills (do not hand-edit).
migrate-to-skills :: Convert intelligent rules / slash commands into Skills.
Note: Paul's shared job skills also live under ~/.claude\skills\ (plan-review, update-master, ...).
'@
        }
        @{
            Title  = 'BEST USE (PAUL''S LANES)'
            Rows   = @'
Review :: Read what Claude Code built; catch mistakes another model misses.
Quick tweaks :: Small UI/text fixes while Paul is looking - no big rebuild.
Board tidying :: Split fat cards, fix typos, add detail (jeeves MCP / jeeves.exe).
People-facing notes :: AGENTS.md, README, handoffs - Cursor writes for humans.
Trying models :: Shelf-test new models side by side (Jeeves J-0101).
Note: Work starts from a board card Paul put in Doing. Propose before big writes.
Note: Git local only; push only with Paul's explicit OK.
'@
        }
        @{
            Title  = 'KEEP IT HEALTHY'
            Rows   = @'
One install scope :: Settings -> Apps: remove a spare "(User)" or system Cursor.
Keep User Data :: When uninstalling a duplicate, keep data so chats/settings survive.
'@
        }
    )
}
