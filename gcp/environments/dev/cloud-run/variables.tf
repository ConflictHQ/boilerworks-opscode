variable "name" { type = string }
variable "env" { type = string }
variable "region" { type = string }
variable "project_id" { type = string }
variable "labels" { type = map(string) }
variable "domain" { type = string }
variable "network_id" { type = string }
variable "subnet_id" { type = string }
variable "dns_zone_name" { type = string }
variable "container_image" { type = string }
variable "db_connection_name" { type = string }
variable "db_secret_id" { type = string }
variable "app_secret_id" { type = string }
variable "storage_bucket" { type = string }

variable "ssl_certificate_name" {
  description = "Name of a global Compute Engine SSL certificate in this project, issued as ECDSA P-256 for the apex and wildcard domains. Leave empty to use Google-managed TLS. Provision and rotate supplied certificates separately."
  type        = string
  default     = ""

  validation {
    condition     = var.ssl_certificate_name == "" || can(regex("^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$", var.ssl_certificate_name))
    error_message = "Supply a global Compute Engine SSL certificate name, or leave it empty."
  }
}
