variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}
variable "region" {
  description = "Artifact Registry region."
  type        = string
}
variable "repository_id" {
  description = "Docker repository ID."
  type        = string
}
variable "description" {
  description = "Repository description."
  type        = string
  default     = "Private Docker images for GKE applications."
}
variable "labels" {
  description = "Labels."
  type        = map(string)
  default     = {}
}
variable "iam_members" {
  description = "Repository IAM members."
  type = map(object({
    role   = string
    member = string
  }))
  default = {}
}
