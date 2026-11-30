variable "region" {
  description = "GCP region for this environment"
  type        = string
  default     = "us-west1"
}

variable "project_id" {
  description = "GCP project ID"
  type        = string
}

# -----------------------------------------------------------------------------
# Dev Environment Variables
# Override defaults via terraform.tfvars or -var flags.
# -----------------------------------------------------------------------------

# Container runtime selection — enable one or both
variable "enable_cloud_run" {
  description = "Enable Cloud Run container runtime"
  type        = bool
  default     = true
}

variable "enable_gke" {
  description = "Enable GKE Kubernetes container runtime"
  type        = bool
  default     = false
}

# Cloud Run settings
variable "container_image" {
  description = "Docker image for the Cloud Run service (Artifact Registry URI)"
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

# Database
variable "db_tier" {
  description = "Cloud SQL instance tier"
  type        = string
  default     = "db-f1-micro"
}

# Cache
variable "redis_memory_size_gb" {
  description = "Memorystore Redis memory size in GB"
  type        = number
  default     = 1
}

variable "ssl_certificate_name" {
  description = "Name of a global Compute Engine SSL certificate in this project, issued as ECDSA P-256 for the apex and wildcard domains. Leave empty to use Google-managed TLS. Provision and rotate supplied certificates separately."
  type        = string
  default     = ""

  validation {
    condition     = var.ssl_certificate_name == "" || can(regex("^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$", var.ssl_certificate_name))
    error_message = "Supply a global Compute Engine SSL certificate name, or leave it empty."
  }
}
