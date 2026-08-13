variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "GKE cluster region."
  type        = string
}
variable "cluster_name" {
  description = "GKE cluster name."
  type        = string
}
variable "name" {
  description = "Node pool name."
  type        = string
}
variable "workload" {
  description = "Workload label value."
  type        = string
}
variable "machine_type" {
  description = "Node machine type."
  type        = string
}
variable "node_count" {
  description = "Fixed node count when autoscaling is disabled."
  type        = number
  default     = 1
}
variable "disk_size_gb" {
  description = "Node boot disk size."
  type        = number
  default     = 100
}
variable "disk_type" {
  description = "Node boot disk type."
  type        = string
  default     = "pd-balanced"
}
variable "service_account_email" {
  description = "Node service account email."
  type        = string
}
variable "labels" {
  description = "Node labels."
  type        = map(string)
  default     = {}
}
variable "network_tags" {
  description = "Network tags."
  type        = list(string)
  default     = []
}
variable "max_surge" {
  description = "Max surge during upgrade."
  type        = number
  default     = 1
}
variable "max_unavailable" {
  description = "Max unavailable during upgrade."
  type        = number
  default     = 0
}
variable "autoscaling" {
  description = "Node pool autoscaling settings."
  type = object({
    enabled        = bool
    min_node_count = number
    max_node_count = number
  })
  default = {
    enabled        = true
    min_node_count = 1
    max_node_count = 3

  }
}
variable "taints" {
  description = "Node taints."
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = []
}
