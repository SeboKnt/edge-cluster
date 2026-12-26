# Aktive Security Realms: DockerToken & HuggingFaceToken für Token-basierte Authentifizierung
resource "nexus_security_realms" "active_realms" {
  active = [
    "NexusAuthenticatingRealm",
    "DockerToken",
    "HuggingFaceToken"
  ]
}
