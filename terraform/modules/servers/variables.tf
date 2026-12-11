variable "vms" {
  description = "VM definitions to provision."
  type = list(object({
    name        = string
    cpu         = number
    ram         = number
    image       = string
    server_type = string
    role        = string
    network     = list(string)
  }))
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key installed on each server."
  type        = string
}

variable "firewall_ids" {
  description = "Firewall IDs keyed by VM role."
  type        = map(number)
}

variable "network_ids" {
  description = "Private network IDs keyed by network name."
  type        = map(number)
}
