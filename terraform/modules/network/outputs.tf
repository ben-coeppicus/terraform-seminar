output "network_ids" {
  value = {
    for name, network in hcloud_network.private : name => network.id
  }

  depends_on = [hcloud_network_subnet.private]
}

output "network_cidrs" {
  value = local.private_network_cidrs
}
