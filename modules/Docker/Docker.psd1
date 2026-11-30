@{
    RootModule            = 'Docker.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = 'c1f5a8e3-9b27-4d6a-a0e4-7f3c2b91d850'
    Author                = 'PaulShell'
    CompanyName           = 'PaulShell'
    Copyright             = '(c) 2026 PaulShell. MIT licence.'
    Description           = 'Cheat-sheets for Docker: install, containers, images, Compose and Buildx (more coming: networks, volumes, Swarm).'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    RequiredModules       = @('TerminalPro.Core')
    FunctionsToExport     = @('Show-DockerCommands', 'Show-DockerBasics')
    CmdletsToExport       = @()
    VariablesToExport     = @()
    AliasesToExport       = @('dockercmd', 'dockerbasic')
    PrivateData           = @{
        PSData = @{
            Tags = @('TerminalPro', 'Docker', 'Compose', 'Buildx', 'Containers', 'CheatSheet')
        }
    }
}
