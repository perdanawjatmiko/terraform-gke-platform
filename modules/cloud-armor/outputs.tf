output "policy_name" {
  description = "Cloud Armor security policy name."
  value       = google_compute_security_policy.this.name
}
output "policy_id" {
  description = "Cloud Armor security policy ID."
  value       = google_compute_security_policy.this.id
}