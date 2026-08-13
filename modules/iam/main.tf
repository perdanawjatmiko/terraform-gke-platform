locals {
  service_accounts = {
    gke_nodes  = "GKE node service account"
    lms        = "LMS Kubernetes workload service account"
    ebitda     = "EBITDA Kubernetes workload service account"
    kms        = "KMS Kubernetes workload service account"
    monitoring = "Monitoring workload service account"
    cicd       = "CI/CD service account"

  }
}
resource "google_service_account" "this" {
  for_each = local.service_accounts

  project      = var.project_id
  account_id   = "${var.name_prefix}-${replace(each.key, "_", "-")}"
  display_name = each.value
}
resource "google_project_iam_member" "project_roles" {
  for_each = {
    for binding in flatten([
      for account_key, roles in var.project_roles : [
        for role in roles : {
          key         = "${account_key}-${role}"
          account_key = account_key
          role        = role

      }]
    ]) : binding.key => binding

  }
  project = var.project_id
  role    = each.value.role
  member  = "serviceAccount:${google_service_account.this[each.value.account_key].email}"
}
resource "google_service_account_iam_member" "workload_identity" {
  for_each = var.workload_identity_bindings

  service_account_id = google_service_account.this[each.value.google_service_account_key].name
  role               = "roles/iam.workloadIdentityUser"
  member             = "serviceAccount:${var.project_id}.svc.id.goog[${each.value.namespace}/${each.value.kubernetes_service_account}]"
}
