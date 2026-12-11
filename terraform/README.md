# Terraform infrastructure

The root configuration composes three local modules:

- `modules/network` creates private networks and subnets from the VM network assignments.
- `modules/firewall` creates one Hetzner Cloud Firewall per VM role.
- `modules/servers` provisions the servers, assigns firewalls at creation, and attaches private networks.

## Inbound firewall policy

Inbound traffic is denied unless a rule allows it. The defaults allow public TCP 80/443 only to
the `frontend` role, TCP 8080 to `backend` from the `edge` subnet, and TCP 5432 to `database`
from the `data` subnet. Change `backend_port` or `database_port` in `terraform.tfvars` if the
services listen elsewhere.

SSH is disabled by default. To enable it, set `ssh_allowed_cidrs` to specific source ranges, for
example `["203.0.113.7/32"]`. Do not use `0.0.0.0/0` or `::/0` for SSH.

Outbound traffic remains unrestricted by this firewall policy. The SSH public key defaults to
`~/.ssh/id_ed25519.pub`; override `ssh_public_key_path` if needed.

## Use

Copy `terraform.example.tfvars` to `terraform.tfvars` and adjust the values. From this directory,
run `terraform init`, review `terraform plan`, and then apply the reviewed plan. The `moved` blocks
in `main.tf` preserve the addresses of the currently configured servers, networks, subnets, SSH
key, and private-network attachments when applying this module refactor.
