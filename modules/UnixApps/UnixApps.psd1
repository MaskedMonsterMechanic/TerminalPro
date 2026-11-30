@{
    RootModule            = 'UnixApps.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = 'b8e4c2d1-6f30-4a9e-8c15-2d7a9b0e4f61'
    Author                = 'PaulShell'
    CompanyName           = 'PaulShell'
    Copyright             = '(c) 2026 PaulShell. MIT licence.'
    Description           = 'Cheat-sheets for Unix-side automation apps: Ansible, Puppet, Salt and Chef. Room to grow.'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    RequiredModules       = @('TerminalPro.Core')
    FunctionsToExport     = @('Show-UnixAppsCommands', 'Show-UaAnsible', 'Show-UaPuppet', 'Show-UaSalt', 'Show-UaChef')
    CmdletsToExport       = @()
    VariablesToExport     = @()
    AliasesToExport       = @('uacmd', 'uaansible', 'uapuppet', 'uasalt', 'uachef')
    PrivateData           = @{
        PSData = @{
            Tags = @('TerminalPro', 'Ansible', 'Puppet', 'Salt', 'Chef', 'Unix', 'CheatSheet')
        }
    }
}
