resource "google_monitoring_notification_channel" "email" {
  for_each = var.notification_channels

  project      = var.project_id
  display_name = each.value.display_name
  type         = "email"
  labels = {
    email_address = each.value.email_address

  }
  enabled = true
}
resource "google_monitoring_alert_policy" "policies" {
  for_each = var.alert_policies

  project      = var.project_id
  display_name = each.value.display_name
  combiner     = "OR"
  enabled      = each.value.enabled

  conditions {
    display_name = each.value.display_name
    condition_threshold {
      filter          = each.value.filter
      duration        = each.value.duration
      comparison      = each.value.comparison
      threshold_value = each.value.threshold_value
      aggregations {
        alignment_period   = each.value.alignment_period
        per_series_aligner = each.value.per_series_aligner

      }
    }
  }
  notification_channels = [for channel in google_monitoring_notification_channel.email : channel.name]
  user_labels           = var.labels
}
