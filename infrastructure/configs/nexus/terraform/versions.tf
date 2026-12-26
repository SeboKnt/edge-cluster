terraform {
  required_version = ">= 1.3.0"
  required_providers {
    nexus = {
      source  = "datadrivers/nexus"
      version = ">= 2.1.0"
    }
    restapi = {
      source  = "Mastercard/restapi"
      version = ">= 1.18.0"
    }
  }
  backend "kubernetes" {
    secret_suffix     = "nexus-tf-state"
    in_cluster_config = true
    namespace         = "nexus"
  }
}

provider "nexus" {
  insecure = true
  url      = var.nexus_url
  username = var.nexus_username
  password = var.nexus_password
}

provider "restapi" {
  uri                  = var.nexus_url
  write_returns_object = false
  debug                = false
  username             = var.nexus_username
  password             = var.nexus_password
}
