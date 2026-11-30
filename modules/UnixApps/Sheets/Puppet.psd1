@{
    Command  = 'Show-UaPuppet'
    Alias    = 'uapuppet'
    Synopsis = 'Puppet: apply, agent, modules, Bolt'
    Group    = 'CHEAT-SHEETS'
    Order    = 20
    Index    = 'Show-UnixAppsCommands'
    Title    = 'UNIXAPPS - PUPPET'
    Prompt   = '$'

    Sections = @(
        @{
            Title  = 'WHAT IT IS'
            Rows   = @'
 :: Pull model :: Agents ask a primary server for a catalog, or you run puppet apply locally with no server.
 :: Bolt :: Optional tool for ad-hoc tasks and remote apply without a full primary.
 :: Docs :: help.puppet.com (Puppet Core / Bolt)
'@
        }
        @{
            Title  = 'APPLY (NO SERVER)'
            Rows   = @'
puppet apply manifest.pp :: Apply a manifest on this machine
puppet apply --noop manifest.pp :: Dry run: show what would change
puppet apply -e 'notify { "hello": }' :: One-liner of Puppet code
puppet parser validate manifest.pp :: Syntax check only
puppet resource service sshd :: Show how Puppet sees a resource right now
'@
        }
        @{
            Title  = 'AGENT (WITH A PRIMARY)'
            Rows   = @'
puppet agent -t :: One run now (test mode: verbose, foreground)
puppet agent --noop --verbose :: Dry run against the catalog from the primary
puppet agent --disable "change freeze" :: Stop scheduled runs (with a reason)
puppet agent --enable :: Turn scheduled runs back on
puppet config print server :: Which primary this agent talks to
'@
        }
        @{
            Title  = 'MODULES AND CERTS'
            Rows   = @'
puppet module list :: Installed modules
puppet module install puppetlabs-stdlib :: Install from the Forge
puppetserver ca list :: Certificate requests waiting on the primary (modern Puppet Server)
puppetserver ca sign --certname web1.example.com :: Sign one request
Note: Old puppet cert ... commands are gone on current Puppet Server. Use puppetserver ca.
'@
        }
        @{
            Title  = 'BOLT (REMOTE TASKS)'
            Rows   = @'
bolt apply manifest.pp --targets servers :: Apply a manifest on named targets
bolt apply --execute "notify { 'hi': }" --targets web1 :: Inline code on one target
bolt command run "uptime" --targets servers :: Run a shell command on targets
Note: Targets come from an inventory file or --targets name1,name2.
'@
        }
    )
}
