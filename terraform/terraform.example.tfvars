vms = [
  {
    name        = "frontend"
    role        = "frontend"
    server_type = "cx23"
    image       = "ubuntu-24.04"
    cpu         = 0
    ram         = 0
    network     = ["edge"]
  },
  {
    name        = "backend"
    role        = "backend"
    server_type = "cx23"
    image       = "ubuntu-24.04"
    cpu         = 0
    ram         = 0
    network     = ["edge", "data"]
  },
  {
    name        = "database"
    role        = "database"
    server_type = "cx23"
    image       = "ubuntu-24.04"
    cpu         = 0
    ram         = 0
    network     = ["data"]
  }
]

# Add your own public IP as a /32 (or IPv6 /128) to enable SSH.
ssh_allowed_cidrs = []

backend_port  = 8080
database_port = 5432
