output "ips" {
  value = {
    for name, vm in hcloud_server.vm : name => vm.ipv4_address
    }
  }