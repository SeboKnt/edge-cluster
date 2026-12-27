# Helm Proxy: Cacht externe Helm-Charts
resource "nexus_repository_helm_proxy" "helm_proxy" {
  name   = "helm-proxy"
  online = true

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://charts.bitnami.com/bitnami"
    content_max_age  = 1440
    metadata_max_age = 1440
  }

  storage {
    blob_store_name                = "default"
    strict_content_type_validation = true
  }

  negative_cache {
    enabled = true
    ttl     = 1440
  }
}


