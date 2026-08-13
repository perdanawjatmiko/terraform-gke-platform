variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Google Cloud region."
  type        = string
}
variable "network_name" {
  description = "VPC name."
  type        = string
}
variable "subnet_name" {
  description = "GKE subnet name."
  type        = string
}
variable "subnet_cidr" {
  description = "Primary subnet CIDR."
  type        = string
}
variable "pod_cidr" {
  description = "GKE pod secondary range CIDR."
  type        = string
}
variable "service_cidr" {
  description = "GKE service secondary range CIDR."
  type        = string
}
variable "pod_range_name" {
  description = "Pod secondary range name."
  type        = string
  default     = "pods"
}
variable "service_range_name" {
  description = "Service secondary range name."
  type        = string
  default     = "services"
}
variable "private_services_prefix_length" {
  description = "Prefix length for Private Service Access."
  type        = number
  default     = 16
}