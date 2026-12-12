@{
    Command  = 'Show-AiClaudeWeb'
    Alias    = 'aiweb'
    Synopsis = 'Claude Web (claude.ai): browser chat, Projects, daily use'
    Group    = 'CHEAT-SHEETS'
    Order    = 30
    Index    = 'Show-AiCommands'
    Title    = 'AI - CLAUDE WEB'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'WHAT IT IS (AS OF 2026-12-12)'
            Rows   = @'
https://claude.ai :: Browser chat - no install. Same Claude Pro account as Desktop/Code.
Projects :: Saved context and files for a longer thread of work.
Artifacts :: Side panel for longer docs, code, or HTML the chat produces.
Memory / preferences :: Sync with Desktop and mobile when signed in.
'@
        }
        @{
            Title  = 'INSTALL / ACCESS'
            Rows   = @'
Open claude.ai :: Sign in with Claude Pro. Nothing to install for Web.
Chrome / Edge :: Any modern browser. Pin the tab or use Desktop for a dock icon.
Mobile web / apps :: Continue the same threads on the phone when needed.
Note: Web connectors (Drive, Slack, ...) work here; local desktop extensions need Desktop.
'@
        }
        @{
            Title  = 'DAILY USE'
            Rows   = @'
Quick thinking :: Ideas, checklists, wording when you are not in a project folder.
Projects :: Put durable briefs and reference files here (not secrets).
Artifacts :: Iterate on a long document or sample without flooding the chat.
Capture -> card :: Anything that must survive goes on the Jeeves / project board.
Hand off :: When it becomes a build: open Claude Code or Grok Build on the repo.
Note: Web is not the builder for P:\ repos - use aicode or aicursor for that.
Note: Do not paste keys, tokens, or private personal data into Web chat.
'@
        }
    )
}
