variable "vms" {
  type = list(object({
    name        = string
    cpu         = number
    ram         = number
    image       = string
    server_type = string
    role        = string
    network     = list(string)
  }))
  default = []
  validation {
    condition = length(var.vms) > 0 && alltrue([
      for vm in var.vms :
      contains(["frontend", "backend", "database"], vm.role) &&
      (vm.role != "backend" || contains(vm.network, "edge")) &&
      (vm.role != "database" || contains(vm.network, "data"))
    ])
    error_message = "Define VMs with frontend, backend, or database roles; backend VMs need the edge network and database VMs need the data network."
  }
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key installed on each server."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "ssh_allowed_cidrs" {
  description = "Specific IPv4 or IPv6 CIDRs allowed to connect to SSH. Empty disables SSH ingress."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for cidr in var.ssh_allowed_cidrs :
      can(cidrhost(cidr, 0)) && !contains(["0.0.0.0/0", "::/0"], cidr)
    ])
    error_message = "SSH sources must be valid, specific CIDRs; do not allow SSH from the entire internet."
  }
}

variable "backend_port" {
  description = "TCP port used by the backend service, reachable from the edge network."
  type        = number
  default     = 8080

  validation {
    condition     = var.backend_port >= 1 && var.backend_port <= 65535
    error_message = "backend_port must be between 1 and 65535."
  }
}

variable "database_port" {
  description = "TCP port used by the database, reachable from the data network."
  type        = number
  default     = 5432

  validation {
    condition     = var.database_port >= 1 && var.database_port <= 65535
    error_message = "database_port must be between 1 and 65535."
  }
}

variable "network_ip_range" {
  description = "Address pool split into non-overlapping /24 ranges for private networks."
  type        = string
  default     = "10.0.0.0/16"
}

variable "network_zone" {
  description = "Hetzner network zone for the private network subnets."
  type        = string
  default     = "eu-central"
}