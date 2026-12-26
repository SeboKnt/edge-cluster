variable "nexus_url" {
  type        = string
  description = "Internal URL to Nexus Sonatype Repository Manager"
  default     = "http://nexus.nexus.svc.cluster.local:8081"
}

variable "nexus_username" {
  type        = string
  description = "Administrator username for Nexus"
  default     = "admin"
}

variable "nexus_password" {
  type        = string
  description = "Administrator password for Nexus"
  sensitive   = true
}
