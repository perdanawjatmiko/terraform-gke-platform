output "service_account_names" {
  description = "Service account resource names keyed by logical name."
  value       = { for key, account in google_service_account.this : key => account.name }
}

output "service_account_emails" {
  description = "Service account emails keyed by logical name."
  value       = { for key, account in google_service_account.this : key => account.email }
}
