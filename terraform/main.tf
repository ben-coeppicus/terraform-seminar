resource "hcloud_ssh_key" "main" {
  name       = "felix-w"
  public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
}

resource "hcloud_server" "vm" {
  for_each    = { for vm in var.vms : vm.name => vm }
  name        = each.value.name
  server_type = each.value.server_type
  image       = each.value.image
  location    = "nbg1"
  ssh_keys    = [hcloud_ssh_key.main.id]

  public_net {
    ipv4_enabled = true
    ipv6_enabled = true
  }
}

locals {
  private_network_names = sort(tolist(toset(flatten([
    for vm in var.vms : vm.network
  ]))))

  private_network_cidrs = {
    for index, network_name in local.private_network_names :
    network_name => cidrsubnet(var.network_ip_range, 8, index)
  }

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

resource "hcloud_network" "private" {
  for_each = toset(local.private_network_names)

  name     = each.key
  ip_range = local.private_network_cidrs[each.key]
}

resource "hcloud_network_subnet" "private" {
  for_each = hcloud_network.private

  network_id   = each.value.id
  type         = "cloud"
  network_zone = var.network_zone
  ip_range     = local.private_network_cidrs[each.key]
}

resource "hcloud_server_network" "private" {
  for_each = {
    for attachment in local.vm_network_attachments :
    attachment.key => attachment
  }

  server_id  = hcloud_server.vm[each.value.vm_name].id
  network_id = hcloud_network.private[each.value.network_name].id

  depends_on = [hcloud_network_subnet.private]
}
