variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Cluster region."
  type        = string
}
variable "zones" {
  description = "Regional cluster zones."
  type        = list(string)
}
variable "cluster_name" {
  description = "GKE cluster name."
  type        = string
}
variable "network_id" {
  description = "VPC ID."
  type        = string
}
variable "subnet_id" {
  description = "Subnet ID."
  type        = string
}
variable "pod_range_name" {
  description = "Pod secondary range name."
  type        = string
}
variable "service_range_name" {
  description = "Service secondary range name."
  type        = string
}
variable "release_channel" {
  description = "GKE release channel."
  type        = string
  default     = "REGULAR"
}
variable "deletion_protection" {
  description = "Enable cluster deletion protection."
  type        = bool
  default     = true
}
variable "enable_private_endpoint" {
  description = "Expose only the private control plane endpoint."
  type        = bool
  default     = false
}
variable "master_ipv4_cidr_block" {
  description = "Control plane CIDR block."
  type        = string
  default     = "172.16.0.0/28"
}
variable "binary_authorization_enabled" {
  description = "Enable Binary Authorization policy enforcement."
  type        = bool
  default     = false
}
variable "datapath_provider" {
  description = "GKE datapath provider. ADVANCED_DATAPATH enables GKE Dataplane V2 and must not be combined with legacy network_policy."
  type        = string
  default     = "ADVANCED_DATAPATH"
}
variable "network_policy_enabled" {
  description = "Enable legacy Calico network policy when not using ADVANCED_DATAPATH."
  type        = bool
  default     = true
}
variable "maintenance_start_time" {
  description = "Maintenance window start RFC3339."
  type        = string
  default     = "2026-01-01T17:00:00Z"
}
variable "maintenance_end_time" {
  description = "Maintenance window end RFC3339."
  type        = string
  default     = "2026-01-01T21:00:00Z"
}
variable "maintenance_recurrence" {
  description = "Maintenance recurrence RRULE."
  type        = string
  default     = "FREQ=WEEKLY;BYDAY=SA"
}
variable "logging_components" {
  description = "GKE logging components."
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS", "WORKLOADS"]
}
variable "monitoring_components" {
  description = "GKE monitoring components."
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS"]
}
variable "master_authorized_networks" {
  description = "CIDRs allowed to access the public control plane endpoint."
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}
