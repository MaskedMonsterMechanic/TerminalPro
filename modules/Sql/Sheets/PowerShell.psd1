@{
    Command  = 'Show-SqlPwsh'
    Alias    = 'sqlpwsh'
    Synopsis = 'SQL from PowerShell: SqlServer module, Invoke-Sqlcmd, Azure token'
    Group    = 'CHEAT-SHEETS'
    Order    = 20
    Index    = 'Show-SqlCommands'
    Title    = 'SQL - FROM POWERSHELL'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'THE MODULE'
            Rows   = @'
Install-PSResource SqlServer -Scope CurrentUser :: Installs the current SqlServer module (PowerShell 7 / PSResourceGet). On older hosts: Install-Module SqlServer -Scope CurrentUser
Import-Module SqlServer :: Loads Invoke-Sqlcmd, Get-SqlDatabase, and friends
Get-Command -Module SqlServer | Select-Object -First 20 Name :: What you got
Note: Prefer the SqlServer module over the old SQLPS snap-in. Alias sqlpwsh is used here so it does not clash with sqlcmd.exe.
'@
        }
        @{
            Title  = 'QUERY (WINDOWS AUTH)'
            Rows   = @'
Invoke-Sqlcmd -ServerInstance .\SQLEXPRESS -Database master -Query "SELECT @@VERSION" :: Local instance, current Windows user
Invoke-Sqlcmd -ServerInstance sql01.contoso.local -Database sales -Query "SELECT TOP 10 Id, Name FROM dbo.Customers" :: Named columns; returns objects you can pipe
Invoke-Sqlcmd -ServerInstance sql01 -Database sales -Query "SELECT 1" -Encrypt Mandatory :: Modern default: encrypt the connection. Lab with a self-signed cert may need -TrustServerCertificate
Get-SqlDatabase -ServerInstance sql01 | Select-Object Name, Status, RecoveryModel, Size :: List databases (also needs rights on the instance)
'@
        }
        @{
            Title  = 'SQL LOGIN (CREDENTIAL)'
            Rows   = @'
$cred = Get-Credential :: Asks for user and password; do not put passwords in scripts
Invoke-Sqlcmd -ServerInstance sql01 -Database sales -Credential $cred -Query "SELECT SUSER_SNAME()" :: SQL authentication with a secure credential
Note: Avoid -Username/-Password plain text in files. Prefer -Credential or Windows / Entra auth.
'@
        }
        @{
            Title  = 'SCRIPT FILE AND OUTPUT'
            Rows   = @'
Invoke-Sqlcmd -ServerInstance sql01 -Database sales -InputFile .\report.sql :: Run a .sql file
Invoke-Sqlcmd ... -Query "..." | Export-Csv .\out.csv -NoTypeInformation :: Save rows as CSV
Invoke-Sqlcmd ... -Query "..." -OutputAs DataTables :: Keep multiple result sets as separate tables
'@
        }
        @{
            Title  = 'AZURE SQL (ENTRA / TOKEN)'
            Rows   = @'
Connect-AzAccount :: Interactive login (needs Az.Accounts)
$token = (Get-AzAccessToken -ResourceUrl https://database.windows.net).Token :: Token for Azure SQL
Invoke-Sqlcmd -ServerInstance contoso.database.windows.net -Database sales -AccessToken $token -Query "SELECT 1" :: Token auth; the login must be allowed on the server
Connect-AzAccount -Identity :: On an Azure VM / Automation with a managed identity
Note: Az.Accounts 5+ may return the token as SecureString. SqlServer 22.4.5.1+ accepts that on -AccessToken. Update both if it fails.
Note: MFA interactive login is poor for unattended jobs. Prefer managed identity or a service principal there.
'@
        }
        @{
            Title  = 'sqlcmd.exe (THE CLASSIC CLI)'
            Rows   = @'
sqlcmd -S .\SQLEXPRESS -E -Q "SELECT @@VERSION" :: -E = Windows auth, -Q = run and exit
sqlcmd -S sql01 -U appuser -P * -i .\script.sql -o .\out.txt :: Script file to a text file (prefer env-based secrets over -P)
Note: Installed with SSMS / command-line tools. Different from this module's sqlcmds alias.
'@
        }
    )
}
