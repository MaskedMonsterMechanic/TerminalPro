@{
    Command  = 'Show-AiOps'
    Alias    = 'aiops'
    Synopsis = 'Context engineering, harnessing, orchestration (all agents)'
    Group    = 'CHEAT-SHEETS'
    Order    = 5
    Index    = 'Show-AiCommands'
    Title    = 'AI - CONTEXT, HARNESS, ORCHESTRATION'
    Prompt   = ''

    Sections = @(
        @{
            Title  = 'CONTEXT ENGINEERING (AS OF 2026-12-12)'
            Rows   = @'
Context is a budget :: Every line you load costs attention on every later turn.
AGENTS.md short :: Root brief every session (<=60 lines here). Area AGENTS.md only in that folder.
CLAUDE.md = @AGENTS.md :: Do not duplicate. Keep only what the code cannot teach.
Skills on demand :: Full SKILL.md loads when the job fits; name/description stay light.
docs\ on demand :: Do not dump the whole docs tree into chat.
@file / @folder :: Attach the exact path instead of pasting walls of text.
Pipe logs :: cat error.log | claude -p "what broke" (or grok -p) instead of retyping.
/clear or new chat :: Between unrelated jobs - long sessions re-read huge histories.
Auto-compact :: Helps, but is not a substitute for a clean session.
/context (Claude) :: Check what was loaded when the session feels "thick".
Turn MCP off :: Idle MCP servers still spend context on tool lists - disable unused ones.
What to write down :: Decisions, verify commands, gotchas you corrected twice - not file trees.
What not to write :: Anything the agent can see by reading the repo.
'@
        }
        @{
            Title  = 'HARNESSING (MODEL VS HARNESS)'
            Rows   = @'
Model (soft) :: Prompt, AGENTS.md, skills the model chooses - usually followed, not guaranteed.
Harness (hard) :: Hooks, deny rules, sandbox, managed settings, permission mode - always applied.
Shift+Tab :: Cycle permission / Plan modes (Claude Code and Grok TUI).
Plan mode :: Edits plans (Markdown) until you approve - use before big writes.
Auto / ask :: Auto runs safe tools; ask when you want a gate on each step.
Hooks / Stop :: Enforce "always run tests before done" - soft CLAUDE.md lines will miss.
Deny rules :: Paths or actions that must never happen (generated clients, force-push, secrets).
Give a check :: Name the test/lint/build command so the agent can close its own loop.
/goal (Claude) :: Keep going until a stated condition is met (long background runs).
Evidence before done :: Self-test, then review gate (/code-review); do not claim done on vibes.
Rules vs skills :: Always-on thin rules; long procedures live in skills (create-rule / create-skill).
disable-model-invocation :: Skills you alone start with /name (side effects, releases).
'@
        }
        @{
            Title  = 'ORCHESTRATION (PAUL''S LOOP)'
            Rows   = @'
Paul = conductor :: Picks Doing, approves drops, playtests, holds the kill switch.
Board is the queue :: One card in Doing; no build without a card on that project board.
Claude Code = builder :: Multi-file builds, Rust, face, big moves (aicode).
Grok Build / Cursor = reviewer :: Review, quick tweaks, board tidy, people docs (aicursor).
Tripo = assets only :: 3D when the card says so (aitripo) - not a coding lane.
Desktop / Web :: Thinking and local chat - hand off to Code/Cursor for P:\ builds.
One agent per file :: Do not parallel-write the same paths.
Handoff shape :: DONE | WHERE | NEXT | DONT on the card; one CHANGELOG line; move card.
New idea = new card :: Do not grow the current card sideways.
plan-review first :: Multi-step work: prompt card, wait for Paul's go.
Jeeves MCP / jeeves.exe :: Agents write the board through tools - never hand-edit truth.
Kill switch :: Any push or outward publish needs Paul's explicit OK.
'@
        }
        @{
            Title  = 'QUICK DIAGNOSIS'
            Rows   = @'
Built the wrong thing :: Missing context it cannot see - add to AGENTS/skill or @ the file.
Said done but was not :: No check to run - give a test/lint/build command.
Did the forbidden thing :: Soft instruction failed - move it to a hook / deny rule.
Too slow / too many tokens :: Fat context - /clear, drop MCP, shorten AGENTS, new chat.
Two agents fighting :: Split by file/card; only one writer on a path.
'@
        }
        @{
            Title  = 'WHERE TO GO NEXT'
            Rows   = @'
aiwhich :: Which tool when (one-liners).
aicursor / aicode :: Daily commands per surface.
who-does-what.md :: P:\Jeeves\brain\pages\who-does-what.md lanes.
J-0093 :: Living / self-updating cheatsheet (long game).
'@
        }
    )
}
