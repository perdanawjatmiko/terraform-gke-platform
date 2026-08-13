output "repository_id" {
  description = "Repository ID."
  value       = google_artifact_registry_repository.this.repository_id
}
output "repository_name" {
  description = "Repository name."
  value       = google_artifact_registry_repository.this.name
}