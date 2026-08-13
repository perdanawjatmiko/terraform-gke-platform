output "notification_channel_names" {
  description = "Notification channel resource names."
  value       = { for key, channel in google_monitoring_notification_channel.email : key => channel.name }
}
output "alert_policy_names" {
  description = "Alert policy names."
  value       = { for key, policy in google_monitoring_alert_policy.policies : key => policy.name }
}