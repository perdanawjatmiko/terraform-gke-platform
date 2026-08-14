variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Redis region."
  type        = string
}
variable "name" {
  description = "Redis instance name."
  type        = string
}
variable "network_id" {
  description = "Authorized VPC network ID."
  type        = string
}
variable "private_services_dependency" {
  description = "Private service connection dependency token."
  type        = any
  default     = null
}
variable "tier" {
  description = "Redis tier."
  type        = string
  default     = "STANDARD_HA"
}
variable "memory_size_gb" {
  description = "Redis memory size in GB."
  type        = number
  default     = 8
}
variable "redis_version" {
  description = "Redis version."
  type        = string
  default     = "REDIS_7_0"
}
variable "auth_enabled" {
  description = "Enable Redis AUTH."
  type        = bool
  default     = true
}
variable "transit_encryption_enabled" {
  description = "Enable in-transit encryption."
  type        = bool
  default     = true
}
variable "maintenance_day" {
  description = "Maintenance day."
  type        = string
  default     = "SUNDAY"
}
variable "maintenance_hour" {
  description = "Maintenance hour UTC."
  type        = number
  default     = 19
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}
