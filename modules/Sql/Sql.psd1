@{
    RootModule            = 'Sql.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = 'a9d3e6f2-1c48-4b7a-9e05-8f2d4c71b0a3'
    Author                = 'PaulShell'
    CompanyName           = 'PaulShell'
    Copyright             = '(c) 2026 PaulShell. MIT licence.'
    Description           = 'Cheat-sheets for T-SQL basics and querying SQL Server from PowerShell (SqlServer module, Invoke-Sqlcmd, Azure tokens).'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    RequiredModules       = @('TerminalPro.Core')
    FunctionsToExport     = @('Show-SqlCommands', 'Show-SqlBasics', 'Show-SqlPwsh')
    CmdletsToExport       = @()
    VariablesToExport     = @()
    AliasesToExport       = @('sqlcmds', 'sqlbasic', 'sqlpwsh')
    PrivateData           = @{
        PSData = @{
            Tags = @('TerminalPro', 'SQL', 'T-SQL', 'SqlServer', 'PowerShell', 'CheatSheet')
        }
    }
}
