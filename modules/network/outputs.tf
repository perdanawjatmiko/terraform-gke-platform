output "network_name" {
  description = "VPC name."
  value       = google_compute_network.this.name
}
output "network_id" {
  description = "VPC ID."
  value       = google_compute_network.this.id
}
output "subnet_name" {
  description = "Subnet name."
  value       = google_compute_subnetwork.gke.name
}
output "subnet_id" {
  description = "Subnet ID."
  value       = google_compute_subnetwork.gke.id
}
output "pod_range_name" {
  description = "Pod range name."
  value       = var.pod_range_name
}
output "service_range_name" {
  description = "Service range name."
  value       = var.service_range_name
}
output "private_services_connection" {
  description = "Private services connection."
  value       = google_service_networking_connection.private_services.id
}