output "instance_name" {
  description = "Primary instance name."
  value       = google_sql_database_instance.primary.name
}
output "connection_name" {
  description = "Cloud SQL connection name."
  value       = google_sql_database_instance.primary.connection_name
}
output "private_ip_address" {
  description = "Private IP address."
  value       = google_sql_database_instance.primary.private_ip_address
}
output "replica_name" {
  description = "Replica instance name."
  value       = try(google_sql_database_instance.replica[0].name, null)
}