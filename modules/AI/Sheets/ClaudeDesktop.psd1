@{
    Command  = 'Show-AiClaudeDesktop'
    Alias    = 'aidesktop'
    Synopsis = 'Claude Desktop: install, Pro surfaces, daily use'
    Group    = 'CHEAT-SHEETS'
    Order    = 20
    Index    = 'Show-AiCommands'
    Title    = 'AI - CLAUDE DESKTOP'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'WHAT IT IS (AS OF 2026-12-12)'
            Rows   = @'
Claude Desktop :: Dock/taskbar app: chat, files, connectors, Cowork, Claude Code in-app.
Paul's plan :: Claude Pro (Desktop + Web + Code share the same account).
vs Web :: Always on the dock; quick entry; desktop extensions for local files and apps.
Note: Same account syncs chats, projects, memory and preferences across Desktop, Web, mobile.
'@
        }
        @{
            Title  = 'INSTALL (WINDOWS)'
            Rows   = @'
https://claude.ai/download :: Official Windows download (also macOS / Linux beta).
Run the installer :: Follow prompts; sign in with the Claude Pro account.
Enterprise :: MSIX for managed deploy; SSO and extension allow-lists when needed.
Note: Free accounts can use the app; Pro unlocks Code, Cowork and higher limits.
'@
        }
        @{
            Title  = 'SURFACES IN THE APP'
            Rows   = @'
Chat :: Everyday Q&A, drafting, research with Projects and memory.
Cowork :: Local-on-device sessions for getting work done with files on this PC.
Claude Code (in Desktop) :: Build/debug in the app: preview servers, review diffs, PRs.
/desktop :: From Claude Code CLI: bring that conversation into the Desktop app.
Connectors :: Drive, Slack, Chrome, Office, etc. - enable per conversation when needed.
Desktop extensions :: Local tools and folders (installed on this machine).
Chrome extension :: Claude in Chrome: navigate, click, fill forms from Desktop.
Remote Control :: Kick a coding task from phone -> Code CLI on this PC.
'@
        }
        @{
            Title  = 'DAILY USE'
            Rows   = @'
Quick entry :: Global hotkey / dock - grab Claude without hunting a browser tab.
Local files first :: Prefer Desktop/Cowork when the work is on disk, not only in a tab.
Connectors on purpose :: Turn on only what the task needs; turn off after.
Hand-off to CLI :: Heavy P:\ repo builds: open Claude Code (aicode) or /desktop from CLI.
New chat when topic changes :: Keeps memory useful; avoids mixing unrelated jobs.
Note: For TerminalPro/Jeeves builds, Claude Code is the main builder; Desktop is support + chat.
'@
        }
    )
}
