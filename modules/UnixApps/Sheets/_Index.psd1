@{
    Kind     = 'Index'
    Command  = 'Show-UnixAppsCommands'
    Alias    = 'uacmd'
    Synopsis = 'UnixApps module commands'
    Group    = 'GENERAL COMMANDS'
    Order    = 1
    Title    = 'UNIXAPPS MODULE - COMMAND LIST'

    Info     = @(
        'Automation tools that usually live next to Unix and Linux: Ansible, Puppet,'
        'Salt and Chef. Short command sheets for day-to-day use. More pages can land'
        'here later without a new module.'
        ''
        'Tip: show only the lines you need, for example   uaansible -Filter playbook'
        'Tip: search every sheet in every module,        Find-CheatSheet salt'
        ''
        'These tools are normally run on Linux or in WSL. The commands are the same.'
        ''
        'Enjoy and have fun.'
    )
}
