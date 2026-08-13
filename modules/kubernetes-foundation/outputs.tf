output "namespaces" {
  description = "Created namespaces."
  value       = keys(kubernetes_namespace.this)
}