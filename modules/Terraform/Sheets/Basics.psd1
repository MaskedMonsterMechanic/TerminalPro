@{
    Command  = 'Show-TfBasics'
    Alias    = 'tfbasic'
    Synopsis = 'Install Terraform, write a small config, init, plan, apply, state, destroy'
    Group    = 'CHEAT-SHEETS'
    Order    = 10
    Index    = 'Show-TfCommands'
    Title    = 'TERRAFORM - THE BASICS'

    Sections = @(
        @{
            Title  = 'INSTALL (WINDOWS)'
            Rows   = @'
winget install --id Hashicorp.Terraform --exact --source winget :: Installs the Terraform CLI from the official winget package. Close the terminal and open a new one afterwards.
terraform version :: Check: prints the Terraform version. If the command is missing, the PATH was not refreshed yet.
terraform -help :: The full list of top-level commands
Note: winget may lag a day or two behind a brand-new release. For the absolute newest zip, see developer.hashicorp.com/terraform/install.
Note: This installs the CLI only. It does not log you into Azure, AWS or HCP Terraform.
'@
        }
        @{
            Title  = 'A SMALL PROJECT FOLDER'
            Rows   = @'
New-Item -ItemType Directory -Path .\tf-lab -Force; Set-Location .\tf-lab :: Makes a folder for this lab and goes into it. Keep .tf files out of C:\ root.
New-Item -ItemType File -Path .\main.tf -Force :: An empty main.tf. Put the blocks from the next section into it (VS Code or notepad).
Note: One folder = one root module. terraform init, plan and apply all run from inside that folder.
'@
        }
        @{
            Title  = 'THE THREE BLOCKS (A LOCAL EXAMPLE)'
            Rows   = @'
terraform { required_version = ">= 1.5.0" ... } :: The terraform block: version pin and required_providers. Providers are pulled from the Terraform Registry by default.
required_providers { local = { source = "hashicorp/local" version = "~> 2.5" } } :: Inside terraform {}: which plugins this project needs. Pin a version. local writes files on this PC (no cloud account).
provider "local" {} :: Configures that provider. Some providers need arguments (region, features {}); local needs none.
resource "local_file" "hello" { content = "hello"; filename = "${path.module}/hello.txt" } :: A resource: something Terraform creates and tracks. Here: a text file next to main.tf.
Note: path.module is this folder. Never put secrets in .tf files that you commit.
Note: Cloud shape is the same: swap local for azurerm / aws / azurerm needs az login first. A dedicated cloud page is coming.
'@
        }
        @{
            Title  = 'INIT, FORMAT, VALIDATE'
            Rows   = @'
terraform init :: First command in a new folder (and after provider or module changes). Downloads providers into .terraform\. Safe to run again.
terraform fmt :: Rewrites .tf files to the standard layout. Run it before you commit.
terraform validate :: Checks the config is syntactically valid. Needs init first.
terraform providers :: Which providers this folder locked, and their versions
'@
        }
        @{
            Title  = 'PLAN AND APPLY'
            Rows   = @'
terraform plan :: Shows what would change. Reads nothing private to the console beyond what your config prints. Review it.
terraform plan -out=tfplan :: Saves the plan to a file. Useful in automation: apply that exact plan later.
terraform apply :: Makes a plan, asks you to type yes, then does it. Creates or updates resources.
terraform apply tfplan :: Applies a saved plan with no extra prompt (you already approved it by saving it).
terraform apply -auto-approve :: Skips the yes prompt. Only for labs or tightly controlled automation.
Note: After a failed apply, Terraform does not roll back by itself. Fix the error and apply again.
'@
        }
        @{
            Title  = 'STATE (WHAT TERRAFORM REMEMBERS)'
            Rows   = @'
terraform show :: The current state in a readable form (ids and attributes of what it manages)
terraform state list :: The resource addresses in state (for example local_file.hello)
terraform state show local_file.hello :: One resource from state, in detail
terraform state :: Lists the subcommands that move, remove or replace items in state
Note: Default state file is terraform.tfstate in this folder. It can hold secrets in plain text. Do not commit it. Add *.tfstate* to .gitignore.
Note: Teams use a remote backend (S3, Azure Storage, Terraform Cloud) so the file is not on one laptop. That page is coming.
'@
        }
        @{
            Title  = 'TEAR DOWN'
            Rows   = @'
terraform plan -destroy :: Shows what would be deleted
terraform destroy :: Removes everything in this root module that is in state. Asks for yes.
terraform destroy -auto-approve :: Same, without the prompt (labs only)
Note: destroy only knows what is in state. Things you made by hand in the portal are left alone.
'@
        }
        @{
            Title  = 'AZURE QUICK POINT (FROM THE OLD NOTES)'
            Rows   = @'
winget install -e --id Microsoft.AzureCLI :: Installs Azure CLI if you need the azurerm provider (or use the WinTools list: wininst)
az login :: Opens a browser and signs you into Azure. Needed before terraform apply with azurerm.
provider "azurerm" { features {} } :: Minimum provider block. Put hashicorp/azurerm in required_providers with a version pin.
resource "azurerm_resource_group" "rg" { name = "rg-tf-lab"; location = "northeurope" } :: Example resource. Prefer a region you actually use (northeurope, westeurope, ...).
Note: Prefer a service principal or OIDC in real pipelines. Interactive az login is for learning on your own PC.
'@
        }
    )
}
