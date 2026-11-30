@{
    Command  = 'Show-UaAnsible'
    Alias    = 'uaansible'
    Synopsis = 'Ansible: ad-hoc commands, playbooks, inventory'
    Group    = 'CHEAT-SHEETS'
    Order    = 10
    Index    = 'Show-UnixAppsCommands'
    Title    = 'UNIXAPPS - ANSIBLE'
    Prompt   = '$'

    Sections = @(
        @{
            Title  = 'WHAT IT IS'
            Rows   = @'
 :: Push model :: Your control node SSHs out and runs modules. No agent on the targets (sshd + Python is enough).
 :: Install (Linux) :: Often: pipx install ansible, or the distro package ansible-core. On Windows use WSL.
 :: Docs :: docs.ansible.com (ansible-core 2.x)
'@
        }
        @{
            Title  = 'AD-HOC (ONE TASK)'
            Rows   = @'
ansible all -i inventory.ini -m ansible.builtin.ping :: Can every host answer? Checks SSH and Python
ansible web -m ansible.builtin.command -a "uptime" :: Run a command (no shell pipes)
ansible web -m ansible.builtin.shell -a "df -h | head" :: Run through a shell (pipes allowed)
ansible web -b -K -m ansible.builtin.apt -a "name=nginx state=present" :: Become root (-b), ask for the become password (-K), install a package
ansible web -m ansible.builtin.copy -a "src=app.conf dest=/etc/app.conf" -b :: Copy a file
ansible all -i "192.0.2.10,192.0.2.11," -m ansible.builtin.ping :: Host list with no inventory file (trailing comma is required)
Note: Pattern is the first argument: all, web, web1,web2, web:&prod, web:!lab
'@
        }
        @{
            Title  = 'PLAYBOOKS'
            Rows   = @'
ansible-playbook -i inventory.ini site.yml :: Run the playbook
ansible-playbook site.yml --check --diff :: Dry run; show file diffs
ansible-playbook site.yml --limit web1 :: Only these hosts
ansible-playbook site.yml --tags deploy :: Only tasks with that tag (--skip-tags to exclude)
ansible-playbook site.yml -e "version=1.4.2" :: Extra variables (highest precedence). Also: -e @vars.yml
ansible-playbook site.yml --syntax-check :: Parse only
ansible-playbook site.yml --list-hosts :: Which hosts would run
'@
        }
        @{
            Title  = 'INVENTORY'
            Rows   = @'
ansible-inventory -i inventory.ini --graph :: Groups and hosts as a tree
ansible-inventory -i inventory.ini --host web1 :: Variables for one host
Note: Inventory can be an INI file, a YAML file, a folder, or a dynamic plugin.
'@
        }
    )
}
