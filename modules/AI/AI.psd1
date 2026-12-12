@{
    RootModule            = 'AI.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = '5bdef294-6f43-4047-8412-8c3b21ece6be'
    Author                = 'PaulShell'
    CompanyName           = 'PaulShell'
    Copyright             = '(c) 2026 PaulShell. MIT licence.'
    Description           = 'Cheat-sheets for AI agents: Cursor (Grok Build), Claude Desktop/Web/Code, Tripo Pro — install, daily use, context/harness/orchestration.'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    RequiredModules       = @('TerminalPro.Core')
    FunctionsToExport     = @(
        'Show-AiCommands', 'Show-AiOps', 'Show-AiCursor', 'Show-AiClaudeDesktop', 'Show-AiClaudeWeb',
        'Show-AiClaudeCode', 'Show-AiTripo', 'Show-AiWhich'
    )
    CmdletsToExport       = @()
    VariablesToExport     = @()
    AliasesToExport       = @('aicmd', 'aiops', 'aicursor', 'aidesktop', 'aiweb', 'aicode', 'aitripo', 'aiwhich')
    PrivateData           = @{
        PSData = @{
            Tags = @('TerminalPro', 'AI', 'Cursor', 'GrokBuild', 'Claude', 'Tripo', 'CheatSheet')
        }
    }
}
