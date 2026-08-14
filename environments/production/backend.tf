terraform {
  backend "gcs" {
    bucket = "apn-gke-terraform-state-2026"
    prefix = "production"

  }
}
