@{
    RootModule            = 'Terraform.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = 'e7c2a91b-4d55-4f8e-9a1c-3b6d0e5f8a72'
    Author                = 'PaulShell'
    CompanyName           = 'PaulShell'
    Copyright             = '(c) 2026 PaulShell. MIT licence.'
    Description           = 'Cheat-sheets for Terraform: install, the core workflow, and (more coming) variables, modules, remote state, Docker and cloud providers.'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    RequiredModules       = @('TerminalPro.Core')
    FunctionsToExport     = @('Show-TfCommands', 'Show-TfBasics')
    CmdletsToExport       = @()
    VariablesToExport     = @()
    AliasesToExport       = @('tfcmd', 'tfbasic')
    PrivateData           = @{
        PSData = @{
            Tags = @('TerminalPro', 'Terraform', 'HashiCorp', 'IaC', 'CheatSheet')
        }
    }
}
