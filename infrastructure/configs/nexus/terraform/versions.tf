terraform {
  required_version = ">= 1.3.0"
  required_providers {
    nexus = {
      source  = "datadrivers/nexus"
      version = ">= 2.1.0"
    }
    sonatyperepo = {
      source  = "sonatype-nexus-community/sonatyperepo"
      version = ">= 0.1.0"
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

provider "sonatyperepo" {
  url      = var.nexus_url
  username = var.nexus_username
  password = var.nexus_password
}
