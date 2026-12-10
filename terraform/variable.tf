variable "vms" {
  type = list(object({
    name        = string
    cpu         = number
    ram         = number
    image       = string
    server_type = string
    network     = list(string)
  }))
  default = []
  validation {
    condition     = length(var.vms) > 0
    error_message = "Liste vms muss elemente enthalten"
  }
}

variable "network_ip_range" {
  description = "IP range shared by the private networks."
  type        = string
  default     = "10.0.1.0/24"
}

variable "network_subnet_cidr" {
  description = "Subnet CIDR created in each private network."
  type        = string
  default     = "10.0.1.0/24"
}

variable "network_zone" {
  description = "Hetzner network zone for the private network subnets."
  type        = string
  default     = "eu-central"
}