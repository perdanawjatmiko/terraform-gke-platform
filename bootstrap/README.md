# Bootstrap Terraform State

This directory creates the Google Cloud Storage bucket used by the environment backends.

```bash
gcloud auth application-default login
terraform init
terraform plan -var="project_id=YOUR_PROJECT_ID" -var="state_bucket_name=YOUR_UNIQUE_STATE_BUCKET"
terraform apply -var="project_id=YOUR_PROJECT_ID" -var="state_bucket_name=YOUR_UNIQUE_STATE_BUCKET"
```

After the bucket exists, update each `environments/*/backend.tf` with the bucket name and run `terraform init` inside that environment.
