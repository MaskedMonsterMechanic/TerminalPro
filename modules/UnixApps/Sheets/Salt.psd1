@{
    Command  = 'Show-UaSalt'
    Alias    = 'uasalt'
    Synopsis = 'Salt: master commands, salt-call, states'
    Group    = 'CHEAT-SHEETS'
    Order    = 30
    Index    = 'Show-UnixAppsCommands'
    Title    = 'UNIXAPPS - SALT'
    Prompt   = '$'

    Sections = @(
        @{
            Title  = 'WHAT IT IS'
            Rows   = @'
 :: Master and minions :: The master pushes (or minions pull) execution modules and states. States live under /srv/salt by default.
 :: Masterless :: salt-call --local runs states from the local disk with no master.
 :: Docs :: docs.saltproject.io
'@
        }
        @{
            Title  = 'FROM THE MASTER'
            Rows   = @'
salt '*' test.ping :: Are the minions up?
salt '*' cmd.run "uptime" :: Run a command on every minion
salt -G 'os:Ubuntu' test.ping :: Target by grain (here: Ubuntu)
salt '*' state.apply :: Highstate: apply everything matched in top.sls
salt '*' state.apply webserver :: Apply one SLS (salt://webserver.sls or webserver/init.sls)
salt '*' state.apply webserver test=True :: Dry run for that SLS
salt '*' pillar.items :: Show pillar data a minion sees
'@
        }
        @{
            Title  = 'ON A MINION (SALT-CALL)'
            Rows   = @'
salt-call state.apply :: Apply highstate; still talks to the master for files unless --local
salt-call --local state.apply :: Masterless: use the local state tree only
salt-call --local state.apply -l debug :: Same, with debug logging
salt-call grains.items :: Grains (facts) for this minion
'@
        }
        @{
            Title  = 'TOP FILE (SHAPE)'
            Rows   = @'
 :: top.sls shape :: Environment base, match '*', then a list of SLS names such as webserver. That pulls salt://webserver.sls (or webserver/init.sls).
Note: Set file_client: local in the minion config for masterless mode. Do not run the salt-minion daemon when you only use salt-call --local.
'@
        }
    )
}
