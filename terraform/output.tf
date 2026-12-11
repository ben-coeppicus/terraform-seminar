output "ips" {
  description = "Public IPv4 addresses of the managed servers."
  value       = module.servers.public_ipv4
}