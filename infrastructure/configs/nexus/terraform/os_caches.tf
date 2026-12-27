resource "nexus_repository_apt_proxy" "ubuntu_apt_proxy" {
  name         = "ubuntu-apt-proxy"
  distribution = "jammy"
  flat         = false
  online       = true

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = false
    }
  }

  proxy {
    remote_url       = "http://archive.ubuntu.com/ubuntu/"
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

resource "nexus_repository_raw_proxy" "alpine_apk_proxy" {
  name   = "alpine-apk-proxy"
  online = true

  http_client {
    auto_block = true
    blocked    = false
    connection {
      use_trust_store = true
    }
  }

  proxy {
    remote_url       = "https://dl-cdn.alpinelinux.org/alpine/"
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
