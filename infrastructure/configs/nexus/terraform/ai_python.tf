# Pip Proxy für Fission
resource "nexus_repository_pypi_proxy" "pypi_proxy" {
  name   = "pypi-proxy"
  online = true

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://pypi.org"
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

# Hugging Face Proxy
resource "nexus_repository_raw_proxy" "huggingface_proxy" {
  name   = "huggingface-proxy"
  online = true

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://huggingface.co"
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
