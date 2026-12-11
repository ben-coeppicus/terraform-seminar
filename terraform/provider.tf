terraform {
  required_version = ">= 1.1.0"

  required_providers {
    hcloud = {
      source = "hetznercloud/hcloud"
    }
  }
}

provider "hcloud" {}