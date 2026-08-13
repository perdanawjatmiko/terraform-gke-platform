resource "google_storage_bucket" "this" {
  for_each = var.buckets

  project                     = var.project_id
  name                        = each.value.name
  location                    = each.value.location
  storage_class               = each.value.storage_class
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = each.value.force_destroy
  labels                      = merge(var.labels, each.value.labels)

  versioning {
    enabled = each.value.versioning_enabled

  }
  dynamic "retention_policy" {
    for_each = each.value.retention_period_seconds == null ? [] : [each.value.retention_period_seconds]
    content {
      retention_period = retention_policy.value
      is_locked        = false

    }
  }
  dynamic "lifecycle_rule" {
    for_each = each.value.lifecycle_age_days == null ? [] : [each.value.lifecycle_age_days]
    content {
      condition {
        age = lifecycle_rule.value

      }
      action {
        type = "Delete"

      }
    }
  }
}
