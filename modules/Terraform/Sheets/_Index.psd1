@{
    Kind     = 'Index'
    Command  = 'Show-TfCommands'
    Alias    = 'tfcmd'
    Synopsis = 'Terraform module commands'
    Group    = 'GENERAL COMMANDS'
    Order    = 1
    Title    = 'TERRAFORM MODULE - COMMAND LIST'

    Info     = @(
        'This is the command list for the Terraform Module: install the CLI, write a'
        'small config, then init, plan, apply and tear it down again.'
        ''
        'Tip: show only the lines you need, for example   tfbasic -Filter plan'
        'Tip: search every sheet in every module,        Find-CheatSheet terraform'
        ''
        'More pages coming: variables and outputs, modules, remote state, Docker,'
        'and a short look at cloud providers.'
        ''
        'Enjoy and have fun.'
    )
}
