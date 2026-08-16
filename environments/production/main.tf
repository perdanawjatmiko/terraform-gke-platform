provider "google" {
  project = var.project_id
  region  = var.region
}
provider "google-beta" {
  project = var.project_id
  region  = var.region
}
data "google_client_config" "default" {}
provider "kubernetes" {
  host                   = "https://${module.gke.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(module.gke.ca_certificate)
}
locals {
  labels = merge(var.labels, { environment = var.environment })

  workload_identity_bindings = {
    lms = {
      google_service_account_key = "lms"
      namespace                  = "lms"
      kubernetes_service_account = "lms"
    }
    ebitda = {
      google_service_account_key = "ebitda"
      namespace                  = "ebitda"
      kubernetes_service_account = "ebitda"
    }
    kms = {
      google_service_account_key = "kms"
      namespace                  = "kms"
      kubernetes_service_account = "kms"
    }
  }
}
module "project_services" {
  source     = "../../modules/project-services"
  project_id = var.project_id
}
module "network" {
  source       = "../../modules/network"
  project_id   = var.project_id
  region       = var.region
  network_name = var.network_name
  subnet_name  = var.subnet_name
  subnet_cidr  = var.subnet_cidr
  pod_cidr     = var.pod_cidr
  service_cidr = var.service_cidr
  depends_on   = [module.project_services]
}
module "iam" {
  source      = "../../modules/iam"
  project_id  = var.project_id
  name_prefix = "${var.name_prefix}-${var.environment}"
  depends_on  = [module.project_services]
}
module "gke" {
  source                       = "../../modules/gke"
  project_id                   = var.project_id
  region                       = var.region
  zones                        = var.zones
  cluster_name                 = var.cluster_name
  network_id                   = module.network.network_id
  subnet_id                    = module.network.subnet_id
  pod_range_name               = module.network.pod_range_name
  service_range_name           = module.network.service_range_name
  release_channel              = var.release_channel
  deletion_protection          = var.deletion_protection
  master_ipv4_cidr_block       = var.master_ipv4_cidr_block
  master_authorized_networks   = var.master_authorized_networks
  binary_authorization_enabled = false
  depends_on                   = [module.network, module.iam]
}
module "node_pools" {
  for_each = var.node_pools
  source   = "../../modules/node-pool"

  project_id            = var.project_id
  region                = var.region
  cluster_name          = module.gke.cluster_name
  name                  = each.key
  workload              = each.value.workload
  machine_type          = each.value.machine_type
  node_count            = each.value.node_count
  autoscaling           = each.value.autoscaling
  disk_size_gb          = each.value.disk_size_gb
  service_account_email = module.iam.service_account_emails.gke_nodes
  labels                = local.labels
  taints                = lookup(each.value, "taints", [])
}

resource "google_service_account_iam_member" "workload_identity" {
  for_each = local.workload_identity_bindings

  service_account_id = module.iam.service_account_names[each.value.google_service_account_key]
  role               = "roles/iam.workloadIdentityUser"
  member             = "serviceAccount:${var.project_id}.svc.id.goog[${each.value.namespace}/${each.value.kubernetes_service_account}]"

  depends_on = [module.gke]
}

module "cloud_sql" {
  for_each = var.databases
  source   = "../../modules/cloud-sql"

  project_id                  = var.project_id
  region                      = var.region
  name                        = "${var.name_prefix}-${var.environment}-${each.key}-db"
  tier                        = each.value.tier
  replica_tier                = lookup(each.value, "replica_tier", each.value.tier)
  disk_size_gb                = each.value.disk_size_gb
  availability_type           = each.value.availability_type
  databases                   = each.value.databases
  read_replica_enabled        = lookup(each.value, "read_replica_enabled", false)
  deletion_protection         = var.deletion_protection
  private_network_id          = module.network.network_id
  private_services_dependency = module.network.private_services_connection
  labels                      = merge(local.labels, { application = each.key })
}
module "redis" {
  source                      = "../../modules/redis"
  project_id                  = var.project_id
  region                      = var.region
  name                        = "${var.name_prefix}-${var.environment}-redis"
  network_id                  = module.network.network_id
  private_services_dependency = module.network.private_services_connection
  tier                        = var.redis.tier
  memory_size_gb              = var.redis.memory_size_gb
  labels                      = local.labels
}
module "storage" {
  source     = "../../modules/storage"
  project_id = var.project_id
  buckets    = var.storage_buckets
  labels     = local.labels
}
module "artifact_registry" {
  source        = "../../modules/artifact-registry"
  project_id    = var.project_id
  region        = var.region
  repository_id = var.artifact_registry_repository_id
  labels        = local.labels
  description   = "Production Docker images for LMS, KMS and EBITDA"
  depends_on = [
    module.project_services
  ]
  iam_members = {
    cicd_writer = {
      role   = "roles/artifactregistry.writer"
      member = "serviceAccount:${module.iam.service_account_emails.cicd}"

    }
  }
}

resource "google_artifact_registry_repository_iam_member" "gke_nodes_reader" {
  project    = var.project_id
  location   = var.region
  repository = module.artifact_registry.repository_id

  role = "roles/artifactregistry.reader"

  member = "serviceAccount:${module.iam.service_account_emails["gke_nodes"]}"

  depends_on = [
    module.artifact_registry,
    module.iam
  ]
}
module "secret_manager" {
  source     = "../../modules/secret-manager"
  project_id = var.project_id
  secret_ids = var.secret_ids
  labels     = local.labels
}
module "cloud_armor" {
  source     = "../../modules/cloud-armor"
  project_id = var.project_id
  name       = "${var.name_prefix}-${var.environment}-armor"
}
module "monitoring" {
  source                = "../../modules/monitoring"
  project_id            = var.project_id
  notification_channels = var.notification_channels
  alert_policies        = var.alert_policies
  labels                = local.labels
}
module "kubernetes_foundation" {
  source      = "../../modules/kubernetes-foundation"
  environment = var.environment
  labels      = local.labels
  workload_service_accounts = {
    lms = { name = "lms", namespace = "lms", google_service_account_email = module.iam.service_account_emails.lms
    }
    ebitda = { name = "ebitda", namespace = "ebitda", google_service_account_email = module.iam.service_account_emails.ebitda
    }
    kms = { name = "kms", namespace = "kms", google_service_account_email = module.iam.service_account_emails.kms
    }
  }
  depends_on = [
    module.gke,
    module.node_pools,
    google_service_account_iam_member.workload_identity
  ]
}
