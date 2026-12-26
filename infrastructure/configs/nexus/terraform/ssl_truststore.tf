# Squid Root-CA Zertifikat in den internen SSL-Truststore von Nexus importieren
resource "nexus_security_ssl_truststore" "squid_ca" {
  pem = file("${path.module}/squid-ca.crt")
}
