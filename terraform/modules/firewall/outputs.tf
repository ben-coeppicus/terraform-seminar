output "firewall_ids" {
  value = {
    for role, firewall in hcloud_firewall.role : role => firewall.id
  }
}
