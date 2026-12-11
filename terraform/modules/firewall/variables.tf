variable "vms" {
  description = "VM definitions used to create one firewall per role."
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

variable "ssh_allowed_cidrs" {
  description = "Specific IP CIDRs allowed to connect to SSH."
  type        = list(string)
}

variable "backend_port" {
  description = "Backend service TCP port."
  type        = number
}

variable "database_port" {
  description = "Database service TCP port."
  type        = number
}

variable "network_cidrs" {
  description = "CIDR ranges of the private networks, keyed by network name."
  type        = map(string)
}
