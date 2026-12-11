variable "vms" {
  description = "VM definitions used to determine which private networks are required."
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

variable "network_ip_range" {
  description = "Address pool split into non-overlapping /24 ranges for private networks."
  type        = string
}

variable "network_zone" {
  description = "Hetzner network zone for the private network subnets."
  type        = string
}
