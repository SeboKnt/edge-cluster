# 1. Docker Hub Proxy: Cacht allgemeine Container-Images von Docker Hub
resource "nexus_repository_docker_proxy" "docker_hub_proxy" {
  name   = "docker-proxy"
  online = true

  docker {
    force_basic_auth   = false
    v1_enabled         = false
    path_based_routing = true
  }

  docker_proxy {
    index_type = "HUB"
  }

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://registry-1.docker.io"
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

# 2. Ollama Registry Proxy: Cacht KI-Modelle von registry.ollama.ai auf Port 5000
resource "nexus_repository_docker_proxy" "ollama_proxy" {
  name   = "ollama-proxy"
  online = true

  docker {
    force_basic_auth = false
    v1_enabled       = false
    http_port        = 5000
  }

  docker_proxy {
    index_type = "REGISTRY"
  }

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://registry.ollama.ai"
    content_max_age  = 1440
    metadata_max_age = 1440
  }

  storage {
    blob_store_name                = "default"
    strict_content_type_validation = false
  }

  negative_cache {
    enabled = true
    ttl     = 1440
  }
}
