# Proxmox and Terraform

Creating Ubuntu 22.04 virtual machines on a Proxmox server.

## 1. Create the template

`create-ubuntu-template.sh` contains the commands to run on the Proxmox server. They download the Ubuntu 22.04 cloud image and turn it into a template with ID `8000`, using DHCP and a 50 GB disk.

## 2. Create the virtual machines

The files in `terraform/` clone a template into 3 virtual machines.

| File | Contents |
| --- | --- |
| `main.tf` | Proxmox connection and virtual machine settings |
| `vars.tf` | SSH key, Proxmox host and template name |
| `versions.tf` | Version of the `Telmate/proxmox` provider |

The API token, SSH key, host and template name are placeholders. Replace them before use, and do not publish real values.

```bash
cd terraform
terraform init
terraform plan
terraform apply
```

## Required software

- Visual Studio Code
- CLI
- Terraform
- Ansible
  - `python3-pip`
  - `pip3 install`
- `ssh-keygen`
