provider "google" {
  project = var.project_id
  region  = var.region
}
resource "google_storage_bucket" "terraform_state" {
  name                        = var.state_bucket_name
  project                     = var.project_id
  location                    = var.bucket_location
  storage_class               = var.storage_class
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
  labels                      = var.labels

  versioning {
    enabled = true

  }
  retention_policy {
    retention_period = var.retention_period_seconds
    is_locked        = false

  }
  lifecycle_rule {
    condition {
      age        = var.noncurrent_version_age_days
      with_state = "ARCHIVED"

    }
    action {
      type = "Delete"

    }
  }
}
