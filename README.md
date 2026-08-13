# Terraform GKE Platform

Production-oriented Terraform foundation for three Docker-based applications on Google Cloud: LMS, KMS/Lumbung, and EBITDA. Terraform provisions cloud infrastructure and the base GKE/Kubernetes foundation only; application workloads are intentionally left for Helm, Argo CD, or Kubernetes manifests.

```mermaid
flowchart TD
  Internet --> DNS[Cloud DNS]
  DNS --> LB[Google Cloud HTTPS Load Balancer]
  LB --> Armor[Cloud Armor]
  Armor --> Gateway[GKE Gateway / Ingress]
  Gateway --> GKE[GKE Regional Private Cluster]
  GKE --> LMS[lms namespace]
  GKE --> EBITDA[ebitda namespace]
  GKE --> KMS[kms namespace]
  GKE --> Search[elasticsearch namespace]
  GKE --> Vector[qdrant namespace]
  GKE --> MinIO[minio namespace]
  GKE --> Monitoring[monitoring namespace]
  GKE --> SQL[(Cloud SQL PostgreSQL per app)]
  GKE --> Redis[(Memorystore Redis)]
  GKE --> Buckets[(Cloud Storage)]
  GitHub[GitHub Actions] --> AR[Artifact Registry]
  AR --> GKE
```

## Architecture

- Regional GKE Standard cluster in `asia-southeast2` across zones `a`, `b`, and `c`.
- Private GKE nodes, VPC-native networking, Cloud NAT, Private Google Access, and Private Service Access.
- Separate node pools for `system`, `app`, `api`, `search`, and `vector`.
- Search and vector pools are labeled and tainted so Elasticsearch and Qdrant do not accidentally land on application nodes.
- Separate Cloud SQL PostgreSQL instances for LMS, EBITDA, and KMS, all private IP only.
- Memorystore Redis for cache, session, and queue use.
- Cloud Storage buckets for LMS assets, KMS assets, EBITDA assets, and backups.
- Private Docker Artifact Registry for CI/CD images.
- Secret Manager creates secret containers only, never secret values.
- IAM service accounts are split for nodes, app workloads, monitoring, and CI/CD.
- Cloud Armor baseline policy is prepared for Gateway/Ingress backends.
- Monitoring module supports configurable notification channels and alert policies.

## Prerequisites

- Terraform `>= 1.9.0, < 2.0.0`
- Google Cloud SDK
- A GCP project with billing enabled
- Permission to enable APIs and create IAM, networking, GKE, Cloud SQL, Redis, Storage, and Monitoring resources

Authenticate locally with Application Default Credentials:

```bash
gcloud auth login
gcloud auth application-default login
gcloud config set project YOUR_PROJECT_ID
```

Do not place service account JSON keys in this repository. CI/CD is designed for GitHub Actions Workload Identity Federation.

## Bootstrap

Create the Terraform state bucket first:

```bash
cd bootstrap
terraform init
terraform plan -var="project_id=YOUR_PROJECT_ID" -var="state_bucket_name=YOUR_UNIQUE_STATE_BUCKET"
terraform apply -var="project_id=YOUR_PROJECT_ID" -var="state_bucket_name=YOUR_UNIQUE_STATE_BUCKET"
```

Then edit each `environments/*/backend.tf` and replace `REPLACE_WITH_TERRAFORM_STATE_BUCKET`.

State prefixes:

- `dev`
- `staging`
- `production`

## Environment Configuration

Copy the example file for the target environment:

```bash
cd environments/production
cp terraform.tfvars.example terraform.tfvars
```

Edit names, project ID, bucket names, machine sizes, database tiers, domains, labels, and monitoring channels. Do not add secrets to `terraform.tfvars`.

Run:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Production defaults are HA-oriented. Dev is intentionally smaller and has deletion protection disabled in the example.

## GKE Access

After apply:

