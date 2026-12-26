# Aktive Security Realms: DockerToken & HuggingFaceToken für Token-basierte Authentifizierung
resource "nexus_security_realms" "active_realms" {
  active = [
    "NexusAuthenticatingRealm",
    "DockerToken",
    "HuggingFaceToken"
  ]
}

# Anonymen Lesezugriff aktivieren (damit apk, apt, pip, etc. ohne Passwort aus Proxies cachen können)
resource "nexus_security_anonymous" "anonymous" {
  enabled    = true
  user_id    = "anonymous"
  realm_name = "NexusAuthorizingRealm"
}
