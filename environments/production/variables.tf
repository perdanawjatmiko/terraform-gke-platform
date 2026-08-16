variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Google Cloud region."
  type        = string
  default     = "asia-southeast2"
}
variable "zones" {
  description = "Regional GKE zones."
  type        = list(string)
  default     = ["asia-southeast2-a", "asia-southeast2-b", "asia-southeast2-c"]
}
variable "environment" {
  description = "Environment name."
  type        = string
  default     = "production"
}
variable "name_prefix" {
  description = "Company/project naming prefix."
  type        = string
}
variable "cluster_name" {
  description = "GKE cluster name."
  type        = string
}
variable "network_name" {
  description = "VPC name."
  type        = string
}
variable "subnet_name" {
  description = "Subnet name."
  type        = string
}
variable "subnet_cidr" {
  description = "Primary subnet CIDR."
  type        = string
  default     = "10.10.0.0/16"
}
variable "pod_cidr" {
  description = "Pod CIDR."
  type        = string
  default     = "10.20.0.0/16"
}
variable "service_cidr" {
  description = "Service CIDR."
  type        = string
  default     = "10.30.0.0/20"
}
variable "master_ipv4_cidr_block" {
  description = "GKE control plane CIDR."
  type        = string
  default     = "172.16.0.0/28"
}
variable "master_authorized_networks" {
  description = "CIDRs allowed to access the public GKE control plane endpoint."
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}
variable "release_channel" {
  description = "GKE release channel."
  type        = string
  default     = "REGULAR"
}
variable "deletion_protection" {
  description = "Enable deletion protection where supported."
  type        = bool
  default     = true
}
variable "labels" {
  description = "Common labels."
  type        = map(string)
  default     = { managed_by = "terraform", team = "platform", cost_center = "shared" }
}
variable "node_pools" {
  description = "Node pool definitions."
  type = map(object({
    workload     = string
    machine_type = string
    node_count   = number
    disk_size_gb = number
    autoscaling = object({
      enabled        = bool
      min_node_count = number
      max_node_count = number
    })
    taints = optional(list(object({
      key    = string
      value  = string
      effect = string
    })), [])
  }))
}
variable "databases" {
  description = "Cloud SQL definitions."
  type        = map(any)
}
variable "redis" {
  description = "Redis configuration."
  type        = any
}
variable "storage_buckets" {
  description = "Storage bucket definitions."
  type        = map(any)
}
variable "artifact_registry_repository_id" {
  description = "Artifact Registry Docker repository ID."
  type        = string
  default     = "company-docker"
}
variable "secret_ids" {
  description = "Secret containers to create."
  type        = list(string)
}
variable "notification_channels" {
  description = "Monitoring notification channels."
  type        = map(any)
  default     = {}
}
variable "alert_policies" {
  description = "Monitoring alert policies."
  type        = map(any)
  default     = {}
}
variable "lms_domain" {
  description = "Future LMS domain."
  type        = string
  default     = "lms-apn.dev-agrinas.iddev-agrinas.id"
}
variable "ebitda_domain" {
  description = "Future EBITDA domain."
  type        = string
  default     = "ebitdamax-apn.dev-agrinas.id-agrinas.id"
}
variable "kms_domain" {
  description = "Future KMS domain."
  type        = string
  default     = "lumbung-apn.dev-agrinas.id-agrinas.id"
}
