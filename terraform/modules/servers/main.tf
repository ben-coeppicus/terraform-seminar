locals {
  vm_network_attachments = flatten([
    for vm in var.vms : [
      for network_name in vm.network : {
        key          = "${vm.name}/${network_name}"
        vm_name      = vm.name
        network_name = network_name
      }
    ]
  ])
}

resource "hcloud_ssh_key" "main" {
  name       = "felix-w"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "hcloud_server" "vm" {
  for_each = { for vm in var.vms : vm.name => vm }

  name        = each.value.name
  server_type = each.value.server_type
  image       = each.value.image
  location    = "nbg1"
  ssh_keys    = [hcloud_ssh_key.main.id]
  firewall_ids = [
    var.firewall_ids[each.value.role]
  ]

  public_net {
    ipv4_enabled = true
    ipv6_enabled = true
  }
}

resource "hcloud_server_network" "private" {
  for_each = {
    for attachment in local.vm_network_attachments :
    attachment.key => attachment
  }

  server_id  = hcloud_server.vm[each.value.vm_name].id
  network_id = var.network_ids[each.value.network_name]
}
