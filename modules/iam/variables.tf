variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "name_prefix" {
  description = "Prefix for service account IDs."
  type        = string
}
variable "project_roles" {
  description = "Project IAM roles per managed service account key."
  type        = map(list(string))
  default = {
    gke_nodes = [
      "roles/logging.logWriter",
      "roles/monitoring.metricWriter",
      "roles/monitoring.viewer"
    ]
    lms        = ["roles/cloudsql.client", "roles/secretmanager.secretAccessor"]
    ebitda     = ["roles/cloudsql.client", "roles/secretmanager.secretAccessor"]
    kms        = ["roles/cloudsql.client", "roles/secretmanager.secretAccessor", "roles/storage.objectUser"]
    monitoring = ["roles/monitoring.viewer"]
    cicd       = ["roles/artifactregistry.writer", "roles/container.developer"]

  }
}
