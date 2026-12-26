# System HTTP/HTTPS Proxy Konfiguration über Squid auf pitower
resource "sonatyperepo_system_config_http" "system_proxy" {
  http_proxy = {
    enabled = true
    host    = "192.168.180.41"
    port    = 3128
    authentication = {
      enabled = false
    }
  }
  https_proxy = {
    enabled = true
    host    = "192.168.180.41"
    port    = 3128
    authentication = {
      enabled = false
    }
  }
  non_proxy_hosts = [
    "localhost",
    "127.0.0.1",
    "*.svc",
    "*.cluster.local",
    "10.0.0.0/8"
  ]
}
