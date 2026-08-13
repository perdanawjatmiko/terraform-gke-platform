output "project_id" {
  description = "Project ID."
  value       = var.project_id
}
output "region" {
  description = "Region."
  value       = var.region
}
output "vpc_name" {
  description = "VPC name."
  value       = module.network.network_name
}
output "subnet_name" {
  description = "Subnet name."
  value       = module.network.subnet_name
}
output "gke_cluster_name" {
  description = "GKE cluster name."
  value       = module.gke.cluster_name
}
output "node_pool_names" {
  description = "Node pool names."
  value       = { for key, pool in module.node_pools : key => pool.name }
}
output "cloud_sql_instance_names" {
  description = "Cloud SQL instance names."
  value       = { for key, db in module.cloud_sql : key => db.instance_name }
}
output "redis_instance_name" {
  description = "Redis instance name."
  value       = module.redis.name
}
output "artifact_registry_repository" {
  description = "Artifact Registry repository."
  value       = module.artifact_registry.repository_name
}
output "storage_bucket_names" {
  description = "Storage bucket names."
  value       = module.storage.bucket_names
}
output "cloud_armor_policy" {
  description = "Cloud Armor policy name."
  value       = module.cloud_armor.policy_name
}