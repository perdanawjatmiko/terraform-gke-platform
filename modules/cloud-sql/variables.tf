variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Cloud SQL region."
  type        = string
}
variable "name" {
  description = "Cloud SQL instance name."
  type        = string
}
variable "database_version" {
  description = "PostgreSQL version."
  type        = string
  default     = "POSTGRES_16"
}
variable "tier" {
  description = "Primary instance tier."
  type        = string
}
variable "edition" {
  description = "Cloud SQL edition. Use ENTERPRISE for db-custom-* tiers; ENTERPRISE_PLUS requires db-perf-optimized-* tiers."
  type        = string
  default     = "ENTERPRISE"

  validation {
    condition     = contains(["ENTERPRISE", "ENTERPRISE_PLUS"], var.edition)
    error_message = "edition must be ENTERPRISE or ENTERPRISE_PLUS."
  }
}
variable "replica_tier" {
  description = "Replica tier."
  type        = string
  default     = null
}
variable "disk_size_gb" {
  description = "SSD disk size in GB."
  type        = number
}
variable "disk_type" {
  description = "Disk type."
  type        = string
  default     = "PD_SSD"
}
variable "availability_type" {
  description = "ZONAL or REGIONAL."
  type        = string
  default     = "REGIONAL"
}
variable "private_network_id" {
  description = "VPC ID for private IP."
  type        = string
}
variable "private_services_dependency" {
  description = "Private service connection dependency token."
  type        = any
  default     = null
}
variable "databases" {
  description = "Databases to create on the instance."
  type        = list(string)
  default     = []
}
variable "backup_enabled" {
  description = "Enable automated backups."
  type        = bool
  default     = true
}
variable "pitr_enabled" {
  description = "Enable PITR."
  type        = bool
  default     = true
}
variable "backup_start_time" {
  description = "Backup start time UTC HH:MM."
  type        = string
  default     = "18:00"
}
variable "transaction_log_retention_days" {
  description = "Transaction log retention days."
  type        = number
  default     = 7
}
variable "retained_backups" {
  description = "Number of retained backups."
  type        = number
  default     = 14
}
variable "query_insights_enabled" {
  description = "Enable Query Insights."
  type        = bool
  default     = true
}
variable "maintenance_day" {
  description = "Maintenance day 1-7."
  type        = number
  default     = 7
}
variable "maintenance_hour" {
  description = "Maintenance hour UTC."
  type        = number
  default     = 18
}
variable "read_replica_enabled" {
  description = "Create a read replica."
  type        = bool
  default     = false
}
variable "deletion_protection" {
  description = "Enable deletion protection."
  type        = bool
  default     = true
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}
