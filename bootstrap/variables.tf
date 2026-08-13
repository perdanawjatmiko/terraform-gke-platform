variable "project_id" {
  description = "Google Cloud project ID that owns the Terraform state bucket."
  type        = string
}
variable "region" {
  description = "Default Google Cloud region."
  type        = string
  default     = "asia-southeast2"
}
variable "state_bucket_name" {
  description = "Globally unique GCS bucket name for Terraform remote state."
  type        = string
}
variable "bucket_location" {
  description = "GCS bucket location for Terraform state."
  type        = string
  default     = "ASIA-SOUTHEAST2"
}
variable "storage_class" {
  description = "Storage class for Terraform state."
  type        = string
  default     = "STANDARD"
}
variable "retention_period_seconds" {
  description = "Minimum retention period for state objects."
  type        = number
  default     = 604800
}
variable "noncurrent_version_age_days" {
  description = "Age after which archived state object versions are deleted."
  type        = number
  default     = 90
}
variable "labels" {
  description = "Labels applied to the state bucket."
  type        = map(string)
  default = {
    managed_by = "terraform"
    purpose    = "terraform-state"

  }
}
