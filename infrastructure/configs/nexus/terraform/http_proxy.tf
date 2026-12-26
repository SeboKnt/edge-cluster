# System HTTP/HTTPS Proxy Konfiguration über Squid auf pitower
resource "restapi_object" "system_http_proxy" {
  path          = "/service/rest/v1/http"
  read_path     = "/service/rest/v1/http"
  update_path   = "/service/rest/v1/http"
  update_method = "PUT"
  create_method = "PUT"
  destroy_method = "DELETE"
  id_attribute  = "timeout"

  data = jsonencode({
    timeout   = 20
    retries   = 2
    userAgent = ""
    nonProxyHosts = [
      "localhost",
      "127.0.0.1",
      "*.svc",
      "*.cluster.local",
      "10.0.0.0/8"
    ]
    httpProxy = {
      enabled  = true
      host     = "192.168.180.41"
      port     = "3128"
      authInfo = {
        enabled    = false
        username   = ""
        password   = ""
        ntlmHost   = ""
        ntlmDomain = ""
      }
    }
    httpsProxy = {
      enabled  = true
      host     = "192.168.180.41"
      port     = "3128"
      authInfo = {
        enabled    = false
        username   = ""
        password   = ""
        ntlmHost   = ""
        ntlmDomain = ""
      }
    }
  })
}
