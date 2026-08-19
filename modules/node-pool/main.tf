resource "google_container_node_pool" "this" {
  project    = var.project_id
  name       = var.name
  location   = var.region
  cluster    = var.cluster_name
  node_count = var.autoscaling.enabled ? null : var.node_count

  dynamic "autoscaling" {
    for_each = var.autoscaling.enabled ? [var.autoscaling] : []
    content {
      total_min_node_count = autoscaling.value.min_node_count
      total_max_node_count = autoscaling.value.max_node_count

    }
  }
  management {
    auto_repair  = true
    auto_upgrade = true

  }
  upgrade_settings {
    max_surge       = var.max_surge
    max_unavailable = var.max_unavailable

  }
  node_config {
    machine_type    = var.machine_type
    disk_size_gb    = var.disk_size_gb
    disk_type       = var.disk_type
    image_type      = "COS_CONTAINERD"
    service_account = var.service_account_email
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    labels          = merge(var.labels, { workload = var.workload })
    tags            = var.network_tags

    shielded_instance_config {
      enable_secure_boot          = true
      enable_integrity_monitoring = true

    }
    workload_metadata_config {
      mode = "GKE_METADATA"

    }
    dynamic "taint" {
      for_each = var.taints
      content {
        key    = taint.value.key
        value  = taint.value.value
        effect = taint.value.effect

      }
    }
  }
}
