@{
    Kind     = 'Index'
    Command  = 'Show-SqlCommands'
    Alias    = 'sqlcmds'
    Synopsis = 'SQL module commands'
    Group    = 'GENERAL COMMANDS'
    Order    = 1
    Title    = 'SQL MODULE - COMMAND LIST'

    Info     = @(
        'T-SQL you use every day, and how to run it from PowerShell with the SqlServer'
        'module (Invoke-Sqlcmd). Alias is sqlcmds on purpose: sqlcmd is Microsoft''s CLI.'
        ''
        'Tip: show only the lines you need, for example   sqlbasic -Filter join'
        'Tip: search every sheet in every module,        Find-CheatSheet Invoke-Sqlcmd'
        ''
        'Enjoy and have fun.'
    )
}
