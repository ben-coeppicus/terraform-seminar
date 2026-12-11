output "public_ipv4" {
  value = {
    for name, server in hcloud_server.vm : name => server.ipv4_address
  }
}
