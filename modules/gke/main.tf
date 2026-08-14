resource "google_container_cluster" "this" {
  provider = google-beta

  project                  = var.project_id
  name                     = var.cluster_name
  location                 = var.region
  node_locations           = var.zones
  network                  = var.network_id
  subnetwork               = var.subnet_id
  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection      = var.deletion_protection
  enable_shielded_nodes    = true
  networking_mode          = "VPC_NATIVE"
  datapath_provider        = var.datapath_provider

  release_channel {
    channel = var.release_channel

  }
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"

  }
  ip_allocation_policy {
    cluster_secondary_range_name  = var.pod_range_name
    services_secondary_range_name = var.service_range_name

  }
  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = var.enable_private_endpoint
    master_ipv4_cidr_block  = var.master_ipv4_cidr_block

  }
  dynamic "master_authorized_networks_config" {
    for_each = length(var.master_authorized_networks) > 0 ? [1] : []
    content {
      dynamic "cidr_blocks" {
        for_each = var.master_authorized_networks
        content {
          cidr_block   = cidr_blocks.value.cidr_block
          display_name = cidr_blocks.value.display_name
        }

      }
    }
  }
  logging_config {
    enable_components = var.logging_components

  }
  monitoring_config {
    enable_components = var.monitoring_components
    managed_prometheus {
      enabled = true

    }
  }
  maintenance_policy {
    recurring_window {
      start_time = var.maintenance_start_time
      end_time   = var.maintenance_end_time
      recurrence = var.maintenance_recurrence

    }
  }
  dynamic "network_policy" {
    for_each = var.datapath_provider == "ADVANCED_DATAPATH" ? [] : [1]
    content {
      enabled  = var.network_policy_enabled
      provider = "CALICO"
    }

  }
  binary_authorization {
    evaluation_mode = var.binary_authorization_enabled ? "PROJECT_SINGLETON_POLICY_ENFORCE" : "DISABLED"

  }
}
