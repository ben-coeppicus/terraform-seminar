locals {
  public_ips = ["0.0.0.0/0", "::/0"]
  roles      = toset([for vm in var.vms : vm.role])

  rules = flatten([
    for role in local.roles : concat(
      length(var.ssh_allowed_cidrs) == 0 ? [] : [{
        role        = role
        protocol    = "tcp"
        port        = "22"
        source_ips  = var.ssh_allowed_cidrs
        description = "SSH from configured admin CIDRs"
      }],
      role == "frontend" ? [
        {
          role        = role
          protocol    = "tcp"
          port        = "80"
          source_ips  = local.public_ips
          description = "Public HTTP"
        },
        {
          role        = role
          protocol    = "tcp"
          port        = "443"
          source_ips  = local.public_ips
          description = "Public HTTPS"
        }
      ] : [],
      role == "backend" ? [{
        role        = role
        protocol    = "tcp"
        port        = tostring(var.backend_port)
        source_ips  = [var.network_cidrs["edge"]]
        description = "Backend service from the edge network"
      }] : [],
      role == "database" ? [{
        role        = role
        protocol    = "tcp"
        port        = tostring(var.database_port)
        source_ips  = [var.network_cidrs["data"]]
        description = "Database service from the data network"
      }] : []
    )
  ])
}

resource "hcloud_firewall" "role" {
  for_each = local.roles

  name = "seminar-${each.key}"

  dynamic "rule" {
    for_each = [for rule in local.rules : rule if rule.role == each.key]

    content {
      direction   = "in"
      protocol    = rule.value.protocol
      port        = rule.value.port
      source_ips  = rule.value.source_ips
      description = rule.value.description
    }
  }
}
