resource "kubernetes_namespace" "this" {
  for_each = var.namespaces

  metadata {
    name = each.key
    labels = merge(var.labels, {
      environment = var.environment
      application = each.value.application
      team        = each.value.team
      managed-by  = "terraform"
    })

  }
}
resource "kubernetes_service_account" "workloads" {
  for_each = var.workload_service_accounts

  metadata {
    name      = each.value.name
    namespace = each.value.namespace
    annotations = {
      "iam.gke.io/gcp-service-account" = each.value.google_service_account_email

    }
    labels = var.labels

  }
  depends_on = [kubernetes_namespace.this]
}
resource "kubernetes_resource_quota" "this" {
  for_each = var.resource_quotas

  metadata {
    name      = "default-quota"
    namespace = each.key

  }
  spec {
    hard = each.value

  }
  depends_on = [kubernetes_namespace.this]
}
