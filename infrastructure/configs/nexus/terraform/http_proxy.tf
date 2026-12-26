# System HTTP/HTTPS Proxy Konfiguration über Squid auf pitower (idempotent via REST-API)
resource "null_resource" "system_http_proxy" {
  triggers = {
    proxy_host      = "192.168.180.41"
    proxy_port      = "3128"
    non_proxy_hosts = "localhost,127.0.0.1,*.svc,*.cluster.local,10.0.0.0/8"
  }

  provisioner "local-exec" {
    command = <<-EOT
      curl -f -s -u "${var.nexus_username}:${var.nexus_password}" -X PUT "${var.nexus_url}/service/rest/v1/http" \
        -H "Content-Type: application/json" \
        -d '{
          "nonProxyHosts": [
            "localhost",
            "127.0.0.1",
            "*.svc",
            "*.cluster.local",
            "10.0.0.0/8"
          ],
          "userAgent": "",
          "timeout": 20,
          "retries": 2,
          "httpProxy": {
            "enabled": true,
            "host": "192.168.180.41",
            "port": "3128",
            "authInfo": {
              "enabled": false,
              "username": "",
              "password": "",
              "ntlmHost": "",
              "ntlmDomain": ""
            }
          },
          "httpsProxy": {
            "enabled": true,
            "host": "192.168.180.41",
            "port": "3128",
            "authInfo": {
              "enabled": false,
              "username": "",
              "password": "",
              "ntlmHost": "",
              "ntlmDomain": ""
            }
          }
        }'
    EOT
  }
}
