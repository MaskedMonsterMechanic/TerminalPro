@{
    Command  = 'Show-UaChef'
    Alias    = 'uachef'
    Synopsis = 'Chef: local-mode client, knife, InSpec'
    Group    = 'CHEAT-SHEETS'
    Order    = 40
    Index    = 'Show-UnixAppsCommands'
    Title    = 'UNIXAPPS - CHEF'
    Prompt   = '$'

    Sections = @(
        @{
            Title  = 'WHAT IT IS'
            Rows   = @'
 :: Cookbooks :: Recipes describe the desired state. chef-client converges a node to that state.
 :: Workstation :: Today Chef Workstation ships as Habitat packages (Workstation 26+). Tools: chef-client, knife, inspec, kitchen.
 :: Docs :: docs.chef.io
'@
        }
        @{
            Title  = 'LOCAL MODE (NO SERVER)'
            Rows   = @'
chef-client --local-mode --runlist "recipe[my_cookbook::default]" :: Converge this machine from a local chef-repo
chef-client --local-mode --why-run --runlist "recipe[my_cookbook]" :: Dry run (why-run): show what would change
chef-client --version :: Which client you have
Note: Run these from a chef-repo (cookbooks/, policyfiles/ or similar). Local mode starts a temporary chef-zero.
'@
        }
        @{
            Title  = 'KNIFE (TALK TO A CHEF SERVER)'
            Rows   = @'
knife node list :: Nodes registered on the server
knife node show web1 :: One node
knife cookbook upload my_cookbook :: Push a cookbook
knife bootstrap 192.0.2.10 -U deploy --sudo --node-name web1 :: Install client on a new node and register it (example)
knife ssh "name:web1" "sudo chef-client" :: Run chef-client on matching nodes over SSH
Note: knife needs a knife.rb / credentials for your server. Never commit client keys.
'@
        }
        @{
            Title  = 'INSPEC (COMPLIANCE TESTS)'
            Rows   = @'
inspec version :: Check the CLI
inspec check ./profile :: Validate a profile
inspec exec ./profile :: Run the profile against the local machine
inspec exec ./profile -t ssh://user@192.0.2.10 :: Run against a remote host
Note: InSpec profiles are separate from cookbooks. Use them to prove the node ended up correct.
'@
        }
    )
}
