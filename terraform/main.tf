moved {
  from = hcloud_ssh_key.main
  to   = module.servers.hcloud_ssh_key.main
}

moved {
  from = hcloud_server.vm["frontend"]
  to   = module.servers.hcloud_server.vm["frontend"]
}

moved {
  from = hcloud_server.vm["backend"]
  to   = module.servers.hcloud_server.vm["backend"]
}

moved {
  from = hcloud_server.vm["database"]
  to   = module.servers.hcloud_server.vm["database"]
}

moved {
  from = hcloud_network.private["edge"]
  to   = module.network.hcloud_network.private["edge"]
}

moved {
  from = hcloud_network.private["data"]
  to   = module.network.hcloud_network.private["data"]
}

moved {
  from = hcloud_network_subnet.private["edge"]
  to   = module.network.hcloud_network_subnet.private["edge"]
}

moved {
  from = hcloud_network_subnet.private["data"]
  to   = module.network.hcloud_network_subnet.private["data"]
}

moved {
  from = hcloud_server_network.private["frontend/edge"]
  to   = module.servers.hcloud_server_network.private["frontend/edge"]
}

moved {
  from = hcloud_server_network.private["backend/edge"]
  to   = module.servers.hcloud_server_network.private["backend/edge"]
}

moved {
  from = hcloud_server_network.private["backend/data"]
  to   = module.servers.hcloud_server_network.private["backend/data"]
}

moved {
  from = hcloud_server_network.private["database/data"]
  to   = module.servers.hcloud_server_network.private["database/data"]
}

module "network" {
  source = "./modules/network"

  vms              = var.vms
  network_ip_range = var.network_ip_range
  network_zone     = var.network_zone
}

module "firewall" {
  source = "./modules/firewall"

  vms               = var.vms
  ssh_allowed_cidrs = var.ssh_allowed_cidrs
  backend_port      = var.backend_port
  database_port     = var.database_port
  network_cidrs     = module.network.network_cidrs
}

module "servers" {
  source = "./modules/servers"

  vms                 = var.vms
  ssh_public_key_path = var.ssh_public_key_path
  firewall_ids        = module.firewall.firewall_ids
  network_ids         = module.network.network_ids
}
