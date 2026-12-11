locals {
  private_network_names = sort(tolist(toset(flatten([
    for vm in var.vms : vm.network
  ]))))

  private_network_cidrs = {
    for index, network_name in local.private_network_names :
    network_name => cidrsubnet(var.network_ip_range, 8, index)
  }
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