```bash
gcloud container clusters get-credentials company-prod-gke \
  --region asia-southeast2 \
  --project YOUR_PROJECT_ID
```

## Node Pools

Initial production intent:

- `system`: `e2-standard-4`, 3 nodes for system, DNS, gateway, monitoring.
- `app`: `c3-standard-8`, autoscale 6-24 for LMS, EBITDA, KMS Next.js.
- `api`: `c3-standard-16`, autoscale 2-10 for FastAPI and AI workers.
- `search`: `c3-highmem-16`, 3 nodes, tainted `workload=search:NoSchedule`.
- `vector`: `c3-highmem-8`, 3 nodes, tainted `workload=vector:NoSchedule`.

Workloads must use `nodeSelector`, tolerations, and affinity to land on the correct pool. Example for Elasticsearch:

```yaml
nodeSelector:
  workload: search
tolerations:
  - key: workload
    operator: Equal
    value: search
    effect: NoSchedule
```

## Data Layer

Cloud SQL is private IP only with configurable tier, disk, HA, backup, PITR, Query Insights, deletion protection, and optional read replica. EBITDA production example enables a read replica for future reporting workloads.

Redis uses Memorystore with private networking and configurable HA/memory.

## Storage and Registry

Cloud Storage buckets enforce uniform bucket-level access and public access prevention. Storage size is usage-based; the examples reflect expected 1 TB class workloads without hardcoding capacity.

Artifact Registry creates a private Docker repository for images such as `lms`, `ebitda`, `kms-nextjs`, `kms-fastapi`, `embedding-worker`, and `llm-worker`.

## Secrets

Terraform creates Secret Manager containers for expected secrets:

- `lms-db-password`
- `ebitda-db-password`
- `kms-db-password`
- `redis-password`
- `jwt-secret`
- `llm-api-key`

Secret values must be injected separately through CI/CD or controlled operational processes.

## Monitoring

The monitoring module accepts configurable notification channels and alert policies. Start with alerts for GKE CPU/memory/node availability, pod restarts, HTTP 5xx, Cloud SQL CPU/memory/disk/connections, Redis memory, load balancer errors, and application/operator metrics for Elasticsearch and Qdrant once those workloads are installed.

## GitHub Actions

`.github/workflows/terraform.yml` runs `terraform fmt`, `terraform init -backend=false`, and `terraform validate` on pull requests. Manual plan supports Workload Identity Federation. It does not auto-apply production changes.

## Destroy Considerations

Production examples enable deletion protection for GKE and Cloud SQL and set bucket `force_destroy = false`. Terraform destroy should not be used casually for production. Remove protection only through an explicit reviewed change.

## Disaster Recovery

- GCS remote state has versioning and retention.
- Cloud SQL enables backups and PITR by default.
- Backup bucket is versioned and can use retention policies.
- Regional GKE and regional Cloud SQL avoid downtime from a single node or zone failure, subject to workload replicas and PodDisruptionBudgets.

## Cost Considerations

Monthly cost depends on GKE node hours, Cloud SQL tiers, Redis memory, storage, network egress, load balancers, Elasticsearch, and Qdrant. Use the Google Cloud Pricing Calculator and real usage metrics. The architecture scales horizontally; do not try to solve 30,000 concurrent users only with larger machines.

## Adding Environments or Pools

Add an environment by copying `environments/staging`, changing `backend.tf` prefix, and using smaller or larger `terraform.tfvars`.

Add a node pool by adding another object to `node_pools`. Use labels and taints for workload isolation.

## Intentionally Not Created

- LMS, EBITDA, KMS, Elasticsearch, Qdrant, and MinIO workloads.
- Kubernetes Gateway routes and real domains.
- Cloud DNS zones/records.
- Actual secret values.
- GitHub Actions apply automation.

These should be added in the next phase with Helm, operators, Argo CD, Gateway API manifests, and Workload Identity Federation setup.
